within TransHeat.Media.WorkingPair.MultiComponent.ParameterizedModels;
partial model H2O_EtOH_Silicagel_LambertEtAl
  "H2O and EtOH / Silicagel, individually measured by Lambrecht et al. (1931),
   individually fitted by Postweiler (2020), multi-component equilibrium 
   calculated via IAST by Postweiler (2020), and finally fitted by Engelpracht
   (2020)"
  extends BaseClasses.partialMultiWPair_Surface(
    final no_components = 2,
    final M_adsorpt = {0.018015267,0.04606844});

  //
  // Definition of paramters
  //
  final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
    -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
    -0.17700763275615,
    0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
    0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
    "Coefficients of Multi-Sips isotherm"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real[3,2] c_MultiSips = [c[1] * exp(c[2] * (1 - c[3]/T_adsorpt)),
                           c[8] * exp(c[9] * (1 - c[10]/T_adsorpt));
                           c[4] * exp(c[5] /
                             (Modelica.Constants.R * T_adsorpt)),
                           c[11] * exp(c[12] /
                             (Modelica.Constants.R * T_adsorpt));
                           c[6] + c[7] * (1 - c[3]/T_adsorpt),
                           c[13] + c[14] * (1 - c[10]/T_adsorpt)]
    "Temperature-dependent coefficients of Multi-Sips isotherm"
    annotation (HideResult = true);
  Real[3,2] dc_MultiSips_dT
    "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature"
    annotation (HideResult = true);

equation
  //
  // Check for form of isotherm
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form (i.e., x_i(p_i,T_adsorpt))
    //
    x_adsorpt =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm(
      no_components, c_MultiSips, p_total, y_i)
      "Calculate equlibrium loadings of all components";

  else
    //
    // Inverse form (i.e., p_i(x_i,T_adsorpt))
    //
    (p_total, y_i) =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse(
      no_components, c_MultiSips, x_adsorpt)
      "Calculate equlibrium pressures of all components";

  end if;

  //
  // Calculate partial derivatives used for calculation of adsorption enthalpies
  //
  if calculate_caloric_properties then
    //
    // Calculate partial derivatives for Clausius-Clapyeron approach
    //
    dc_MultiSips_dT = [c[2]*c[3] / (T_adsorpt^2) * c_MultiSips[1,1],
                       c[9]*c[10] / (T_adsorpt^2) * c_MultiSips[1,2];
                       -c[5] / (Modelica.Constants.R * T_adsorpt^2) *
                         c_MultiSips[2,1],
                       -c[12] / (Modelica.Constants.R * T_adsorpt^2) *
                         c_MultiSips[2,2];
                       c[7] *c[3]/(T_adsorpt^2),
                       c[14] *c[10]/(T_adsorpt^2)]
      "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
       wrt. temperature";

    dx_adsorpt_dp_total =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
      no_components, c_MultiSips, p_total, y_i)
      "Derivatives of loadings wrt. total pressure";
    dx_adsorpt_dy_i =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
      no_components, c_MultiSips, p_total, y_i)
      "Derivatives of loadings wrt. independent molar fractions";
    dx_adsorpt_dT =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
      no_components, c_MultiSips, dc_MultiSips_dT, p_total, y_i)
      "Derivatives of loadings wrt. temperature";

  else
    //
    // Set dummy values
    //
    dc_MultiSips_dT = fill(-1, 3, 2)
      "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
       wrt. temperature";

    dx_adsorpt_dp_total = fill(-1, 2)
      "Derivatives of loadings wrt. total pressure";
    dx_adsorpt_dy_i = fill(-1, 2, 1)
        "Derivatives of loadings wrt. independent molar fractions";
    dx_adsorpt_dT = fill(-1, 2)
      "Derivatives of loadings wrt. temperature";

  end if;
end H2O_EtOH_Silicagel_LambertEtAl;

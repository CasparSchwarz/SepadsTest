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
  final parameter Real[8] c_H2O={0.018015, 22.54842241457792, -3.279692381400645,
    274, 4.030856793652395e-11, 5028.074785958699, 1, 7.212267157959195}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  final parameter Real[8] c_EtOH={0.046068, 13.9321418, 0.107163327, 274,
    9.99908103e-6, 6521.87167, 0.101370042, 7.63194185e-7}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);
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
  Real[3] c_H2O_Toth
    "Temperature-dependent coefficients of Toth isotherm"
    annotation (HideResult = true);
  Real[3] dc_H2O_Toth_dT
    "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
    annotation (HideResult = true);
  Real[3] c_EtOH_Toth
    "Temperature-dependent coefficients of Toth isotherm"
    annotation (HideResult = true);
  Real[3] dc_EtOH_Toth_dT
    "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
    annotation (HideResult = true);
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
    if use_singleAdsorptionEnthalpy then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach applied
      // to single component isotherms
      //
      c_H2O_Toth = {c_H2O[1]*(c_H2O[2]*Modelica.Math.exp(c_H2O[3]*(1 - c_H2O[4]/
                    T_adsorpt)))*(c_H2O[5]*Modelica.Math.exp(c_H2O[6]/T_adsorpt)),
                    c_H2O[5]*Modelica.Math.exp(c_H2O[6]/T_adsorpt),
                    c_H2O[7] + c_H2O[8]*(1 - c_H2O[4]/T_adsorpt)}
        "Temperature-dependent coefficients of Toth isotherm";
      c_EtOH_Toth = {c_EtOH[1]*(c_EtOH[2]*Modelica.Math.exp(
                     c_EtOH[3]*(1 - c_EtOH[4]/T_adsorpt)))*
                     (c_EtOH[5]*Modelica.Math.exp(c_EtOH[6]/T_adsorpt)),
                     c_EtOH[5]*Modelica.Math.exp(c_EtOH[6]/T_adsorpt),
                     c_EtOH[7] + c_EtOH[8]*(1 - c_EtOH[4]/T_adsorpt)}
        "Temperature-dependent coefficients of Toth isotherm";
      dc_H2O_Toth_dT = {-(c_H2O[6] - c_H2O[3] * c_H2O[4]) / (T_adsorpt^2) *
                        c_H2O_Toth[1],
                        -c_H2O[6] / (T_adsorpt^2) * c_H2O_Toth[2],
                        c_H2O[8] * c_H2O[4] / (T_adsorpt^2)}
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_EtOH_Toth_dT = {-(c_EtOH[6] - c_EtOH[3] * c_EtOH[4]) /
                         (T_adsorpt^2) * c_EtOH_Toth[1],
                         -c_EtOH[6] / (T_adsorpt^2) * c_EtOH_Toth[2],
                          c_EtOH[8] * c_EtOH[4] / (T_adsorpt^2)}
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";

      dx_adsorpt_j_dp_adsorpt_j[1] =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt[1], c_H2O_Toth)
        "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j";
      dx_adsorpt_j_dp_adsorpt_j[2] =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt[2], c_EtOH_Toth)
        "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j";
      dx_adsorpt_j_dT_adsorpt_j[1] =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt[1], c_H2O_Toth, dc_H2O_Toth_dT)
        "Partial derivative of x_adsorpt_j wrt. T_adsorpt";
      dx_adsorpt_j_dT_adsorpt_j[2] =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt[2], c_EtOH_Toth, dc_EtOH_Toth_dT)
        "Partial derivative of x_adsorpt_j wrt. T_adsorpt";

      //
      // Set dummy values for multi-component isotherm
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

    else
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach applied
      // to multi-component isotherm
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

      //
      // Set dummy values for single component isotherms
      //
      c_H2O_Toth = fill(-1, 3)
        "Temperature-dependent coefficients of Toth isotherm";
      c_EtOH_Toth = fill(-1, 3)
        "Temperature-dependent coefficients of Toth isotherm";
      dc_H2O_Toth_dT = fill(-1, 3)
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_EtOH_Toth_dT = fill(-1, 3)
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";

      dx_adsorpt_j_dp_adsorpt_j = fill(-1, 2)
        "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j";
      dx_adsorpt_j_dT_adsorpt_j = fill(-1, 2)
        "Partial derivative of x_adsorpt_j wrt. T_adsorpt";

    end if;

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

    c_H2O_Toth = fill(-1, 3)
      "Temperature-dependent coefficients of Toth isotherm";
    c_EtOH_Toth = fill(-1, 3)
      "Temperature-dependent coefficients of Toth isotherm";
    dc_H2O_Toth_dT = fill(-1, 3)
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
       temperature";
    dc_EtOH_Toth_dT = fill(-1, 3)
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
       temperature";

    dx_adsorpt_j_dp_adsorpt_j = fill(-1, 2)
      "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j";
    dx_adsorpt_j_dT_adsorpt_j = fill(-1, 2)
      "Partial derivative of x_adsorpt_j wrt. T_adsorpt";

  end if;

  //
  // Calculate partial derivatives of average internal energy
  //
  if calculate_caloric_properties and use_du_avgi_dxj then
    //
    // Calculate total pressures and mole fractions independent components
    // Calculate partial derivatives to calculate adsorption enthalpies
    //
    for ind_grid in 1:no_integral loop
      for ind_parDer in 1:no_components loop
        (p_total_pxj[ind_grid,ind_parDer,1], y_i_pxj[ind_grid,ind_parDer,:]) =
          Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse(
          no_components, c_MultiSips, x_adsorpt_pxj[ind_grid,ind_parDer,:])
          "Properties at x_adsorpt_j + dx_j";
        (p_total_mxj[ind_grid,ind_parDer,1], y_i_mxj[ind_grid,ind_parDer,:]) =
          Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse(
          no_components, c_MultiSips, x_adsorpt_mxj[ind_grid,ind_parDer,:])
          "Properties at x_adsorpt_j - dx_j";

        if use_singleAdsorptionEnthalpy then
          //
          // Calculate partial derivatives for Clausius-Clapyeron approach
          // applied to single component isotherms
          //
          dx_adsorpt_j_dp_adsorpt_j_pxj[ind_grid,ind_parDer,1]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
            p_i_pxj[ind_grid,ind_parDer,1], c_H2O_Toth)
            "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j +
             dx_j";
          dx_adsorpt_j_dT_adsorpt_j_pxj[ind_grid,ind_parDer,1]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
             p_i_pxj[ind_grid,ind_parDer,1], c_H2O_Toth, dc_H2O_Toth_dT)
            "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j + 
             dx_j";

          dx_adsorpt_j_dp_adsorpt_j_mxj[ind_grid,ind_parDer,1]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
            p_i_mxj[ind_grid,ind_parDer,1], c_H2O_Toth)
            "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j -
             dx_j";
          dx_adsorpt_j_dT_adsorpt_j_mxj[ind_grid,ind_parDer,1]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
             p_i_mxj[ind_grid,ind_parDer,1], c_H2O_Toth, dc_H2O_Toth_dT)
            "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j - 
             dx_j";


          dx_adsorpt_j_dp_adsorpt_j_pxj[ind_grid,ind_parDer,2]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
            p_i_pxj[ind_grid,ind_parDer,2], c_EtOH_Toth)
            "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j +
             dx_j";
          dx_adsorpt_j_dT_adsorpt_j_pxj[ind_grid,ind_parDer,2]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
             p_i_pxj[ind_grid,ind_parDer,2], c_EtOH_Toth, dc_EtOH_Toth_dT)
            "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j + 
             dx_j";

          dx_adsorpt_j_dp_adsorpt_j_mxj[ind_grid,ind_parDer,2]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
            p_i_mxj[ind_grid,ind_parDer,2], c_EtOH_Toth)
            "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j -
             dx_j";
          dx_adsorpt_j_dT_adsorpt_j_mxj[ind_grid,ind_parDer,2]=
            Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
             p_i_mxj[ind_grid,ind_parDer,2], c_EtOH_Toth, dc_EtOH_Toth_dT)
            "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j - 
             dx_j";

        else
          //
          // Calculate partial derivatives for Clausius-Clapyeron approach
          // applied to multi-component isotherm
          //
          dx_adsorpt_dp_total_pxj[ind_grid,ind_parDer,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
            no_components, c_MultiSips,
            p_total_pxj[ind_grid,ind_parDer,1], y_i_pxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. total pressure at x_adsorpt_j + dx_j";
          dx_adsorpt_dy_i_pxj[ind_grid,ind_parDer,:,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
            no_components, c_MultiSips,
            p_total_pxj[ind_grid,ind_parDer,1], y_i_pxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. independent molar fractions at 
             x_adsorpt_j + dx_j";
          dx_adsorpt_dT_pxj[ind_grid,ind_parDer,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
            no_components, c_MultiSips, dc_MultiSips_dT,
            p_total_pxj[ind_grid,ind_parDer,1], y_i_pxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. temperature at x_adsorpt_j + dx_j";

          dx_adsorpt_dp_total_mxj[ind_grid,ind_parDer,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
            no_components, c_MultiSips,
            p_total_mxj[ind_grid,ind_parDer,1], y_i_mxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. total pressure at x_adsorpt_j - dx_j";
          dx_adsorpt_dy_i_mxj[ind_grid,ind_parDer,:,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
            no_components, c_MultiSips,
            p_total_mxj[ind_grid,ind_parDer,1], y_i_mxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. independent molar fractions at 
             x_adsorpt_j - dx_j";
          dx_adsorpt_dT_mxj[ind_grid,ind_parDer,:] =
            Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
            no_components, c_MultiSips, dc_MultiSips_dT,
            p_total_mxj[ind_grid,ind_parDer,1], y_i_mxj[ind_grid,ind_parDer,:])
            "Derivatives of loadings wrt. temperature at x_adsorpt_j - dx_j";

        end if;
      end for;
    end for;

    //
    // Set dummy values
    //
    if use_singleAdsorptionEnthalpy then
      dx_adsorpt_dp_total_pxj[:,:,:] =
        fill(-1, no_integral,no_components,no_components)
      "Derivatives of loadings wrt. total pressure at x_adsorpt_j + dx_j";
      dx_adsorpt_dy_i_pxj[:,:,:,:] =
        fill(-1, no_integral,no_components,no_components,no_components-1)
       "Derivatives of loadings wrt. independent molar fractions at
        x_adsorpt_j + dx_j";
      dx_adsorpt_dT_pxj[:,:,:] =
        fill(-1, no_integral,no_components,no_components)
        "Derivatives of loadings wrt. temperature at x_adsorpt_j + dx_j";

      dx_adsorpt_dp_total_mxj[:,:,:] =
        fill(-1, no_integral,no_components,no_components)
        "Derivatives of loadings wrt. total pressure at x_adsorpt_j - dx_j";
      dx_adsorpt_dy_i_mxj[:,:,:,:] =
        fill(-1, no_integral,no_components,no_components,no_components-1)
        "Derivatives of loadings wrt. independent molar fractions at 
         x_adsorpt_j - dx_j";
      dx_adsorpt_dT_mxj[:,:,:] =
        fill(-1, no_integral,no_components,no_components)
        "Derivatives of loadings wrt. temperature at x_adsorpt_j - dx_j";

    else
      dx_adsorpt_j_dp_adsorpt_j_pxj=
        fill(-1, no_integral,no_components,no_components)
        "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j +
         dx_j";
      dx_adsorpt_j_dT_adsorpt_j_pxj=
        fill(-1, no_integral,no_components,no_components)
        "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j + 
         dx_j";

      dx_adsorpt_j_dp_adsorpt_j_mxj=
        fill(-1, no_integral,no_components,no_components)
        "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j -
         dx_j";
      dx_adsorpt_j_dT_adsorpt_j_mxj=
        fill(-1, no_integral,no_components,no_components)
        "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j - 
         dx_j";

    end if;

  else
    //
    // Total pressures and mole fractions independent components are not required
    //
    p_total_pxj[:,:,:] = fill(-1, no_integral,no_components,1)
    "Equilibrium pressures at x_adsorpt_j + dx_j";
    p_total_mxj[:,:,:] = fill(-1, no_integral,no_components,1)
    "Equilibrium pressures at x_adsorpt_j - dx_j";
    y_i_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j + dx_j";
    y_i_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j - dx_j";

    //
    // Partial derivatives are not required
    //
    dx_adsorpt_dp_total_pxj[:,:,:] =
      fill(-1, no_integral,no_components,no_components)
    "Derivatives of loadings wrt. total pressure at x_adsorpt_j + dx_j";
    dx_adsorpt_dy_i_pxj[:,:,:,:] =
      fill(-1, no_integral,no_components,no_components,no_components-1)
     "Derivatives of loadings wrt. independent molar fractions at x_adsorpt_j 
      + dx_j";
    dx_adsorpt_dT_pxj[:,:,:] =
      fill(-1, no_integral,no_components,no_components)
      "Derivatives of loadings wrt. temperature at x_adsorpt_j + dx_j";

    dx_adsorpt_dp_total_mxj[:,:,:] =
      fill(-1, no_integral,no_components,no_components)
      "Derivatives of loadings wrt. total pressure at x_adsorpt_j - dx_j";
    dx_adsorpt_dy_i_mxj[:,:,:,:] =
      fill(-1, no_integral,no_components,no_components,no_components-1)
      "Derivatives of loadings wrt. independent molar fractions at x_adsorpt_j - 
       dx_j";
    dx_adsorpt_dT_mxj[:,:,:] =
      fill(-1, no_integral,no_components,no_components)
      "Derivatives of loadings wrt. temperature at x_adsorpt_j - dx_j";

    dx_adsorpt_j_dp_adsorpt_j_pxj=
      fill(-1, no_integral,no_components,no_components)
      "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j +
       dx_j";
    dx_adsorpt_j_dT_adsorpt_j_pxj=
      fill(-1, no_integral,no_components,no_components)
      "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j + 
       dx_j";

    dx_adsorpt_j_dp_adsorpt_j_mxj=
      fill(-1, no_integral,no_components,no_components)
      "Partial derivative of x_adsorpt_j wrt. p_adsorpt_j at x_adsorpt_j -
       dx_j";
    dx_adsorpt_j_dT_adsorpt_j_mxj=
      fill(-1, no_integral,no_components,no_components)
      "Partial derivative of x_adsorpt_j wrt. T_adsorpt at x_adsorpt_j - 
       dx_j";
  end if;

end H2O_EtOH_Silicagel_LambertEtAl;

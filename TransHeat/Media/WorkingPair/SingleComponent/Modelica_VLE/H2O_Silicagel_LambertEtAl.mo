within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE;
model H2O_Silicagel_LambertEtAl
  "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
  extends BaseClasses.partialSingleWPair_Surface_Modelica_VLE(
    final M_adsorpt = 0.018015267,
    redeclare final package Medium = Modelica.Media.Water.WaterIF97_ph,
    final use_stateLimiter=true,
    final p_min=611.657+1);

  //
  // Definition of paramters
  //
  final parameter Real[8] c={0.018015, 22.54842241457792, -3.279692381400645,
    274, 4.030856793652395e-11, 5028.074785958699, 1, 7.212267157959195}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real[3] c_Toth = {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*
                   (c[5]*Modelica.Math.exp(c[6]/T_adsorpt)),
                    c[5]*Modelica.Math.exp(c[6]/T_adsorpt),
                    c[7] + c[8]*(1 - c[4]/T_adsorpt)}
    "Temperature-dependent coefficients of Toth isotherm"
    annotation (HideResult = true);
  Real[3] dc_Toth_dT
    "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
    annotation (HideResult = true);

equation
  //
  // Check form of isotherm
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form (i.e., x(p,T))
    //
    x_adsorpt =
      Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
      p_adsorpt, c_Toth)
      "Calculate equlibrium loading of adsorpt";

  else
    //
    // Inverse form (i.e., p(x,T))
    //
    p_adsorpt =
      Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt, c_Toth)
      "Calculate equlibrium pressure of adsorpt";

  end if;

  //
  // Calculate partial derivatives used for calculation of adsorption enthalpy
  //
  if calculate_caloric_properties then
    //
    // Calculate partial derivatives for Clausius-Clapyeron approach
    //
    dc_Toth_dT = {-(c[6] - c[3] * c[4]) / (T_adsorpt^2) * c_Toth[1],
                  -c[6] / (T_adsorpt^2) * c_Toth[2],
                  c[8] * c[4] / (T_adsorpt^2)}
      "Temperature-dependent coefficients of Toth isotherm";

    dx_adsorpt_dp_adsorpt =
      Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
      p_adsorpt, c_Toth)
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
    dx_adsorpt_dT_adsorpt =
      Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
      p_adsorpt, c_Toth, dc_Toth_dT)
        "Partial derivative of x_adsorpt wrt. p_adsorpt";

  else
    //
    // Set dummy values
    //
    dc_Toth_dT = {-1,
                  -1,
                  -1}
      "Temperature-dependent coefficients of Toth isotherm";

    dx_adsorpt_dp_adsorpt = -1
      "Partial derivative of x_adsorpt wrt. p_adsorpt";
    dx_adsorpt_dT_adsorpt = -1
      "Partial derivative of x_adsorpt wrt. T_adsorpt";

  end if;
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);
end H2O_Silicagel_LambertEtAl;

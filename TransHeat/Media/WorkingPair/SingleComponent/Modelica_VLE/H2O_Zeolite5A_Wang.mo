within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE;
model H2O_Zeolite5A_Wang
  "H2O / Zeolite 5A, published by Wang (2009)"
  extends BaseClasses.partialSingleWPair_Surface_Modelica_VLE(
    final M_adsorpt = 0.018015267,
    redeclare final package Medium = Modelica.Media.Water.WaterIF97_ph,
    final use_stateLimiter=true,
    final p_min=611.657+1);

  //
  // Definition of paramters
  //
  final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
    3.548e-1,-5.114e1}
    "Coefficients for Toth isotherm (a0, b0, E, t0, c)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real[3] c_Toth = {c[1] * Modelica.Math.exp(c[3]/T_adsorpt),
                    c[2] * Modelica.Math.exp(c[3]/T_adsorpt),
                    c[4] + c[5]/T_adsorpt}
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
    dc_Toth_dT = {-c[3] / (T_adsorpt^2) * c_Toth[1],
                  -c[3] / (T_adsorpt^2) * c_Toth[2],
                  -c[5] / (T_adsorpt^2)}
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
end H2O_Zeolite5A_Wang;

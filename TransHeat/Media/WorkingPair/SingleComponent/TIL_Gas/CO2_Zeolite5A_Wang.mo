within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model CO2_Zeolite5A_Wang
  "CO2 / Zeolite 5A, published by Wang (2009)"
  extends BaseClasses.partialSingleWPair_Surface_TIL_Gas(
    final M_adsorpt = 0.0440098,
    final avoid_events = true,
    redeclare final Media.TILMediaDefinition.Gas.TILMedia_CO2 gasType);

  //
  // Definition of paramters
  //
  final parameter  Real[5] c={9.875e-10*0.044091,6.761e-11,5.625e3,
    2.700e-1,-2.002e1}
    "Coefficients for Toth isotherm (a0, b0, E, t0, c)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real[3] c_Toth = {c[1] * Modelica.Math.exp(c[3] / T_adsorpt),
                    c[2] * Modelica.Math.exp(c[3] / T_adsorpt),
                    c[4] + c[5] / T_adsorpt}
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
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);
end CO2_Zeolite5A_Wang;

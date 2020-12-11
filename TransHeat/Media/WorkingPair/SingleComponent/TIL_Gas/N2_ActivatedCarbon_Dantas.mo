within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model N2_ActivatedCarbon_Dantas
  "N2 / Activated Carbon, published by Dantas (2011)"
  extends BaseClasses.partialSingleWPair_Surface_TIL_Gas(
    final M_adsorpt = 0.02801348,
    final avoid_events = true,
    redeclare final Media.TILMediaDefinition.Gas.TILMedia_N2 gasType);

  //
  // Definition of paramters
  //
  final parameter Real[4] c={9.74*0.02801348, 0.518, 6.91e-5/(1e5), -16.31e3}
    "Coefficients for Toth isotherm (qm, n, K0, DHads)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real[3] c_Toth = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                    Modelica.Constants.R / T_adsorpt),
                    c[3] * Modelica.Math.exp(-c[4] /
                    Modelica.Constants.R / T_adsorpt),
                    c[2]}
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
    dc_Toth_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[1],
                  c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[2],
                  0}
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
end N2_ActivatedCarbon_Dantas;

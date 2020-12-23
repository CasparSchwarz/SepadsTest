within TransHeat.Media.WorkingPair.SingleComponent.ParameterizedModels;
partial model CO2_Zeolite13X_Dantas
  "CO2 / Zeolite 13X, published by Dantas (2011)"
  extends BaseClasses.partialSingleWPair_Surface(
    final M_adsorpt = 0.0440098,
    final no_coefficients = 3,
    redeclare final function func_x_pT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm,
    redeclare final function func_p_xT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse,
    redeclare final function func_dx_dp_pT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp,
    redeclare final function func_dx_dT_pT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT);

  //
  // Definition of paramters
  //
  final parameter  Real[4] c={5.09*0.04409, 0.429, 4.305e-4/(1e5), -29.38e3}
    "Coefficients for Toth isotherm"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

equation
  //
  // Define temperature-dependancy of isotherm coefficients
  //
  c_isotherm = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                Modelica.Constants.R / T_adsorpt),
                c[3] * Modelica.Math.exp(-c[4] /
                Modelica.Constants.R / T_adsorpt),
                c[2]}
    "Temperature-dependent coefficients of Toth isotherm";

  //
  // Calculate partial derivatives of isotherm coefficients wrt. temperature
  //
  if calculate_caloric_properties then
    dc_isotherm_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_isotherm[1],
                      c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_isotherm[2],
                      0}
      "Temperature-dependent coefficients of Toth isotherm";

  else
    dc_isotherm_dT = fill(-1, no_coefficients)
      "Temperature-dependent coefficients of Toth isotherm";

  end if;

end CO2_Zeolite13X_Dantas;

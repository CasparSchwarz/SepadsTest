within TransHeat.Media.WorkingPair.SingleComponent.ParameterizedModels;
partial model H2O_Zeolite5A_Wang
  "H2O / Zeolite 5A, published by Wang (2009)"
  extends BaseClasses.partialSingleWPair_Surface(
    final M_adsorpt = 0.018015267,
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
  final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
    3.548e-1,-5.114e1}
    "Coefficients for Toth isotherm"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

equation
  //
  // Define temperature-dependancy of isotherm coefficients
  //
  c_isotherm = {c[1] * Modelica.Math.exp(c[3] / T_adsorpt),
                c[2] * Modelica.Math.exp(c[3] / T_adsorpt),
                c[4] + c[5] / T_adsorpt}
    "Temperature-dependent coefficients of Toth isotherm";

  //
  // Calculate partial derivatives of isotherm coefficients wrt. temperature
  //
  if calculate_caloric_properties then
    dc_isotherm_dT = {-c[3] / (T_adsorpt^2) * c_isotherm[1],
                      -c[3] / (T_adsorpt^2) * c_isotherm[2],
                      -c[5] / (T_adsorpt^2)}
      "Temperature-dependent coefficients of Toth isotherm";

  else
    dc_isotherm_dT = fill(-1, no_coefficients)
      "Temperature-dependent coefficients of Toth isotherm";

  end if;

end H2O_Zeolite5A_Wang;

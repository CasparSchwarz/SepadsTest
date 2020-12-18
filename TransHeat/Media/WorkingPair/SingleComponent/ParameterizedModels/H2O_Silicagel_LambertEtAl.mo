within TransHeat.Media.WorkingPair.SingleComponent.ParameterizedModels;
partial model H2O_Silicagel_LambertEtAl
  "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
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
  final parameter Real[8] c={0.018015, 22.54842241457792, -3.279692381400645,
    274, 4.030856793652395e-11, 5028.074785958699, 1, 7.212267157959195}
    "Coefficients for Toth isotherm"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

equation
  //
  // Define temperature-dependancy of isotherm coefficients
  //
  c_isotherm = {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*
               (c[5]*Modelica.Math.exp(c[6]/T_adsorpt)),
                c[5]*Modelica.Math.exp(c[6]/T_adsorpt),
                c[7] + c[8]*(1 - c[4]/T_adsorpt)}
    "Temperature-dependent coefficients of Toth isotherm";

  //
  // Calculate partial derivatives of isotherm coefficients wrt. temperature
  //
  if calculate_caloric_properties then
    dc_isotherm_dT = {-(c[6] - c[3] * c[4]) / (T_adsorpt^2) * c_isotherm[1],
                      -c[6] / (T_adsorpt^2) * c_isotherm[2],
                      c[8] * c[4] / (T_adsorpt^2)}
      "Temperature-dependent coefficients of Toth isotherm";

  else
    dc_isotherm_dT = fill(-1, no_coefficients)
      "Temperature-dependent coefficients of Toth isotherm";

  end if;

end H2O_Silicagel_LambertEtAl;

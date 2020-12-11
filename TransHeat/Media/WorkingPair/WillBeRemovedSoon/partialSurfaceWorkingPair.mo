within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
partial model partialSurfaceWorkingPair
  "Base model for working pairs using surface approach (e.g. Langmuir)"
  extends WillBeRemovedSoon.partialWorkingPair(
    final type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_mdT
    "Saturation pressure of adsorpt calculated at x_adsorpt and (1-dT)*T_adsorpt";
  Modelica.SIunits.Pressure p_pdT
    "Saturation pressuree of adsorpt calculated at x_adsorpt and (1+dT)*T_adsorpt";
  Modelica.SIunits.Temperature T_mdT = (1-dT)*T_adsorpt
    "Saturation temperature of adsorpt: (1-dT)*T_adsorpt";
  Modelica.SIunits.Temperature T_pdT = (1+dT)*T_adsorpt
    "Saturation temperature of adsorpt: (1+dT)*T_adsorpt";

equation
  //
  // Calculate internal energies
  //
  u_adsorpt = if calculate_caloric_properties then
    h_adsorpt - p_adsorpt/adsorpt.VLE.d_l else -1
    "Internal energy of adsorpt";
  dudT_x = if calculate_caloric_properties then
    c_sorbent + x_adsorpt*cp_l_adsorpt else -1
    "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

  //
  // Calculate specific enthalpies
  //
  h_adsorpt = if calculate_caloric_properties then
    h_sorptive - dh_ads else -1
    "Calculation of specific enthalpy of adsorpt";

  dh_bond = -1
    "Calculation of specific enthalpy of bonding";
  dh_ads =if calculate_caloric_properties then
    Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
    R_adsorpt,
    p_mdT,
    p_pdT,
    T_mdT,
    T_pdT) else -1
  "Calculation of specific enthalpy of adsorption";

end partialSurfaceWorkingPair;

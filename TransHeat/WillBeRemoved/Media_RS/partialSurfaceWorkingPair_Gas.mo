within TransHeat.WillBeRemoved.Media_RS;
partial model partialSurfaceWorkingPair_Gas
  "Base model for working pairs using surface approach (e.g. Langmuir) and gas media models"
  extends partialWorkingPair_Gas(                  final
      type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_mdT
    "Saturation pressure of adsorpt calculated at x_adsorpt and T_adsorpt-dT";
  Modelica.SIunits.Pressure p_pdT
    "Saturation pressuree of adsorpt calculated at x_adsorpt and T_adsorpt+dT";

  Real dp_mdT_dT_mdT
    "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_mdT wrt T_mdT";
  Real dp_pdT_dT_pdT
    "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_pdT wrt T_pdT";

  Modelica.SIunits.Temperature T_mdT = T_adsorpt-dT
    "Saturation temperature of adsorpt: T_adsorpt-dT";
  Modelica.SIunits.Temperature T_pdT = T_adsorpt+dT
    "Saturation temperature of adsorpt: T_adsorpt+dT";

  Real dT_mdT_dT(unit="1/K") = 1
    "Derivative of saturation temperature of adsorpt T_mdT wrt T_adsorpt";
  Real dT_pdT_dT(unit="1/K") = 1
    "Derivative of saturation temperature of adsorpt T_pdT wrt T_adsorpt";

equation
  //
  // Calculate internal energies
  //
  u_adsorpt = if calculate_caloric_properties then
    h_adsorpt else -1
    "Internal energy of adsorpt: Neglect '-p_adsorpt * v_adsorpt' (overcritical)";
  dudT_x = if calculate_caloric_properties then
    c_sorbent + x_adsorpt*(cp_sorptive - 0*ddh_ads_dT)
    else -1
    "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

  ddh_ads_dT = if calculate_caloric_properties then
    Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_ddhAdsdT_num(
      R_adsorpt,
      p_mdT,
      p_pdT,
      T_mdT,
      T_pdT,
      dp_mdT_dT_mdT*dT_mdT_dT,
      dp_pdT_dT_pdT*dT_pdT_dT,
      dT_mdT_dT,
      dT_pdT_dT) else -1
    "Derivative of adsorption enthalpy wrt temperature at x_adsorpt=const.";

  //
  // Calculate specific enthalpies
  //
  h_adsorpt = if calculate_caloric_properties then
    h_sorptive - dh_ads else -1
    "Calculation of specific enthalpy of adsorpt";

  dh_bond = -1
    "Calculation of specific enthalpy of bonding";
  dh_ads = if calculate_caloric_properties then
    Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
      R_adsorpt,
      p_mdT,
      p_pdT,
      T_mdT,
      T_pdT) else -1 "Calculation of specific enthalpy of adsorption";

end partialSurfaceWorkingPair_Gas;

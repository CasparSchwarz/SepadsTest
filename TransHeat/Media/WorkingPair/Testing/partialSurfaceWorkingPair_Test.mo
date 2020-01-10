within TransHeat.Media.WorkingPair.Testing;
partial model partialSurfaceWorkingPair_Test
  "Base model for working pairs using surface approach (e.g. Langmuir)"
  extends BaseClasses.partialWorkingPair(final type_AdsorptionEnthalpy=
        Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of variables
  //
 Real dp_dT;
  Real ddh_ads_dT;
  Real dh_dT = dh_dp*dp_dT;
  Real test = c_sorbent + x_adsorpt*(sorptive.cp+dh_dT-0*ddh_ads_dT);
  Real test1 = c_sorbent + x_adsorpt*(sorptive.cp+dh_dT-ddh_ads_dT);
protected
  Modelica.SIunits.Pressure p_mdT
    "Saturation pressure of adsorpt calculated at x_adsorpt and (1-dT)*T_adsorpt";
  Modelica.SIunits.Pressure p_pdT
    "Saturation pressuree of adsorpt calculated at x_adsorpt and (1+dT)*T_adsorpt";

  Real dp_mdT_dT_mdT
    "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_mdT wrt T_mdT";
  Real dp_pdT_dT_pdT
    "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_pdT wrt T_pdT";

  Modelica.SIunits.Temperature T_mdT = (1-dT)*T_adsorpt
    "Saturation temperature of adsorpt: (1-dT)*T_adsorpt";
  Modelica.SIunits.Temperature T_pdT = (1+dT)*T_adsorpt
    "Saturation temperature of adsorpt: (1+dT)*T_adsorpt";

  Real dT_mdT_dT(unit="1/K") = (1-dT)
    "Derivative of saturation temperature of adsorpt T_mdT wrt T_adsorpt";
  Real dT_pdT_dT(unit="1/K") = (1+dT)
    "Derivative of saturation temperature of adsorpt T_pdT wrt T_adsorpt";

public
  TILMedia.VLEFluid_pT sorptive_mdp(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final computeSurfaceTension=false,
    final computeVLEAdditionalProperties=true,
    final T=T_adsorpt,
    final p=if use_stateLimiter then noEvent(max(p_min, p_adsorpt - 1)) else
        p_adsorpt - 1) "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{-40,20},{-20,40}})));
public
  TILMedia.VLEFluid_pT sorptive_pdp(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final computeSurfaceTension=false,
    final computeVLEAdditionalProperties=true,
    final T=T_adsorpt,
    final p=if use_stateLimiter then noEvent(max(p_min, p_adsorpt + 1)) else
        p_adsorpt + 1) "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{20,20},{40,40}})));

  Real dh_dp = (sorptive_pdp.h-sorptive_mdp.h)/2;

equation
  //
  // Calculate internal energies
  //
  u_adsorpt = if calculate_caloric_properties then
    h_adsorpt else -1
    "Internal energy of adsorpt";
  dudT_x = if calculate_caloric_properties then
    c_sorbent + x_adsorpt*(sorptive.cp-0*ddh_ads_dT) else -1
    "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

  ddh_ads_dT= if calculate_caloric_properties then
    Functions.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_ddhAdsdT(
      R_adsorpt,
      p_mdT, p_pdT,
      T_mdT, T_pdT,
      dp_mdT_dT_mdT*dT_mdT_dT, dp_pdT_dT_pdT*dT_pdT_dT,
      dT_mdT_dT, dT_pdT_dT) else -1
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
    Functions.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
      R_adsorpt, p_mdT, p_pdT, T_mdT, T_pdT) else -1
  "Calculation of specific enthalpy of adsorption";

end partialSurfaceWorkingPair_Test;

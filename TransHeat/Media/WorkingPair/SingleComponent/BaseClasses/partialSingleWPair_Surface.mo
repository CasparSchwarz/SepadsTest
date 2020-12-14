within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleWPair_Surface
  "Base model for all working pairs models describing single component 
  adsorption based on surface approach (e.g., Langmuir, Toth, Sips)"
  extends partialSingleWPair(
    final type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    final type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of variables
  //
protected
  Real dx_adsorpt_dp_adsorpt(unit="kg/(kg.Pa)")
    "Partial derivative of x_adsorpt wrt. p_adsorpt"
    annotation (HideResult = true);
  Real dx_adsorpt_dT_adsorpt(unit="kg/(kg.K)")
    "Partial derivative of x_adsorpt wrt. T_adsorpt"
    annotation (HideResult = true);

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(type_SpecEnthalpyAdsorpt<>
    Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy,
    "Error in working pair model: Specific adsorption enthalpy cannot be 
     derived from specific bonding and specific bubble enthalpies since 
     specific bonding enthalpy is not defined for equilibrium models based on 
     the surface approach!");

  //
  // Calculate internal energy of adsorpt and its derivative
  //
  if use_SpecVolumeAdsorpt then
    // Do not neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt - p_adsorpt*v_adsorpt else -1
      "Internal energy of adsorpt";

  else
    // Neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt else -1
      "Internal energy of adsorpt";

  end if;

  du_avg_dT_x = if calculate_caloric_properties then
    {c_sorbent,  x_adsorpt*cp_adsorpt} else {-1, -1}
    "Partial derivatives of average internal energies (i.e., sorbent and adsorpt)
     wrt. temperature T_adsorpt at constant loading x_adsorpt";

  //
  // Calculate specific enthalpy of adsorpt
  //
  if type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy then
    // Use definition of adsorption enthalpy to calculate specific enthalpy of
    // adsorpt
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive - dh_ads else -1
      "Calculation of specific enthalpy of adsorpt";

  else
    // Currently, no other calculation approach is implemented
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive - dh_ads else -1
      "Calculation of specific enthalpy of adsorpt";

  end if;

  //
  // Calculate specific adsorption enthalpy
  //
  dh_bond = -1
    "Calculation of specific bonding enthalpy: Not defined for equilibrium
     models based on the surface approach";

  dh_ads =if calculate_caloric_properties then
    Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
    R_adsorpt,
    p_adsorpt,
    T_adsorpt,
    dx_adsorpt_dT_adsorpt,
    dx_adsorpt_dp_adsorpt) else -1
  "Calculation of specific adsorption enthalpy";

end partialSingleWPair_Surface;

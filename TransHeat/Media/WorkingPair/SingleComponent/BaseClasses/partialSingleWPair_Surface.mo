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
  // Definition of parameters
  //
  replaceable model MediaModel = partialSingleMediaModel_Surface
    constrainedby partialSingleMediaModel_Surface
    "Model containing media models to calculate fluid properties required by 
     adsorption equilibrium models"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true);

  //
  // Instanziation of models
  //
  MediaModel mediaModels(
    final p_adsorpt=if use_stateLimiter then max(p_min, p_adsorpt) else
      p_adsorpt,
    final T_adsorpt=T_adsorpt,
    final calculate_caloric_properties=calculate_caloric_properties,
    final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
    final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
    final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
    final cp_adsorpt_fixed=cp_adsorpt_fixed,
    final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
    final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
    final avoid_events=avoid_events)
    "Model containing media models to calculate fluid properties required by 
     adsorption equilibrium models"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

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
  // Passing through fluid properties from the media models
  //
  h_sorptive = mediaModels.h_sorptive
    "Specific enthalpy of sorptive";
  v_adsorpt = mediaModels.v_adsorpt
    "Specific volume of adsorpt";
  cp_adsorpt = mediaModels.cp_adsorpt
    "Specific heat capacity of adsorpt";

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

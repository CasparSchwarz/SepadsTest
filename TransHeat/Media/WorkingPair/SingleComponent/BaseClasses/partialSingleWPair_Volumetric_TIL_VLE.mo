within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleWPair_Volumetric_TIL_VLE
  "Base model for all working pairs models describing single component 
   adsorption based on volumetric approach (e.g., Dubinin) using
   VLE media model from TILMedia library"
  extends partialSingleWPair_Volumetric(
    final type_Media=Internals.Types.MediaModel.TIL_VLE);

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleType
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE type"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of media models
  //
  TILMedia.VLEFluid_pT media_sorptive(
    final vleFluidType=vleType,
    final stateSelectPreferForInputs=false,
    final computeTransportProperties=false,
    final interpolateTransportProperties=true,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final computeVLEAdditionalProperties=false,
    final computeVLETransportProperties=false,
    final deactivateTwoPhaseRegion=false,
    final p=if use_stateLimiter then max(p_min, p_adsorpt) else p_adsorpt,
    final T=T_adsorpt) if
    calculate_caloric_properties and ((type_SpecEnthalpySorptive==
    Internals.Types.SpecificEnthalpySorptive.Media_pT) or
    (type_SpecHeatCapacityAdsorpt==
    Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor))
    "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  TILMedia.VLEFluid_dT media_adsorpt(
    final vleFluidType=vleType,
    final stateSelectPreferForInputs=false,
    final computeTransportProperties=false,
    final interpolateTransportProperties=true,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final computeVLEAdditionalProperties=calculate_caloric_properties and (
        type_SpecHeatCapacityAdsorpt ==
        Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq),
    final computeVLETransportProperties=false,
    final deactivateTwoPhaseRegion=false,
    final d=media_adsorpt.VLE.d_l,
    final T=T_adsorpt)
    "Fluid properties of adsorpt"
    annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

  TILMedia.VLEFluid_dT media_adsorpt_pdT(
    final vleFluidType=vleType,
    final stateSelectPreferForInputs=false,
    final computeTransportProperties=false,
    final interpolateTransportProperties=true,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final computeVLEAdditionalProperties=false,
    final computeVLETransportProperties=false,
    final deactivateTwoPhaseRegion=false,
    final d=media_adsorpt_pdT.VLE.d_l,
    final T=T_adsorpt+dT_AdsEnt_CC) if calculate_caloric_properties and
    type_AdsorptionEnthalpy ==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Fluid properties of adsorpt at T_adsorpt+dT_AdsEnt_CC"
    annotation (Placement(transformation(extent={{20,-60},{40,-40}})),
                HideResult=true);

  TILMedia.VLEFluid_dT media_adsorpt_mdT(
    final vleFluidType=vleType,
    final stateSelectPreferForInputs=false,
    final computeTransportProperties=false,
    final interpolateTransportProperties=true,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final computeVLEAdditionalProperties=false,
    final computeVLETransportProperties=false,
    final deactivateTwoPhaseRegion=false,
    final d=media_adsorpt_mdT.VLE.d_l,
    final T=T_adsorpt-dT_AdsEnt_CC) if calculate_caloric_properties and
    type_AdsorptionEnthalpy ==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Fluid properties of adsorpt at T_adsorpt+dT_AdsEnt_CC"
    annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})),
                HideResult=true);

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput h_sorptive_dummy(final unit="J/kg")=
    -1 if not calculate_caloric_properties
    "Specific enthalpy of sorptive: Dummy value if caloric properties are not
     required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput h_sorptive_media_pT(final unit="J/kg")=
    media_sorptive.h if calculate_caloric_properties and
    (type_SpecEnthalpySorptive==Internals.Types.SpecificEnthalpySorptive.Media_pT)
    "Specific enthalpy of sorptive: Calculated with media object using states
     p_adsorpt and T_adsorpt"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput h_sorptive_media_VLE(final unit="J/kg")=
    media_adsorpt.VLE.h_v if calculate_caloric_properties and
    (type_SpecEnthalpySorptive==Internals.Types.SpecificEnthalpySorptive.Media_VLE)
    "Specific enthalpy of sorptive: Calculated with VLE media object using states
     T_adsorpt"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput v_adsorpt_satLiq(final unit="m3/kg")=
    1/media_adsorpt.VLE.d_l if type_SpecVolumeAdsorpt==
    Internals.Types.SpecificVolumeAdsorpt.SatLiq
    "Specific volume of sorptive: Dummy value if caloric properties are not
     required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput h_sat_liq_satLiq(final unit="J/kg")=
    media_adsorpt.VLE.h_l if calculate_caloric_properties and
    type_SpecEnthalpyAdsorpt==Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy
    "Specific bubble enthalpy: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_liq_satLiq(final unit="1/K")=
    media_adsorpt.VLEAdditional.beta_l if calculate_caloric_properties and
    type_SpecEnthalpyAdsorpt==Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy
    "Bubble isobaric expansion coefficient: Dummy value if caloric properties 
     are not required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_dummy(final unit="J/(kg.K)")=
    -1 if not calculate_caloric_properties
    "Specific heat capacity of sorptive: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_constant(final unit="J/(kg.K)")=
    cp_adsorpt_fixed if calculate_caloric_properties and
    (type_SpecHeatCapacityAdsorpt==Internals.Types.SpecificHeatCapacityAdsorpt.Constant)
    "Specific heat capacity of sorptive: Constant value"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_vapor(final unit="J/(kg.K)")=
    media_sorptive.cp if calculate_caloric_properties and
    (type_SpecHeatCapacityAdsorpt==Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor)
    "Specific heat capacity of sorptive: Specific heat capacity of vapor phase"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_satLiq(final unit="J/(kg.K)")=
    media_adsorpt.VLEAdditional.cp_l if calculate_caloric_properties and
    (type_SpecHeatCapacityAdsorpt==Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq)
    "Specific heat capacity of sorptive: Specific heat capacity of saturated
     liquid"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_mdT_satLiq(
    final unit="Pa") = media_adsorpt_mdT.p if calculate_caloric_properties and
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_pdT_satLiq(
    final unit="Pa") = media_adsorpt_pdT.p if calculate_caloric_properties and
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt+dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_mdT_satLiq(
    final unit="kg/m3") = media_adsorpt_mdT.VLE.d_l if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturated liquid density at T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_pdT_satLiq(
    final unit="kg/m3") = media_adsorpt_pdT.VLE.d_l if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturated liquid density at T_adsorpt+dT_AdsEnt_CC"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealOutput h_sorptive_(final unit="J/kg")
    "Specific enthalpy of sorptive: Depends on calculation approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput v_adsorpt_(final unit="m3/kg")
    "Specific volume of adsorpt: Depends on calculation approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput cp_adsorpt_(final unit="J/(kg.K)")
    "Specific heat capacity of adsorpt: Depends on calculation approach"
    annotation (HideResult = true);

equation
  //
  // Pass through values that are calculated using selectable calculation
  // approaches
  //
  h_sorptive = h_sorptive_
    "Specific enthalpy of sorptive";

  p_sat_adsorpt = media_adsorpt.p
    "Saturation pressure at temperature T_adsorpt";
  v_adsorpt = v_adsorpt_
    "Specific volume of adsorpt";
  cp_adsorpt = cp_adsorpt_
    "Specific heat capacity of adsorpt";

  //
  // Connections for conditional removed variables / models
  //
  connect(h_sorptive_, h_sorptive_dummy);
  connect(h_sorptive_, h_sorptive_media_pT);
  connect(h_sorptive_, h_sorptive_media_VLE);

  connect(v_adsorpt_, v_adsorpt_satLiq);

  connect(h_sat_liq_,h_sat_liq_satLiq);

  connect(beta_adsorpt_liq_,beta_adsorpt_liq_satLiq);

  connect(cp_adsorpt_, cp_adsorpt_dummy);
  connect(cp_adsorpt_, cp_adsorpt_constant);
  connect(cp_adsorpt_, cp_adsorpt_vapor);
  connect(cp_adsorpt_, cp_adsorpt_satLiq);

  connect(p_sat_adsorpt_mdT_,p_sat_adsorpt_mdT_satLiq);
  connect(p_sat_adsorpt_pdT_,p_sat_adsorpt_pdT_satLiq);
  connect(d_sat_liq_adsorpt_mdT_,d_sat_liq_adsorpt_mdT_satLiq);
  connect(d_sat_liq_adsorpt_pdT_,d_sat_liq_adsorpt_pdT_satLiq);

  //
  // Annotations
  //
  annotation (Diagram(graphics={                               Line(
          points={{0,20},{0,-20}},
          color={0,0,0},
          arrow={Arrow.Open,Arrow.Open}), Text(
          extent={{-20,10},{20,-10}},
          lineColor={0,0,0},
          textString="Equilibrium",
          origin={-10,0},
          rotation=90)}));
end partialSingleWPair_Volumetric_TIL_VLE;

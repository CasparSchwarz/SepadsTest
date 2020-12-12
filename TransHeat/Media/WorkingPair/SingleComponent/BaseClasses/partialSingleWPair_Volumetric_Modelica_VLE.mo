within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleWPair_Volumetric_Modelica_VLE
  "Base model for all working pairs models describing single component 
   adsorption based on volumetric approach (e.g., Dubinin) using
   VLE media model from Modelica.Media library"
  extends partialSingleWPair_Volumetric(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE);

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_ph
    constrainedby Modelica.Media.Interfaces.PartialTwoPhaseMedium(
      final smoothModel=avoid_events)
    "VLE type"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true);

  //
  // Definition of media models
  //
  Medium.ThermodynamicState media_sorptive = Medium.setState_pT(
    p=if use_stateLimiter then max(p_min, p_adsorpt) else p_adsorpt,
    T=T_adsorpt,
    phase=1) if
    calculate_caloric_properties and ((type_SpecEnthalpySorptive==
    Internals.Types.SpecificEnthalpySorptive.Media_pT) or
    (type_SpecHeatCapacityAdsorpt==
    Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor))
    "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  Medium.SaturationProperties sat_T = Medium.setSat_T(
    T=T_adsorpt)
    "Saturation pressure and temperature calculated via T_adsorpt"
    annotation (Placement(transformation(extent={{-10,-48},{10,-68}})),
                HideResult=true);
  Medium.ThermodynamicState media_adsorpt= Medium.setBubbleState(
    sat=sat_T,
     phase=1)
    "Fluid properties of adsorpt calculated via VLE at T_adsorpt"
    annotation (Placement(transformation(extent={{-10,-44},{10,-24}})));

  Medium.SaturationProperties media_adsorpt_pdT = Medium.setSat_T(
    T=T_adsorpt+dT_AdsEnt_CC) if calculate_caloric_properties and
    type_AdsorptionEnthalpy ==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Fluid properties of adsorpt at T_adsorpt+dT_AdsEnt_CC"
    annotation (Placement(transformation(extent={{20,-60},{40,-40}})),
                HideResult=true);

  Medium.SaturationProperties media_adsorpt_mdT = Medium.setSat_T(
    T=T_adsorpt-dT_AdsEnt_CC) if calculate_caloric_properties and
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
    Medium.dewEnthalpy(sat_T) if calculate_caloric_properties and
    (type_SpecEnthalpySorptive==
    Internals.Types.SpecificEnthalpySorptive.Media_VLE)
    "Specific enthalpy of sorptive: Calculated with VLE media object using states
     T_adsorpt"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput v_adsorpt_satLiq(final unit="m3/kg")=
    1/media_adsorpt.d if type_SpecVolumeAdsorpt==
    Internals.Types.SpecificVolumeAdsorpt.SatLiq
    "Specific volume of adsorpt: Approximated as saturated liquid"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput h_sat_liq_satLiq(final unit="J/kg")=
    media_adsorpt.h if calculate_caloric_properties and
    type_SpecEnthalpyAdsorpt==Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy
    "Specific bubble enthalpy: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_liq_satLiq(final unit="1/K")=
    Medium.isobaricExpansionCoefficient(media_adsorpt) if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy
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
    Medium.specificHeatCapacityCp(media_sorptive) if
    calculate_caloric_properties and (type_SpecHeatCapacityAdsorpt==
    Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor)
    "Specific heat capacity of sorptive: Specific heat capacity of vapor phase"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_satLiq(final unit="J/(kg.K)")=
    Medium.specificHeatCapacityCp(media_adsorpt) if
    calculate_caloric_properties and (type_SpecHeatCapacityAdsorpt==
    Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq)
    "Specific heat capacity of sorptive: Specific heat capacity of saturated
     liquid"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_mdT_satLiq(
    final unit="Pa") = media_adsorpt_mdT.psat if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_pdT_satLiq(
    final unit="Pa") = media_adsorpt_pdT.psat if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt+dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_mdT_satLiq(
    final unit="kg/m3") = Medium.bubbleDensity(media_adsorpt_mdT) if
    calculate_caloric_properties and type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturated liquid density at T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_pdT_satLiq(
    final unit="kg/m3") = Medium.bubbleDensity(media_adsorpt_pdT) if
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

  p_sat_adsorpt = sat_T.psat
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
end partialSingleWPair_Volumetric_Modelica_VLE;

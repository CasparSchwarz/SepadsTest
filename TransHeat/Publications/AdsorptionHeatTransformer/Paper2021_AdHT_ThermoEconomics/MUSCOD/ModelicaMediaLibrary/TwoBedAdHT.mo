within TransHeat.Publications.AdsorptionHeatTransformer.Paper2021_AdHT_ThermoEconomics.MUSCOD.ModelicaMediaLibrary;
model TwoBedAdHT
  "Model of a two-bed adsorption heat transformer with six phases"

  //
  // Definition of inputs
  //
  input Real activateAdsorberVolumeFlow_ads1(start=0)
    "Status of volume flow rate"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real openEvaporator_ads1(start=1)
    "Status of valve between evaporator and adsorber"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real openCondenser_ads1(start=0)
    "Status of valve between adsorber and condenser"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
    "Input temperature of adsorber"
    annotation (Dialog(tab="General", group="Inputs"));

  input Real activateAdsorberVolumeFlow_ads2(start=0)
    "Status of volume flow rate"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real openEvaporator_ads2(start=0)
    "Status of valve between evaporator and adsorber"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real openCondenser_ads2(start=1)
    "Status of valve between adsorber and condenser"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads2(start=388.15)
    "Input temperature of adsorber"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of the AdHT model
  //
  extends BaseClasses.PartialTwoBedAdHT(
    EvaporatorInput_ads1(y=openEvaporator_ads1),
    CondenserInput_ads1(y=openCondenser_ads1),
    redeclare
      Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary.TwoBedHeatTransformer
      AdHT(
      redeclare final model WorkingPair =
          Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
          (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
      redeclare final package Medium_VLE = Modelica.Media.Water.WaterIF97_ph,
      redeclare final package Medium_evap_Liquid = Medium_Liquid,
      redeclare final package Medium_cond_Liquid = Medium_Liquid,
      redeclare final package Medium_ads_Liquid = Medium_Liquid,
      redeclare final model Solid_evap =
          Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper,
      redeclare final model Solid_cond =
          Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      condenserInlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      recoolerOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedOneOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedOneInlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      evaporatorInlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      evaporatorOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedTwoOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedTwoInlet(redeclare final package Medium = Medium_Liquid),
    EvaporatorInput_ads2(y=openEvaporator_ads2),
    CondenserInput_ads2(y=openCondenser_ads2),
    redeclare Components.HeatExchangers.Recooler.ModelicaMediaLibrary.DryCooler
      condenserCooler(redeclare final package Medium_Liquid = Medium_Liquid),
    redeclare Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump
      condenserPump(
      final assumeIsenthalpicPump=true,
      final avoid_events=true,
      redeclare final package Medium = Medium_Liquid),
    redeclare Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump
      adsorberPump2(
      final assumeIsenthalpicPump=true,
      final avoid_events=true,
      redeclare final package Medium = Medium_Liquid),
    redeclare Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump
      adsorberPump1(
      final assumeIsenthalpicPump=true,
      final avoid_events=true,
      redeclare final package Medium = Medium_Liquid),
    redeclare Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump
      evaporatorPump(
      final assumeIsenthalpicPump=true,
      final avoid_events=true,
      redeclare final package Medium = Medium_Liquid),
    VFlowInput_ads1(y=scale_ads*activateAdsorberVolumeFlow_ads1*(
          openEvaporator_ads1*V_flow_ads + openCondenser_ads1*V_flow_des)),
    VFlowInput_ads2(y=scale_ads*activateAdsorberVolumeFlow_ads2*(
          openEvaporator_ads2*V_flow_ads + openCondenser_ads2*V_flow_des)),
    redeclare
      Components.Sensors.Fluid.ModelicaMediaLibrary.Liquid_SpecificEnthalpy
      specificEnthalpySensor_recOut(final allowFlowReversal=true,
      redeclare final package Medium = Medium_Liquid),
    redeclare
      Components.Sensors.Fluid.ModelicaMediaLibrary.Liquid_SpecificEnthalpy
      specificEnthalpySensor_condOut(final allowFlowReversal=true,
      redeclare final package Medium = Medium_Liquid),
    redeclare Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump
      recoolerPump(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      recoolerInlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      condenserOutlet(redeclare final package Medium = Medium_Liquid));

  //
  // Definition of paramters
  //
    replaceable package Medium_Liquid =
      Modelica.Media.Water.ConstantPropertyLiquidWater
      annotation (choicesAllMatching=true);
//     replaceable package Medium_Liquid =
//       Modelica.Media.Water.WaterIF97_R1pT
//       annotation (choicesAllMatching=true);

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression TInput_ads1(y=T_input_ads1)
    "Temperature input"
    annotation (Placement(transformation(extent={{-120,-10},{-100,-30}})));
  Modelica.Blocks.Sources.RealExpression TInput_ads2(y=T_input_ads2)
    "Temperature input"
    annotation (Placement(transformation(extent={{120,-10},{100,-30}})));

  //
  // Definition of variables
  //
public
  Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
    T_med * T_hot
    "Auxillary variable to see variables in MoBA MUSCOD";

  Modelica.SIunits.Energy E_E(start=0, fixed=true)
    "Integrated exergy flow of evaporator";
  Modelica.SIunits.Energy E_C(start=0, fixed=true)
    "Integrated exergy flow of condenser";
  Modelica.SIunits.Energy E_A2(start=0, fixed=true)
    "Integrated exergy flow of adsorber 1";
  Modelica.SIunits.Energy E_A1(start=0, fixed=true)
    "Integrated exergy flow of adsorber 2";

  Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
    "Useful heat provided by adsorber during adsorption";
  Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
    "Useful heat provided by adsorber during adsorption";

  Modelica.SIunits.Energy E_A_input1(start=0, fixed=true)
    "Provided exergy to adsorber for desorption";
  Modelica.SIunits.Energy E_A_use1(start=0, fixed=true)
    "Useful exergy provided by adsorber during adsorption";
  Modelica.SIunits.Energy E_A_input2(start=0, fixed=true)
    "Provided exergy to adsorber for desorption";
  Modelica.SIunits.Energy E_A_use2(start=0, fixed=true)
    "Useful exergy provided by adsorber during adsorption";

  Modelica.SIunits.Energy W_el_pumpEvap(start=0, fixed=true)
    "Electrical work required by evaporator pump";
  Modelica.SIunits.Energy W_el_pumpCond(start=0, fixed=true)
    "Electrical work required by condenser pump";
  Modelica.SIunits.Energy W_el_pumpAds1(start=0, fixed=true)
    "Electrical work required by first adsorber pump";
  Modelica.SIunits.Energy W_el_pumpAds2(start=0, fixed=true)
    "Electrical work required by second adsorber pump";
  Modelica.SIunits.Energy W_el_pumpCooler(start=0, fixed=true)
    "Electrical work required by recooler pump";
  Modelica.SIunits.Energy W_el_cooler(start=0, fixed=true)
    "Electrical work required by condenser's dry cooler";

  Real Q_A_SHP_sor(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor";
  Real Q_A_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor_ads";
  Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

  Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
    (AdHT.summary.Q_A_ads1_input+
     AdHT.summary.Q_A_ads2_input+
     AdHT.summary.Q_E+
     Modelica.Constants.small)
    "Coefficient of performance";

  Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
    (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
    "Exergy coefficient of performance";

  Real EER(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
    (W_el_pumpEvap+W_el_pumpCond+W_el_pumpAds1+W_el_pumpAds2+W_el_cooler+
    W_el_pumpCooler+Modelica.Constants.small)
    "Energy efficiency ratio";

  Real EER_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
    (W_el_pumpEvap+W_el_pumpCond+W_el_pumpAds1+W_el_pumpAds2+W_el_cooler+
    W_el_pumpCooler+Modelica.Constants.small)
    "Exergy energy efficiency ratio";

  Modelica.SIunits.HeatFlowRate E_flow_E=
    AdHT.summary.evaporator.DH_liquid -
    AdHT.summary.evaporator.m_flow_liq_inlet*T_amb*(
    Medium_Liquid.specificEntropy(
      AdHT.evaporator.heatExchangerTubes.stateProperties_portA) -
    Medium_Liquid.specificEntropy(
      AdHT.evaporator.heatExchangerTubes.stateProperties_portB))
    "Evaporator exergy flow rate: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate E_flow_C=
    AdHT.summary.condenser.DH_liquid -
    AdHT.summary.condenser.m_flow_liq_inlet*T_amb*(
    Medium_Liquid.specificEntropy(
      AdHT.condenser.heatExchangerTubes.stateProperties_portA) -
    Medium_Liquid.specificEntropy(
      AdHT.condenser.heatExchangerTubes.stateProperties_portB))
    "Condenser exergy flow rate: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate E_flow_A1=
    AdHT.summary.adsorberBedOne.DH_liquid -
    AdHT.summary.adsorberBedOne.m_flow_liq_inlet*T_amb*(
    Medium_Liquid.specificEntropy(
      AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portA) -
    Medium_Liquid.specificEntropy(
      AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB))
    "Exergy flow rate of adsorber: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate E_flow_A2=
    AdHT.summary.adsorberBedTwo.DH_liquid -
    AdHT.summary.adsorberBedTwo.m_flow_liq_inlet*T_amb*(
    Medium_Liquid.specificEntropy(
      AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portA) -
    Medium_Liquid.specificEntropy(
      AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB))
    "Exergy flow rate of adsorber: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate Q_flow_A_use1=
    if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
    then AdHT.summary.adsorberBedOne.DH_liquid else 0
    "Heat flow rate of adsorber: Positive value = From wall into liquid";

  Modelica.SIunits.HeatFlowRate Q_flow_A_use2=
    if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
    then AdHT.summary.adsorberBedTwo.DH_liquid else 0
    "Heat flow rate of adsorber: Positive value = From wall into liquid";

  Modelica.SIunits.HeatFlowRate E_flow_A_input1=
    if noEvent(AdHT.summary.adsorberBedOne.DH_liquid > 0 and openCondenser_ads1 > 0.5)
    then E_flow_A1 else 0
    "Exergy flow rate of adsorber: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate E_flow_A_use1=
    if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
    then E_flow_A1 else 0
    "Exergy flow rate of adsorber: Positive value = From wall into liquid";

  Modelica.SIunits.HeatFlowRate E_flow_A_input2=
    if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid > 0 and openCondenser_ads2 > 0.5)
    then E_flow_A2 else 0
    "Exergy flow rate of adsorber: Positive value = From liquid into wall";

  Modelica.SIunits.HeatFlowRate E_flow_A_use2=
    if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
    then E_flow_A2 else 0
    "Exergy flow rate of adsorber: Positive value = From wall into liquid";

equation
  //
  // Calculation of energies
  //
  der(W_el_pumpEvap) = evaporatorPump.P_drive;
  der(W_el_pumpCond) = condenserPump.P_drive;
  der(W_el_pumpAds1) = adsorberPump1.P_drive;
  der(W_el_pumpAds2) = adsorberPump2.P_drive;
  der(W_el_pumpCooler) = recoolerPump.P_drive;
  der(W_el_cooler) = condenserCooler.P_el_fans;

  der(E_E) = E_flow_E;
  der(E_C) = E_flow_C;
  der(E_A1) = E_flow_A1;
  der(E_A2) = E_flow_A2;

  der(Q_A_use1) = Q_flow_A_use1;
  der(Q_A_use2) = Q_flow_A_use2;

  der(E_A_input1) = E_flow_A_input1;
  der(E_A_use1) = E_flow_A_use1;
  der(E_A_input2) = E_flow_A_input2;
  der(E_A_use2) = E_flow_A_use2;

  der(Q_A_SHP_sor) = (Q_flow_A_use1+
    Q_flow_A_use2)/
    (2*m_sorbent);
  der(Q_A_SHP_sor_ads) = (Q_flow_A_use1+
    Q_flow_A_use2)/
    (2*m_sorbent +
    AdHT.summary.mass_hx_ads);
  der(Q_A_SHP_sor_ads_evp_cond) = (Q_flow_A_use1+
    Q_flow_A_use2)/
    (2*m_sorbent +
    AdHT.summary.mass_hx_ads +
    AdHT.summary.mass_hx_evap +
    AdHT.summary.mass_hx_cond);

  //
  // Connection of signals
  //
  connect(AdHT.statusValveEvaporator_adsorberBedOne, EvaporatorInput_ads1.y)
    annotation (Line(points={{-9,-33},{-9,-44},{-16,-44},{-16,-49}}, color={0,
          0,127}));
  connect(CondenserInput_ads1.y, AdHT.statusValveCondenser_adsorberBedOne)
    annotation (Line(points={{-24,-49},{-24,-40},{-15,-40},{-15,-33}}, color={
          0,0,127}));
  connect(AdHT.statusValveEvaporator_adsorberBedTwo, EvaporatorInput_ads2.y)
    annotation (Line(points={{9,-33},{9,-44},{16,-44},{16,-49}}, color={0,0,127}));
  connect(AdHT.statusValveCondenser_adsorberBedTwo, CondenserInput_ads2.y)
    annotation (Line(points={{15,-33},{15,-40},{24,-40},{24,-49}}, color={0,0,
          127}));
  connect(TInput_ads1.y, adsorberBedOneInlet.T_input) annotation (Line(points={{-99,-20},
          {-96,-20},{-96,-21},{-81.2,-21}},           color={0,0,127}));
  connect(TInput_ads2.y, adsorberBedTwoInlet.T_input) annotation (Line(points={{99,-20},
          {94,-20},{94,-21},{81.2,-21}},          color={0,0,127}));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  Feburary 1, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end TwoBedAdHT;

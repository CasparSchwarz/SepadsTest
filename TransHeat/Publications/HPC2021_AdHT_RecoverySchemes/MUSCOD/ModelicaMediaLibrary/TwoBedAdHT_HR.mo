within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.MUSCOD.ModelicaMediaLibrary;
model TwoBedAdHT_HR
  "Model of a two-bed adsorption heat transformer with heat recovery"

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
  extends TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialTwoBedAdHT(
    EvaporatorInput_ads1(y=openEvaporator_ads1),
    CondenserInput_ads1(y=openCondenser_ads1),
    redeclare
      TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary.TwoBedHeatTransformer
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
      condenserOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedOneOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedOneInlet(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
      use_mFlowInput=true,
      use_xiInput=false,
      use_hInput=true,
      use_VFlowInput=false,
      use_TInput=false,   redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      evaporatorInlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      evaporatorOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedTwoOutlet(redeclare final package Medium = Medium_Liquid),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberBedTwoInlet(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
      use_mFlowInput=true,
      use_hInput=true,
      use_VFlowInput=false,
      use_TInput=false,   redeclare final package Medium = Medium_Liquid),
    EvaporatorInput_ads2(y=openEvaporator_ads2),
    CondenserInput_ads2(y=openCondenser_ads2));

  //
  // Definition of paramters
  //
//     replaceable package Medium_Liquid =
//       Modelica.Media.Water.ConstantPropertyLiquidWater
//       annotation (choicesAllMatching=true);
    replaceable package Medium_Liquid =
      Modelica.Media.Water.WaterIF97_R1pT
      annotation (choicesAllMatching=true);

protected
  final parameter Modelica.SIunits.Density d_liq_recovery=
    Medium_Liquid.density_pT(p=10*1e5, T=(T_med+T_hot)/2)
    "Density of heat transfer fluid during recovery phase (i.e., introduced to
    avoid nonlinear system of equations";

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression MFlowInput_ads1(y=if noEvent(
    openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then -scale_ads*
    V_flow_des*d_liq_recovery else -scale_ads*
    activateAdsorberVolumeFlow_ads1*(openEvaporator_ads1*V_flow_ads +
    openCondenser_ads1*V_flow_des)*
    Medium_Liquid.density_pT(p=adsorberBedOneInlet.port.p, T=T_input_ads1))
    "Mass flow input"
    annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
  Modelica.Blocks.Sources.RealExpression hInput_ads1(y=if noEvent(
    openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then
    Medium_Liquid.specificEnthalpy(AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB)
    else
    Medium_Liquid.specificEnthalpy_pT(p=adsorberBedOneInlet.port.p, T=T_input_ads1))
    "Specific enthalpy input"
    annotation (Placement(transformation(extent={{-100,-8},{-80,-28}})));
  Modelica.Blocks.Sources.RealExpression hInput_ads2(y=if noEvent(
    openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
    Medium_Liquid.specificEnthalpy(AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB)
    else
    Medium_Liquid.specificEnthalpy_pT(p=adsorberBedTwoInlet.port.p, T=T_input_ads2))
    "Specific enthalpy input"
    annotation (Placement(transformation(extent={{100,-8},{80,-28}})));
  Modelica.Blocks.Sources.RealExpression MFlowInput_ads2(y=if noEvent(
    openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
    -scale_ads*V_flow_des*d_liq_recovery else -scale_ads*
    activateAdsorberVolumeFlow_ads2*(openEvaporator_ads2*V_flow_ads +
    openCondenser_ads2*V_flow_des)*
    Medium_Liquid.density_pT(p=adsorberBedTwoInlet.port.p, T=T_input_ads2))
    "Mass flow input"
  annotation (Placement(transformation(extent={{100,-20},{80,0}})));

  //
  // Definition of variables
  //
public
  Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
    T_med * T_hot * DT_SHC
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

  Real Q_E_SHP_sor(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor";
  Real Q_E_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor_ads";
  Real Q_E_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
    "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

  Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
    (AdHT.summary.Q_A_ads1_input+
     AdHT.summary.Q_A_ads2_input+
     AdHT.summary.Q_E+
     Modelica.Constants.small)
    "Exergy coefficient of performance";

  Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
    (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
    "Exergy coefficient of performance";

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

  der(Q_E_SHP_sor) = -(Q_flow_A_use1+
    Q_flow_A_use2)/
    (2*m_sorbent);
  der(Q_E_SHP_sor_ads) = -(Q_flow_A_use1+
    Q_flow_A_use2)/
    (2*m_sorbent +
    AdHT.summary.mass_hx_ads);
  der(Q_E_SHP_sor_ads_evp_cond) = -(Q_flow_A_use1+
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
  connect(hInput_ads1.y, adsorberBedOneInlet.h_input)
    annotation (Line(points={{-79,-18},{-61.2,-18}}, color={0,0,127}));
  connect(MFlowInput_ads2.y, adsorberBedTwoInlet.m_flow_input)
    annotation (Line(points={{79,-10},{61.2,-10}}, color={0,0,127}));
  connect(hInput_ads2.y, adsorberBedTwoInlet.h_input)
    annotation (Line(points={{79,-18},{61.2,-18}}, color={0,0,127}));
  connect(MFlowInput_ads1.y, adsorberBedOneInlet.m_flow_input)
    annotation (Line(points={{-79,-10},{-61.2,-10}}, color={0,0,127}));
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
end TwoBedAdHT_HR;

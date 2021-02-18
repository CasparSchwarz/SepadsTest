within TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary.Tester;
model test_twoBedHeatTransformer_MR
  "Model to test two-bed adsorption chiller model"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  TwoBedHeatTransformer adsorptionHeatTransformer(
    evaporatorGeometry(length=7),
    condenserGeometry(length=6),
    adsorberGeometry(length_hx=10),
    allow_massRecovery=true,
    TInitial_evap_liquidCell_1=363.15,
    TInitial_evap_liquidCell_N=363.15,
    TInitial_evap_wallCell_1=363.15,
    TInitial_evap_wallCell_N=363.15,
    TInitial_ads_liquidCell_1=363.15,
    TInitial_ads_liquidCell_N=363.15,
    TInitial_ads_wallCell_1=363.15,
    TInitial_ads_wallCell_N=363.15,
    TInitial_ads_WPair=363.15,
    TInitial_evap_VLE=363.15)
    "Model of the two-bed adsorption heat transformer with mass recovery"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount
    cycleController(
    T_low=303.15,
    T_medium=363.15,
    T_hot=383.15)
             "Model of the phase time controller"
    annotation (Placement(transformation(extent={{-20,60},{20,100}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression VFlowInput_ads1(y=cycleController.V_flow_A1
        *(-10/1000/60)) "Volume flow input"
    annotation (Placement(transformation(extent={{-100,-16},{-80,4}})));
  Modelica.Blocks.Sources.RealExpression TInput_ads1(y=cycleController.T_A1)
    "Temperature input"
    annotation (Placement(transformation(extent={{-100,-10},{-80,-30}})));
  Modelica.Blocks.Sources.RealExpression CondenserInput_ads1(y=cycleController.openCondenser_ads1)
    "Status of condenser valve"
    annotation (Placement(transformation(extent={{-40,-70},{-20,-50}})));
  Modelica.Blocks.Sources.RealExpression EvaporatorInput_ads1(y=cycleController.openEvaporator_ads1)
    "Status of evaporator valve"
    annotation (Placement(transformation(extent={{-40,-90},{-20,-70}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    use_VFlowInput=true,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,-20},{-50,0}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,0},{-50,20}})));
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary evaporatorInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=363.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for evaporator"
    annotation (Placement(transformation(extent={{-70,-50},{-50,-30}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary evaporatorOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for evaporator"
    annotation (Placement(transformation(extent={{50,-50},{70,-30}})));
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary condenserInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=303.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for condenser"
    annotation (Placement(transformation(extent={{-70,30},{-50,50}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary condenserOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for condenser"
    annotation (Placement(transformation(extent={{50,30},{70,50}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberOutlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,0},{50,20}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberInlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    use_VFlowInput=true,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,-20},{50,0}})));

  Modelica.Blocks.Sources.RealExpression VFlowInput_ads2(y=cycleController.V_flow_A2
        *(-10/1000/60)) "Volume flow input"
    annotation (Placement(transformation(extent={{100,-16},{80,4}})));
  Modelica.Blocks.Sources.RealExpression TInput_ads2(y=cycleController.T_A2)
    "Temperature input"
    annotation (Placement(transformation(extent={{100,-10},{80,-30}})));
  Modelica.Blocks.Sources.RealExpression CondenserInput_ads2(y=cycleController.openCondenser_ads2)
    "Status of condenser valve"
    annotation (Placement(transformation(extent={{40,-70},{20,-50}})));
  Modelica.Blocks.Sources.RealExpression EvaporatorInput_ads2(y=cycleController.openEvaporator_ads2)
    "Status of evaporator valve"
    annotation (Placement(transformation(extent={{40,-90},{20,-70}})));

  Modelica.Blocks.Sources.RealExpression MassRecoveryInput(y=cycleController.openMassRecoveryValves)
    "Status of mass recovery valves" annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-90})));
equation
  //
  // Connection of fluid ports
  //
  connect(evaporatorInlet.port, adsorptionHeatTransformer.evaporator_in)
    annotation (Line(
      points={{-60,-40},{-40,-40},{-40,-21},{-30,-21}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionHeatTransformer.evaporator_out, evaporatorOutlet.port)
    annotation (Line(
      points={{30,-21},{40,-21},{40,-40},{60,-40}},
      color={28,108,200},
      thickness=1));
  connect(condenserInlet.port, adsorptionHeatTransformer.condenser_in)
    annotation (Line(
      points={{-60,40},{-40,40},{-40,21},{-30,21}},
      color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, adsorptionHeatTransformer.condenser_out)
    annotation (Line(
      points={{60,40},{40,40},{40,21},{30,21}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet.port, adsorptionHeatTransformer.adsorberBedOne_in)
    annotation (Line(
      points={{-60,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
      color={28,108,200},
      thickness=1));
  connect(adsorberOutlet.port, adsorptionHeatTransformer.adsorberBedOne_out)
    annotation (Line(
      points={{-60,10},{-40,10},{-40,4.2},{-30,4.2}},
      color={28,108,200},
      thickness=1));
  connect(CondenserInput_ads1.y, adsorptionHeatTransformer.statusValveCondenser_adsorberBedOne)
    annotation (Line(points={{-19,-60},{-15,-60},{-15,-33}}, color={0,0,127}));
  connect(EvaporatorInput_ads1.y, adsorptionHeatTransformer.statusValveEvaporator_adsorberBedOne)
    annotation (Line(points={{-19,-80},{-9,-80},{-9,-33}}, color={0,0,127}));
  connect(TInput_ads1.y, adsorberInlet.T_input) annotation (Line(points={{-79,-20},
          {-70,-20},{-70,-17},{-61.2,-17}}, color={0,0,127}));
  connect(VFlowInput_ads1.y, adsorberInlet.V_flow_input) annotation (Line(
        points={{-79,-6},{-70,-6},{-70,-9},{-61.2,-9}}, color={0,0,127}));
  connect(adsorberOutlet_bed2.port, adsorptionHeatTransformer.adsorberBedTwo_out)
    annotation (Line(
      points={{60,10},{40,10},{40,4.8},{30,4.8}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed2.port, adsorptionHeatTransformer.adsorberBedTwo_in)
    annotation (Line(
      points={{60,-10},{40,-10},{40,-3},{30,-3}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionHeatTransformer.statusValveCondenser_adsorberBedTwo,
    CondenserInput_ads2.y)
    annotation (Line(points={{15,-33},{15,-60},{19,-60}}, color={0,0,127}));
  connect(adsorptionHeatTransformer.statusValveEvaporator_adsorberBedTwo,
    EvaporatorInput_ads2.y)
    annotation (Line(points={{9,-33},{9,-80},{19,-80}}, color={0,0,127}));
  connect(TInput_ads2.y, adsorberInlet_bed2.T_input) annotation (Line(points={{79,
          -20},{72,-20},{72,-17},{61.2,-17}}, color={0,0,127}));
  connect(VFlowInput_ads2.y, adsorberInlet_bed2.V_flow_input) annotation (Line(
        points={{79,-6},{72,-6},{72,-9},{61.2,-9}}, color={0,0,127}));
  connect(MassRecoveryInput.y, adsorptionHeatTransformer.statusValveMassRecovery_adsorberBedOne)
    annotation (Line(points={{0,-79},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
  connect(adsorptionHeatTransformer.statusValveMassRecovery_adsorberBedTwo,
    adsorptionHeatTransformer.statusValveMassRecovery_adsorberBedOne)
    annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=10000), Documentation(revisions="<html>
<ul>
  <li>
  January 27, 2021, by Mirko Engelpracht:<br/>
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
end test_twoBedHeatTransformer_MR;

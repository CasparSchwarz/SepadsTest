within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_PureFluidPhaseSeperator_SorpLib
  "Model to test ideal phase separator"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  Seperators.PureFluid idealVLEPhaseSeparator(
    nPorts_Vapour=2,
    volume=0.005,
    area=0.03,
    nPorts_Liquid=1) "Ideal phase separator" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,50})));

  SorpLib.Components.Cells.VLEPhaseSeparator.VLEPhaseSeparator
    idealPhaseSeparator_SorpLib(
    volume=0.005,
    area=0.03,
    dInitial=600,
    TInitial=298.15,
    k=1,
    n=2)
    "Ideal phase separator"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},
        rotation=90,origin={0,-50})));

  //
  // Definition of boundaries
  //
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1_1(
    use_massFlowRateInput=true) "VLE boundary at working cell port A"
    annotation (Placement(transformation(extent={{-44,70},{-36,50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1_2(
    use_massFlowRateInput=true)
    "VLE boundary at working cell port A"
    annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
    m_flowFixed=-0.001)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,40},{44,60}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    boundaryType="Q_flow",
    TFixed=433.15,
    Q_flowFixed=-2200) "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));

  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA2_1(
    use_massFlowRateInput=true)
    "VLE boundary at working cell port A"
    annotation (Placement(transformation(extent={{-44,-70},{-36,-50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA2_2(
    use_massFlowRateInput=true)
    "VLE boundary at working cell port A"
    annotation (Placement(transformation(extent={{-44,-30},{-36,-50}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    boundaryType="Q_flow",
    TFixed=433.15,
    Q_flowFixed=-2200)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-10})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB2(
    m_flowFixed=-0.001)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-60},{44,-40}})));

  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=0.001,
    offset=0,
    startTime=100)
    annotation (Placement(transformation(extent={{-85,5},{-75,15}})));
  Modelica.Blocks.Sources.Step stepVLEBoundary2(
    height=-0.001,
    offset=0.001,
    startTime=50)
    annotation (Placement(transformation(extent={{-85,-15},{-75,-5}})));

  //
  // Definition of variables
  //
public
  Real diff_T = idealVLEPhaseSeparator.T - idealPhaseSeparator_SorpLib.T
    "Difference of equilibrium temperature";
  Real diff_d = idealVLEPhaseSeparator.d - idealPhaseSeparator_SorpLib.d
    "Difference of equilibrium density";
  Real diff_u = idealVLEPhaseSeparator.u - idealPhaseSeparator_SorpLib.u
    "Difference of equilibrium internal energy";
  Real diff_X = idealVLEPhaseSeparator.X - idealPhaseSeparator_SorpLib.X
    "Difference of equilibrium vapour mass fraction";
  Real diff_mass = idealVLEPhaseSeparator.mass - idealPhaseSeparator_SorpLib.mass
    "Difference of equilibrium mass";

equation
  //
  // Connections
  //
  connect(stepVLEBoundary2.y, boundaryA1_2.m_flow_in) annotation (Line(points={{
          -74.5,-10},{-66,-10},{-66,42},{-44,42}}, color={0,0,127}));
  connect(stepVLEBoundary2.y, boundaryA2_2.m_flow_in) annotation (Line(points={{
          -74.5,-10},{-66,-10},{-66,-42},{-44,-42}}, color={0,0,127}));
  connect(heatBoundary1.heatPort, idealVLEPhaseSeparator.heatPort) annotation (
      Line(
      points={{0,80},{0,56}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA1_1.port, idealVLEPhaseSeparator.vlePortVapour[1])
    annotation (Line(
      points={{-40,60},{-20,60},{-20,50},{-8.5,50}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryA1_2.port, idealVLEPhaseSeparator.vlePortVapour[2])
    annotation (Line(
      points={{-40,40},{-20,40},{-20,50},{-9.5,50}},
      color={153,204,0},
      thickness=0.5));
  connect(heatBoundary2.heatPort, idealPhaseSeparator_SorpLib.heatPort)
    annotation (Line(
      points={{0,-10},{0,-46}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryB2.port, idealPhaseSeparator_SorpLib.vleLiquidPort[1])
    annotation (Line(
      points={{40,-50},{6,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryA2_2.port, idealPhaseSeparator_SorpLib.vleVapourPort[1])
    annotation (Line(
      points={{-40,-40},{-20,-40},{-20,-50},{-5.5,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryA2_1.port, idealPhaseSeparator_SorpLib.vleVapourPort[2])
    annotation (Line(
      points={{-40,-60},{-20,-60},{-20,-50},{-6.5,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(stepVLEBoundary1.y, boundaryA1_1.m_flow_in) annotation (Line(points={{
          -74.5,10},{-60,10},{-60,58},{-44,58}}, color={0,0,127}));
  connect(stepVLEBoundary1.y, boundaryA2_1.m_flow_in) annotation (Line(points={{
          -74.5,10},{-60,10},{-60,-58},{-44,-58}}, color={0,0,127}));
  connect(idealVLEPhaseSeparator.vlePortLiquid[1], boundaryB1.port) annotation (
      Line(
      points={{9,50},{40,50}},
      color={153,204,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_PureFluidPhaseSeperator_SorpLib;

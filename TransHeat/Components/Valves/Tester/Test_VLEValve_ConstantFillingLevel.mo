within TransHeat.Components.Valves.Tester;
model Test_VLEValve_ConstantFillingLevel
  "Model to test VLE valve that ensured a constant filling level of one component"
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
  PhaseSeperators.IdealVLEPhaseSeparator condenser(
    volume=0.002,
    dInitial=200,
    nPorts_Vapour=1,
    nPorts_Liquid=1)
    "Dummy model for condenser"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  VLEValve_ConstantFillingLevel vLEValve_ConstantFillingLevel(
    setPoint_fillingLevel=0.1,
    restrictFlow_BA=true,
    fillingLevel=condenser.l_relative)
    "Ideal return valve"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=90,origin={0,0})));

  PhaseSeperators.IdealVLEPhaseSeparator evaporator(
    dInitial=300,
    nPorts_Liquid=1,
    nPorts_Vapour=1)
    "Dummy model for evaporator"
    annotation (Placement(transformation(extent={{-10,-40},{10,-60}})));

protected
  HeatTransfers.HeatTransfer heatTransfer_condenser(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
        constantAlphaA=1000))
        "Heat transfer model for condenser"
    annotation (Placement(transformation(extent={{40,46},{20,54}})));
  HeatTransfers.HeatTransfer heatTransfer_evaporator(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
        constantAlphaA=1000))
    "Heat transfer model for evaporator"
    annotation (Placement(transformation(extent={{40,-54},{20,-46}})));

  //
  // Definition of boundaries
  //
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryCondenser(
    boundaryType="m_flow",
    pFixed=10000,
    use_massFlowRateInput=true,
    streamVariablesInputType="h",
    hFixed=2.5e6)
    "VLE boundary for condenser"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=270,origin={0,70})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryEvaporator(
    boundaryType="m_flow",
    pFixed(displayUnit="kPa") = 3000,
    use_massFlowRateInput=true,
    streamVariablesInputType="T",
    TFixed=333.15)
    "VLE boundary for evaporator"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={0,-70})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_condenser(
    Q_flowFixed=-2200,
    boundaryType="T",
    TFixed=308.15)
    "Heat boundary for condenser"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},
        rotation=0,origin={50,50})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_evaporator(
    Q_flowFixed=-2200,
    boundaryType="T",
    TFixed=288.15)
    "Heat boundary for evaporator"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},
        rotation=0,origin={50,-50})));

  Modelica.Blocks.Sources.Sine condenser_input(
    amplitude=-0.0005,
    offset=0,
    freqHz=1/1000)
     "Input for condenser"
    annotation (Placement(transformation(extent={{-40,70},{-20,90}})));
  Modelica.Blocks.Sources.Sine evaporator_input(
    amplitude=-0.001,
    offset=0.001,
    freqHz=1/1000)
    "Input for evaporator"
    annotation (Placement(transformation(extent={{-40,-70},{-20,-90}})));

equation
  //
  // Connections
  //
  connect(condenser_input.y, boundaryCondenser.m_flow_in)
    annotation (Line(points={{-19,80},{-2,80},{-2,74}}, color={0,0,127}));
  connect(boundaryCondenser.port, condenser.vlePortVapour[1]) annotation (Line(
      points={{0,70},{0,59}},
      color={153,204,0},
      thickness=0.5));
  connect(condenser.vlePortLiquid[1], vLEValve_ConstantFillingLevel.vlePortB)
    annotation (Line(
      points={{0,41},{0,10}},
      color={153,204,0},
      thickness=0.5));
  connect(vLEValve_ConstantFillingLevel.vlePortA, evaporator.vlePortLiquid[1])
    annotation (Line(
      points={{0,-10},{0,-41}},
      color={153,204,0},
      thickness=0.5));
  connect(evaporator.vlePortVapour[1], boundaryEvaporator.port) annotation (Line(
      points={{0,-59},{0,-70}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryEvaporator.m_flow_in, evaporator_input.y)
    annotation (Line(points={{2,-74},{2,-80},{-19,-80}}, color={0,0,127}));
  connect(condenser.heatPort, heatTransfer_condenser.heatPortB[1]) annotation (
      Line(
      points={{6,50},{20,50}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer_condenser.heatPortA[1], heatBoundary_condenser.heatPort)
    annotation (Line(
      points={{40,50},{50,50}},
      color={204,0,0},
      thickness=0.5));
  connect(evaporator.heatPort, heatTransfer_evaporator.heatPortB[1]) annotation (
     Line(
      points={{6,-50},{20,-50}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer_evaporator.heatPortA[1], heatBoundary_evaporator.heatPort)
    annotation (Line(
      points={{40,-50},{50,-50}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1500));
end Test_VLEValve_ConstantFillingLevel;

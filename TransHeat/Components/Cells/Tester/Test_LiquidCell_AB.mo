within TransHeat.Components.Cells.Tester;
model Test_LiquidCell_AB
  "Model to test liquid cells"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
    TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WillBeRemoved.Liquid.LiquidCell liquidCell1(
    redeclare model HeatTransferModel =
        TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA (constantAlphaA=5),

    steadyStateEnergy=false,
    steadyStateContinuity=false)
    "Model of a liquid cell using finite volume approach for balancing: No steady-state balances"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  WillBeRemoved.Liquid.LiquidCell liquidCell2(
    redeclare model HeatTransferModel =
        TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA (constantAlphaA=5),

    steadyStateEnergy=false,
    steadyStateContinuity=true)
    "Model of a liquid cell using finite volume approach for balancing: Steady-state mass balance"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  WillBeRemoved.Liquid.LiquidCell liquidCell3(
    redeclare model HeatTransferModel =
        TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA (constantAlphaA=5),

    steadyStateEnergy=true,
    steadyStateContinuity=true)
    "Model of a liquid cell using finite volume approach for balancing: Steady-state balances"
    annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

  //
  // Definition of boundaries
  //
protected
  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow",
     m_flowFixed=-0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,30},{44,50}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    boundaryType="Q_flow",
    Q_flowFixed=-100)
    "Heat source boundary of fluid cell"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
    m_flowFixed=-0.001)
    "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-10},{44,10}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    boundaryType="Q_flow",
    Q_flowFixed=-100)
    "Heat source boundary of fluid cell"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet3(
    boundaryType="m_flow",
    m_flowFixed=-0.001)
    "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet3(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary3(
    boundaryType="Q_flow",
    Q_flowFixed=-100)
    "Heat source boundary of fluid cell"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port, liquidCell1.portA) annotation (Line(
      points={{-40,40},{-7,40}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidCell1.portB, boundary_outlet1.port) annotation (Line(
      points={{5,40},{40,40}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary1.heatPort, liquidCell1.heatPort) annotation (Line(
      points={{0,60},{0,46}},
      color={204,0,0},
      thickness=0.5));
  connect(boundary_inlet2.port, liquidCell2.portA) annotation (Line(
      points={{-40,0},{-7,0}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidCell2.portB, boundary_outlet2.port) annotation (Line(
      points={{5,0},{40,0}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary2.heatPort, liquidCell2.heatPort) annotation (Line(
      points={{0,20},{0,6}},
      color={204,0,0},
      thickness=0.5));
  connect(boundary_inlet3.port, liquidCell3.portA) annotation (Line(
      points={{-40,-40},{-7,-40}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidCell3.portB, boundary_outlet3.port) annotation (Line(
      points={{5,-40},{40,-40}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary3.heatPort, liquidCell3.heatPort) annotation (Line(
      points={{0,-20},{0,-34}},
      color={204,0,0},
      thickness=0.5));

  annotation (experiment(StopTime=1000));
end Test_LiquidCell_AB;

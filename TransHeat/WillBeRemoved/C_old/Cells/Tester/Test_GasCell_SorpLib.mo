within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_GasCell_SorpLib "Model to test gas cells"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.GasTypes.TILMedia_MoistAir gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  Gas.GasCell gasCell(
    cellGeometry(
      psi=1,
      hydraulicDiameter=0.01,
      length=1),
    redeclare model PressureDropModel =
        TransportPhenomena.PressureDrop.Gas.ZeroPressureDrop,
    TInitial=328.15,
    redeclare model HeatTransferModel_HeatPortA =
        TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA (constantAlphaA=
            5),
    redeclare model HeatTransferModel_HeatPortB =
        TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA (constantAlphaA=
            5)) "Model of gas cell"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  SorpLib.Components.Cells.Gas.Gas gasCell_SorpLib(
    cellGeometry=cellGeometry,
    redeclare model PressureDropModel =
        SorpLib.Components.Cells.Gas.PressureDropCorrelations.ZeroPressureDrop,
    includeDefaultSummary=false,
    m_flowStart=1e-4,
    TInitial=328.15,
    pInitial=101325)
    "Gas cell as implemented in SorpLib library"
    annotation (Placement(transformation(extent={{-10,-60},{10,-40}})));

protected
  Modelica.Blocks.Sources.Step stepGasBoundary1(
    height=-0.003,
    startTime=200,
    offset=0.006)
    "Step for mass flow rate"
    annotation (Placement(transformation(extent={{-75,-5},{-65,5}})));

  SorpLib.Components.HeatTransfer.HeatTransfer heatTransfer2(redeclare model
      HeatTransfer =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=5))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-8,-4},{8,4}},rotation=270,origin={0,-26})));

  //
  // Definition of boundaries
  //
  TIL.GasComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    streamVariablesInputType="h")
    "Boundary at inlet of gas cell"
    annotation (Placement(transformation(extent={{-34,40},{-26,60}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet1(
    streamVariablesInputType="T",
    boundaryType="p",
    use_massFlowRateInput=false)
    "Boundary at outlet of gas cell"
    annotation (Placement(transformation(extent={{34,40},{26,60}})));

  TIL.GasComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    streamVariablesInputType="h")
    "Boundary at inlet of gas cell"
    annotation (Placement(transformation(extent={{-34,-40},{-26,-60}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet2(
    streamVariablesInputType="T",
    boundaryType="p",
    use_massFlowRateInput=false)
    "Boundary at outlet of gas cell"
    annotation (Placement(transformation(extent={{34,-40},{26,-60}})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-10})));

  //
  // Definition of geometry model for TIL cell
  //
  inner SorpLib.Components.Cells.Gas.Geometry.CellGeometry cellGeometry(
    length=1,
    hydraulicDiameter=0.01,
    flowCrossSection=(Modelica.Constants.pi/4*0.01^2),
    psi=1)
    "Gas geometry for SorpLib cell"
    annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

  //
  // Definition of variables
  //
public
  Real diff_p = gasCell.gas.p - gasCell_SorpLib.gas.p
    "Difference of pressure";
  Real diff_T = gasCell.gas.T - gasCell_SorpLib.gas.T
    "Difference of temperature";
  Real diff_h = gasCell.gas.h - gasCell_SorpLib.gas.h
    "Difference of specific enthalpy";
  Real diff_mass = gasCell.mass - gasCell_SorpLib.massGas
    "Difference of mass";
  Real diff_drhodt = gasCell.drhodt - gasCell_SorpLib.drhodt
    "Difference of derivative of desnsity with respect to time";

equation
  //
  // Connections
  //
  connect(heatTransfer2.heatPortB[1], gasCell_SorpLib.heatPortB) annotation (
      Line(
      points={{0,-34},{0,-40}},
      color={204,0,0},
      thickness=0.5));
  connect(stepGasBoundary1.y, boundary_inlet1.m_flow_in) annotation (Line(
        points={{-64.5,0},{-50,0},{-50,52},{-34,52}}, color={0,0,127}));
  connect(stepGasBoundary1.y, boundary_inlet2.m_flow_in) annotation (Line(
        points={{-64.5,0},{-50,0},{-50,-52},{-34,-52}}, color={0,0,127}));
  connect(boundary_inlet2.port, gasCell_SorpLib.gasPortA) annotation (Line(
      points={{-30,-50},{-10,-50}},
      color={255,153,0},
      thickness=0.5));
  connect(gasCell_SorpLib.gasPortB, boundary_outlet2.port) annotation (Line(
      points={{9.8,-50},{30,-50}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_inlet1.port, gasCell.gasPortA) annotation (Line(
      points={{-30,50},{-7,50}},
      color={255,153,0},
      thickness=0.5));
  connect(gasCell.gasPortB, boundary_outlet1.port) annotation (Line(
      points={{5,50},{30,50}},
      color={255,153,0},
      thickness=0.5));
  connect(heatBoundary1.heatPort, gasCell.heatPortB) annotation (Line(
      points={{0,80},{0,56}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary2.heatPort, heatTransfer2.heatPortA) annotation (Line(
      points={{0,-10},{0,-18}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_GasCell_SorpLib;

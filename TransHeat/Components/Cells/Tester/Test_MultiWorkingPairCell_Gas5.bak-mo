within TransHeat.Components.Cells.Tester;
model Test_MultiWorkingPairCell_Gas5
  "Model to test multi working pair cells using gas media models"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
      Media.TILMediaDefinitions.Gases.TILMedia_CO2 gasType1, redeclare
      Media.TILMediaDefinitions.Gases.TILMedia_N2 gasType2)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WorkingPair.MultiWorkingPairCell_Gas workingPairCell(
    m_sorbent=5,
    gasType={sim.gasType1,sim.gasType2},
    xInitial={0.05,0.05},
    type_initial=false,
    pInitial(displayUnit="Pa") = {68238,137717},
    TInitial=323.15,
    redeclare model WorkingPair1 =
        Media.WorkingPair.SingleComponent.CO2_Zeolite13X_Dantas_Gas (
          type_isotherm=Internals.Types.Isotherm.Inverse),
    redeclare model WorkingPair2 =
        Media.WorkingPair.SingleComponent.N2_Zeolite13X_Dantas_Gas (
          type_isotherm=Internals.Types.Isotherm.Inverse))
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.Sine stepGasBoundary1(
    amplitude=-0.0003,
    offset=0,
    startTime=0,
    freqHz=1/200)
    "Boundary for component 1"
    annotation (Placement(transformation(extent={{-75,5},{-65,15}})));

  Modelica.Blocks.Sources.Step stepGasBoundary2(
    startTime=200,
    height=-0.00003,
    offset=0)
    "Boundary for component 2"
    annotation (Placement(transformation(extent={{-75,-15},{-65,-5}})));

  TIL.GasComponents.Boundaries.Boundary[2] boundaryA1(
    gasType={sim.gasType1,sim.gasType2},
    each TFixed=323.15,
    use_massFlowRateInput=true)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-10},{-36,10}})));
  TIL.GasComponents.Boundaries.Boundary[2] boundaryB1(
    gasType={sim.gasType1,sim.gasType2},
    streamVariablesInputType="T",
    TFixed=323.15)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-10},{44,10}})));

equation
  //
  // Connections
  //
  connect(boundaryA1.port, workingPairCell.gasPortA) annotation (Line(
      points={{-40,0},{-7,0}},
      color={255,153,0},
      thickness=0.5));
  connect(workingPairCell.gasPortB, boundaryB1.port) annotation (Line(
      points={{5,0},{40,0}},
      color={255,153,0},
      thickness=0.5));

  //
  // Annotations
  //
  connect(stepGasBoundary1.y, boundaryA1[1].m_flow_in) annotation (Line(points={
          {-64.5,10},{-52,10},{-52,2},{-44,2}}, color={0,0,127}));
  connect(stepGasBoundary2.y, boundaryA1[2].m_flow_in) annotation (Line(points={
          {-64.5,-10},{-52,-10},{-52,2},{-44,2}}, color={0,0,127}));
  annotation (experiment(StopTime=1000));
end Test_MultiWorkingPairCell_Gas5;

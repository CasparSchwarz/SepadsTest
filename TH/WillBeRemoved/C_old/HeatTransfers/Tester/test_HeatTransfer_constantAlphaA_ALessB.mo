within TransHeat.WillBeRemoved.C_old.HeatTransfers.Tester;
model test_HeatTransfer_constantAlphaA_ALessB
  "Test heat transfer model with constant alphaA"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  HeatTransfer heatTransfer(
    n_A=6,
    n_B=30,
    redeclare model HeatTransfer = HeatTransferPhenomena.ConstantAlphaA)
    "Model of heat transfer resistance"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}})));

  //
  // Definition of boundaries
  //
protected
  TIL.OtherComponents.Thermal.MultiPortHeatBoundary multiPortHeatBoundaryA(
    nPorts=6, TFixed=293.15)
    "Heat boundary at port A"
    annotation (Placement(transformation(extent={{-44,-6},{-36,6}})));
  TIL.OtherComponents.Thermal.MultiPortHeatBoundary multiPortHeatBoundaryB(
    nPorts=30, TFixed=363.15)
    "Heat boundary at port B"
    annotation (Placement(transformation(extent={{36,-6},{44,6}})));

equation
  //
  // Connections
  //
  connect(multiPortHeatBoundaryA.heatPorts, heatTransfer.heatPortA) annotation (
    Line(
    points={{-40,0},{-10,0}},
    color={204,0,0},
    thickness=0.5));
  connect(heatTransfer.heatPortB, multiPortHeatBoundaryB.heatPorts) annotation (
    Line(
    points={{10,0},{40,0}},
    color={204,0,0},
    thickness=0.5));

end test_HeatTransfer_constantAlphaA_ALessB;

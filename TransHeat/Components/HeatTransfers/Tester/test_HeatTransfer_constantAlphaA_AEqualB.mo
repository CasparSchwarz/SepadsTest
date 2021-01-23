within TransHeat.Components.HeatTransfers.Tester;
model test_HeatTransfer_constantAlphaA_AEqualB
  "Test heat transfer model with constant alphaA"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  HeatTransfer heatTransfer(
    n_A=100,
    n_B=100,
    redeclare model HeatTransfer = HeatTransferPhenomena.ConstantAlphaA)
    "Model of heat transfer resistance"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}})));

  //
  // Definition of boundaries
  //
protected
  Boundaries.Thermal.HeatSource[100] heatSink(
    each boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature)
    "Heat boundary at port A"
    annotation (Placement(transformation(extent={{-44,-6},{-36,6}})));
  Boundaries.Thermal.HeatSource[100] heatSource(
    each boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature,
    each T=363.15)
    "Heat boundary at port B"
    annotation (Placement(transformation(extent={{36,-6},{44,6}})));

equation
  //
  // Connections
  //
  connect(heatSink.port, heatTransfer.heatPort_a) annotation (Line(
      points={{-40,0},{-10,0}},
      color={238,46,47},
      thickness=1));
  connect(heatTransfer.heatPort_b, heatSource.port) annotation (Line(
      points={{10,0},{40,0}},
      color={238,46,47},
      thickness=1));

end test_HeatTransfer_constantAlphaA_AEqualB;

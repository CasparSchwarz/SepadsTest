within TransHeat.Components.HeatTransfers.Tester;
model test_HeatTransfer_constantAlpha
  "Test heat transfer model with constant alpha"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  HeatTransfer heatTransfer(
    n_A=1,
    n_B=1,
    use_alphaA_input=true,
    redeclare model HeatTransfer = HeatTransferPhenomena.ConstantAlpha)
    "Model of heat transfer resistance"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}})));

protected
  Modelica.Blocks.Sources.RealExpression alphaA(y=25) "Input for alphaA"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,30})));

  //
  // Definition of boundaries
  //
  Boundaries.Thermal.HeatSource[1] heatSource(
    each boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature,
    each T=363.15)
    "Heat boundary at port A"
    annotation (Placement(transformation(extent={{-44,-6},{-36,6}})));
  Boundaries.Thermal.HeatSource[1] heatSink(
    each boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature)
    "Heat boundary at port B"
    annotation (Placement(transformation(extent={{36,-6},{44,6}})));

equation
  //
  // Connections
  //
  connect(alphaA.y, heatTransfer.alphaA_input)
    annotation (Line(points={{0,19},{0,6}}, color={0,0,127}));
  connect(heatSource.port, heatTransfer.heatPort_a) annotation (Line(
      points={{-40,0},{-10,0}},
      color={238,46,47},
      thickness=1));
  connect(heatTransfer.heatPort_b, heatSink.port) annotation (Line(
      points={{10,0},{40,0}},
      color={238,46,47},
      thickness=1));
end test_HeatTransfer_constantAlpha;

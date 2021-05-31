within TransHeat.Components.HeatTransfers.Tester;
model TestHeatTransfer_constantAlpha
  "Test heat transfer model with constant alpha"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  HeatTransfer heatTransfer(
    n_A=1,
    n_B=1,
    use_alphaA_input=true,
    redeclare model HeatTransfer =
        TransportPhenomena.Internal.General.ConstantAlpha)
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

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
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
end TestHeatTransfer_constantAlpha;

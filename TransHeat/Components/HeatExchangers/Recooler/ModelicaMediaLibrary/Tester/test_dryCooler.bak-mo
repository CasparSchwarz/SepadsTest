within TransHeat.Components.HeatExchangers.Recooler.ModelicaMediaLibrary.Tester;
model test_dryCooler "Model to test dry cooler"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  DryCooler dryCooler "Model of a simple dry cooler"
    annotation (Placement(transformation(extent={{-10,-4},{10,4}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression relativeFanSpeed(y=1)
    "Input for relative fan speed (i.e., volume flow of air)" annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={0,-30})));

  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary_in(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-28.78/3600*1000/50,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary"
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));

  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary_out(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-28.78/3600*1000/50,
    T=298.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary"
    annotation (Placement(transformation(extent={{30,-10},{50,10}})));

equation
  //
  // Connections
  //
  connect(liquidBoundary_in.port, dryCooler.port_a) annotation (Line(
      points={{-40,0},{-10,0}},
      color={28,108,200},
      thickness=1));
  connect(dryCooler.port_b, liquidBoundary_out.port) annotation (Line(
      points={{9.8,0},{40,0}},
      color={28,108,200},
      thickness=1));
  connect(relativeFanSpeed.y, dryCooler.relativeFanSpeed)
    annotation (Line(points={{0,-19},{0,-6}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000, __Dymola_Algorithm="Dassl"),
      Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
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
end test_dryCooler;

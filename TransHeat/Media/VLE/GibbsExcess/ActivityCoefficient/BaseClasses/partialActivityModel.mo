within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses;
partial model partialActivityModel
  "Base model for all activity models"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab="General", group="Mixture"),
                Evaluate=true,
                HideResult=true);

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T
    "Temperature"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MoleFraction[no_components] x_m
    "Liquid molar fractions of all components"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real[no_components] gamma(min=fill(0,no_components),
    start=fill(1.5,no_components), nominal=fill(2.5,no_components))
    "Activity coefficients"
    annotation(Dialog(tab="General", group="Outputs",enable=false));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          lineThickness=1),
        Line(
          points={{-80,0},{80,0}},
          color={0,0,0},
          thickness=1,
          smooth=Smooth.Bezier),
        Line(
          points={{-40,20},{-60,-20}},
          color={0,0,0},
          thickness=1,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None}),
        Line(
          points={{40,-40},{20,20}},
          color={0,0,0},
          thickness=1,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None}),
        Text(
          extent={{-56,60},{56,40}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="Gamma @ T & x_m"),
        Ellipse(
          extent={{-60,-22},{-48,-34}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-52,-8},{-40,-20}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-46,-24},{-34,-36}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-74,-14},{-62,-26}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-56,-38},{-44,-50}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-42,-38},{-30,-50}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-46,-52},{-34,-64}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-32,-62},{-20,-74}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-14,-66},{-2,-78}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-26,-50},{-14,-62}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-12,-48},{0,-60}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-70,-30},{-58,-42}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-68,-2},{-56,-14}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-40,-2},{-28,-14}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-34,-14},{-22,-26}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-28,-28},{-16,-40}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-14,-34},{-2,-46}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{0,-58},{12,-70}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{12,-64},{24,-76}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{26,-58},{38,-70}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{14,-48},{26,-60}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{0,-40},{12,-52}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{14,-34},{26,-46}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{28,-42},{40,-54}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{42,-44},{54,-56}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{54,-34},{66,-46}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{42,-24},{54,-36}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{54,-20},{66,-32}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{66,-4},{78,-16}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{50,-2},{62,-14}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{38,-10},{50,-22}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{14,-2},{26,-14}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{30,0},{42,-12}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{22,-24},{34,-36}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{10,-14},{22,-26}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{2,-24},{14,-36}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-14,-20},{-2,-32}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-24,-6},{-12,-18}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-4,-12},{8,-24}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-12,-2},{0,-14}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-56,30},{-44,18}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,72},{-6,60}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,28},{2,16}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,40},{42,28}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,24},{54,12}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end partialActivityModel;

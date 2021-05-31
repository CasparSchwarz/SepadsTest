within TransHeat.Internals.ClassTypes;
partial record Record
  "Icon for records"

  //
  // Annotations
  //
annotation (Icon(graphics={
      Rectangle(
        extent={{-90,70},{90,-70}},
        lineColor={0,0,0},
        fillColor={255,255,255},
        fillPattern=FillPattern.Solid),
      Line(points={{-80,50},{80,50}}, color={0,0,0}),
      Line(points={{-60,30},{60,30}}, color={0,0,0}),
      Line(points={{-60,10},{60,10}}, color={0,0,0}),
      Line(points={{-60,-10},{60,-10}}, color={0,0,0}),
      Line(points={{-60,-30},{60,-30}}, color={0,0,0}),
      Line(points={{-60,-50},{60,-50}}, color={0,0,0}),
      Line(points={{0,50},{0,-50}}, color={0,0,0})}), Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation after restructuring of the library.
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
end Record;

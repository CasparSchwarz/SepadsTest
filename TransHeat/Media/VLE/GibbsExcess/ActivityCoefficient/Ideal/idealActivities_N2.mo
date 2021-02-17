within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Ideal;
model idealActivities_N2
  "Ideal VLE, i.e., all activity coefficients are equal to 1"
  extends BaseClasses.partialActivityModel(
    final no_components = 2);

equation
  gamma[:] = fill(1, no_components);

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Text(
          extent={{-60,100},{60,80}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="Ideal VLE")}), Documentation(revisions="<html>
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
end idealActivities_N2;

within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.NRTL.ParametrizedModels;
model AspenApproach_WaterEthanol
  "Calculates activity coefficients of the binary mixture 'Water/Ethanol' 
   according to Aspen approach"
  extends AspenApproach_N2(
    final a_12=3.4578,
    final b_12=-586.0809,
    final c_12=0.3,
    final d_12=0,
    final e_12=0,
    final f_12=0,
    final a_21=-0.8009,
    final b_21=246.18,
    final c_21=0.3,
    final d_21=0,
    final e_21=0,
    final f_21=0);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Text(
          extent={{-60,-80},{60,-100}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="H2O / EtOH")}),                            Diagram(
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
end AspenApproach_WaterEthanol;

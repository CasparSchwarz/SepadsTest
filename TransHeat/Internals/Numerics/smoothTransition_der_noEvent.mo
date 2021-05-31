within TransHeat.Internals.Numerics;
function smoothTransition_der_noEvent
  "Smoothly changes the output from 0 to 1 arround the transition point such
  that the transition is continuous and differentiable: First derivative"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x
    "Actual value";
  input Real transitionPoint=1
    "Transition point";
  input Real transitionLength=1
    "Transition length";

  input Real x_der
    "Derivative of actual value";

  //
  // Definition of outputs
  //
  output Real weigthingFactor
    "Weighting factor";

algorithm
  if noEvent(x < transitionPoint-0.5*transitionLength) then
    weigthingFactor := 0;

  elseif noEvent(x < transitionPoint+0.5*transitionLength) then
    weigthingFactor := (-0.5)*((x_der*Modelica.Constants.pi/transitionLength) *
      cos((x - transitionPoint)*Modelica.Constants.pi/transitionLength));

  else
    weigthingFactor := 0;

  end if;

  //
  // Annotations
  //
  annotation (derivative(order=2, noDerivative=transitionPoint,
              noDerivative=transitionLength) = smoothTransition_der2_noEvent,
      Documentation(revisions="<html>
<ul>
  <li>
  January 18, 2021, by Mirko Engelpracht:<br/>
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
end smoothTransition_der_noEvent;

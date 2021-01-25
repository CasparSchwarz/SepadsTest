within TransHeat.Internals.Numerics;
function smoothTransition_noEvent
  "Smoothly changes the output from 0 to 1 arround the transition point such
  that the transition is continuous and differentiable"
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

  //
  // Definition of outputs
  //
  output Real weigthingFactor
    "Weighting factor";

algorithm
  if noEvent(x < transitionPoint - 0.5*transitionLength) then
    weigthingFactor := 1;

  elseif noEvent(x < transitionPoint + 0.5*transitionLength) then
    weigthingFactor := -1.0/2.0 *
      sin((x - transitionPoint)*Modelica.Constants.pi/transitionLength) + 1.0/2.0;

  else
    weigthingFactor := 0;

  end if;

  annotation (derivative(order=1, noDerivative=transitionPoint,
              noDerivative=transitionLength) = smoothTransition_der_noEvent);
end smoothTransition_noEvent;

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

  annotation (derivative(order=2, noDerivative=transitionPoint,
              noDerivative=transitionLength) = smoothTransition_der2_noEvent);
end smoothTransition_der_noEvent;

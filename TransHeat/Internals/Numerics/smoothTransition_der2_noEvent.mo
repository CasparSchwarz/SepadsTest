within TransHeat.Internals.Numerics;
function smoothTransition_der2_noEvent
  "Smoothly changes the output from 0 to 1 arround the transition point such
  that the transition is continuous and differentiable: Second derivative"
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
    "First derivative of actual value";
  input Real x_der2
    "Second derivative of actual value";

  //
  // Definition of outputs
  //
  output Real weigthingFactor
    "Weighting factor";

protected
  Real phi
    "Phase";
  Real dphidt
    "First derivative of phase";

algorithm
  if noEvent(x < transitionPoint-0.5*transitionLength) then
    weigthingFactor := 0;

  elseif noEvent(x < transitionPoint+0.5*transitionLength) then
    phi := (x - transitionPoint)*Modelica.Constants.pi/transitionLength;
    dphidt := Modelica.Constants.pi/transitionLength*x_der;

    weigthingFactor := (-0.5)*((x_der2*Modelica.Constants.pi/transitionLength) *
      cos(phi)-dphidt*(dphidt*sin(phi)));

  else
    weigthingFactor := 0;

  end if;

end smoothTransition_der2_noEvent;

within TransHeat.Internals.Numerics;
function squareFunction_inverse_noEvent
  "Approximation of inverse of square function, such that the slope becomes zero 
  at the origin, that the function  is continuous and differentiable, and that 
  sign of input does not change"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x
    "Value";
  input Real delta_y = 1e-4
    "Regulation value for approximation";

  //
  // Definition of outputs
  //
  output Real y
    "Approximated value";

  //
  // Definition of variables
  //
protected
  Real delta_x = delta_y*delta_y
    "Regulation value for approximation";

algorithm
  if noEvent(x > delta_x) then
    y := sqrt(x);

  elseif noEvent(x < -delta_x) then
    y := -sqrt(-x);

  else
    y := ((-1/(4*delta_x^(5/2)))*x*x + (5/(4*sqrt(delta_x))))*x;

  end if;

  annotation(smoothOrder=1);
end squareFunction_inverse_noEvent;

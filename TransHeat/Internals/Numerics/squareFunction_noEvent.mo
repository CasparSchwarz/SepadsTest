within TransHeat.Internals.Numerics;
function squareFunction_noEvent
  "Approximation of square function, such that the slope becomes zero at the 
  origin, that the function  is continuous and differentiable, and that sign
  of input does not change"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x
    "Value";
  input Real delta_x = 1e-4
    "Regulation value for approximation";

  //
  // Definition of outputs
  //
  output Real y
    "Approximated value";

algorithm
  if noEvent(x > delta_x) then
    y := x*x;

  elseif noEvent(x < -delta_x) then
    y := -x*x;

  else
    y := (0.5/delta_x*x*x + 0.5*delta_x)*x;

  end if;

  annotation(smoothOrder=1, inverse(x = squareFunction_inverse_noEvent(y,delta_x)));
end squareFunction_noEvent;

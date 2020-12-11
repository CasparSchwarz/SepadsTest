within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm_inverse
  "Inverse of Langmuir isotherm"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[2] c
    "Coefficients of Langmuir isotherm (qm, b)"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  //
  // Calculation of equilibrium pressure
  //
  p_adsorpt := x_adsorpt / (c[1]*c[2]-c[2]*x_adsorpt)
    "Pressure in Pa";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              inverse(x_adsorpt=LangmuirIsotherm(p_adsorpt,c)),
              Inline=false, LateInline=true);
end LangmuirIsotherm_inverse;

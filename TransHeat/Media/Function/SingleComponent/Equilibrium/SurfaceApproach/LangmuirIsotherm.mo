within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm
  "Langmuir isotherm"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[2] c
    "Coefficients of Langmuir isotherm (qm, b)"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  //
  // Calculation of equilibrium loading
  //
  x_adsorpt := ((c[1]*c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt))
    "Loading in kg/kg";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             inverse(p_adsorpt=LangmuirIsotherm_inverse(x_adsorpt,c)),
             Inline=false, LateInline=true);
end LangmuirIsotherm;

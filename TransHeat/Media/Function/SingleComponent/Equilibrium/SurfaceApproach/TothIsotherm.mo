within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm
  "Toth isotherm"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[3] c
    "Coefficients of Toth isotherm (a, b, t)"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_adsorpt_eff=
    max(p_adsorpt,Modelica.Constants.small)
    "Effective pressure to avoid errors";

algorithm
  //
  // Calculation of equilibrium loading
  //
  x_adsorpt := (c[1]*p_adsorpt_eff) /
    ((1 + (c[2]*p_adsorpt_eff)^c[3])^(1/c[3]))
    "Loading in kg/kg";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              inverse(p_adsorpt=TothIsotherm_inverse(x_adsorpt,c)),
              Inline=false, LateInline=true);
end TothIsotherm;

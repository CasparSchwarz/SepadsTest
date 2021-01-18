within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm_inverse
  "Inverse of Toth isotherm"
  extends BaseClasses.partialSurfaceFunction_inverse;

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
    "Effective loading to avoid errors";

algorithm
  //
  // Calculation of equilibrium pressure
  //
  p_adsorpt := x_adsorpt_eff /
    ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(1/c[3]))
    "Pressure in Pa";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              inverse(x_adsorpt=TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(p_adsorpt,c)),
              Inline=false, LateInline=true);
end TothIsotherm_inverse;

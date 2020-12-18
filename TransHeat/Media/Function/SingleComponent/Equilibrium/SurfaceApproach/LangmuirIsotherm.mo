within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm
  "Langmuir isotherm"
  extends BaseClasses.partialSurfaceFunction;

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
             inverse(p_adsorpt=TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt,c)),
             Inline=false, LateInline=true);
end LangmuirIsotherm;

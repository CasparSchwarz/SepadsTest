within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm_inverse__dpdT
  "Derivative of inverse of Langmuir isotherm with respect to temperature at 
   constant loading"
  extends BaseClasses.PartialSurfaceFunction_inverse_dT;

  //
  // Definition of variables
  //
protected
  Real dp_adsorpt_dc1 = -x_adsorpt/(c[2] * (c[1]-x_adsorpt)^2)
    "Derivative of pressure wrt. to first coefficient of Langmuir isotherm";
  Real dp_adsorpt_dc2 = x_adsorpt / ((x_adsorpt - c[1]) * c[2]^2)
    "Derivative of pressure wrt. to second coefficient of Langmuir isotherm";

algorithm
  //
  // Calculation of derivative of equilibrium pressure wrt. temperature
  //
  dp_adsorpt_dT := (dp_adsorpt_dc1 * dc_dT[1]) + (dp_adsorpt_dc2 * dc_dT[2])
    "Derivative of equilibrium pressure of adsorpt wrt. temperature";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true,
    Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end LangmuirIsotherm_inverse__dpdT;

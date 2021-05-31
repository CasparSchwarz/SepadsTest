within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm__dxdT
  "Derivative of Multi-Sips isotherm with respect to temperature at constant
   total pressure and vapor mole fractions"
  extends BaseClasses.PartialSurfaceFunction_dT;

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.MoleFraction[no_components] y_i_=
    cat(1, y_i, {1-sum(y_i)})
    "Mole fractions of all components in vapor or gas phase";
  Modelica.SIunits.Pressure[no_components] p_i=
    p_total .* y_i_
    "Partial pressures of all components";

  Real[no_components] numerator_i
    "Numerators";
  Real denominator
    "Denominator required to calculate equilibrium loadings of all components";

  Real[no_components] dnumerator_i_dT
    "Derivatives of numerators wrt. temperature";
  Real ddenominator_dT
    "Derivative of denominator wrt. temperature";

algorithm
  //
  // Calculate numerators and denominator
  //
  denominator := 1
    "Start value of denominator";

  for ind_comp in 1:no_components loop
     p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
       "Limiter to avoid division by zero";

    numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
      p_i[ind_comp] ^(1/c[3,ind_comp])
      "Numerators";

    denominator := denominator +
      c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
      "Denominator depends on all components";
  end for;

  //
  // Calculate partial derivatives
  //
  ddenominator_dT := 0
    "Start value if derivative of denominator wrt. total pressure";

  for ind_comp in 1:no_components loop
    dnumerator_i_dT[ind_comp] :=
      (numerator_i[ind_comp] / c[1,ind_comp]) * dc_dT[1,ind_comp] +
      (numerator_i[ind_comp] / c[2,ind_comp]) * dc_dT[2,ind_comp] +
      (-numerator_i[ind_comp] * log(p_i[ind_comp]) / c[3,ind_comp]^2) *
       dc_dT[3,ind_comp]
      "Derivatives of numerators wrt. temperature";

    ddenominator_dT := ddenominator_dT +
      (p_i[ind_comp] ^(1/c[3,ind_comp])) * dc_dT[2,ind_comp] +
      (-c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp]) * log(p_i[ind_comp]) /
       c[3,ind_comp]^2) * dc_dT[3,ind_comp]
      "Derivative of denominator wrt. total pressure";
  end for;

  //
  // Calculate derivatives of loadings wrt. total pressure
  //
  dx_adsorpt_dT := (dnumerator_i_dT.* denominator .-
    numerator_i.* ddenominator_dT) ./ denominator^2
    "Calculate derivatives of loadings wrt. total pressure";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true,
    Documentation(revisions="<html>
<ul>
  <li>
  December 11, 2020, by Mirko Engelpracht:<br/>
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
end SipsIsotherm__dxdT;

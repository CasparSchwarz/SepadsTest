within TransHeat.Media.Function.MultiComponent.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
  approach for an abitrary  mixture"
  extends BaseClasses.partial_dhAds_ClausiusClapeyron;

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_total_
    "Total equilibrium pressure";
  Modelica.SIunits.MoleFraction[no_components-1] y_i_
    "Mole fractions of independent components in vapor or gas phase";

  Real[no_components,no_components+1,no_components+1] numerator_i
    "Numerators";
  Real[no_components,no_components+1,no_components+1] denominator_i
    "Denominators of all components";

algorithm
  //
  // Limiters to avoid numerical errors
  //
  p_total_ := max(p_total, 1e-6)
    "Avoid division by zero";

  for ind in 1:no_components-1 loop
    y_i_[ind] := min(max(y_i[ind], 1e-6), 1-1e-6)
      "Avoid division by zero";
  end for;

  //
  // Set up numerators and denominators
  //
  for ind_comp in 1:no_components loop
    // Derivatives of partial pressures wrt. total pressure, temperature, and
    // independent molar fractions
    //
    if ind_comp < no_components then
      numerator_i[ind_comp,1,1:no_components+1] :=cat(
        1,
        {1/p_total_},
        {0},
        fill(1, no_components - 1) ./ y_i_)
        "First row of numerator: All components except last component";
    else
      numerator_i[ind_comp,1,1:no_components+1] :=cat(
        1,
        {1/p_total_},
        {0},
        fill(-1, no_components - 1) ./ fill(1-sum(y_i_), no_components - 1))
        "First row of numerator: Last component";
    end if;

    // Derivatives of temperature wrt. total pressure, temperature, and
    // independent molar fractions
    //
    denominator_i[ind_comp,1,1:no_components+1] :=cat(
      1,
      {0},
      {1},
      fill(0,no_components-1))
      "First row of denominator";

    // Derivatives of loadings wrt. total pressure
    //
    numerator_i[ind_comp,2:no_components+1,1] :=
      dx_adsorpt_dp_total;
    denominator_i[ind_comp,2:no_components+1,1] :=
      dx_adsorpt_dp_total;

    // Derivatives of loadings wrt. temperature
    //
    numerator_i[ind_comp,2:no_components+1,2] :=
      dx_adsorpt_dT;
    denominator_i[ind_comp,2:no_components+1,2] :=
      dx_adsorpt_dT;

    // Derivatives of loadings wrt. independent molar fractios
    //
    numerator_i[ind_comp,2:no_components+1,3:no_components+1] :=
      dx_adsorpt_dy_i;
    denominator_i[ind_comp,2:no_components+1,3:no_components+1] :=
      dx_adsorpt_dy_i;
  end for;

  //
  // Calculate adsorption enthalpies
  //
  if p_total < 1e-6 then
    // Nearly vacuum
    //
    dh_ads := fill(Modelica.Constants.small, no_components)
      "Adsorption enthalpies of both components";
  else
    // No vacuum
    //
    for ind_comp in 1:no_components-1 loop
      dh_ads[ind_comp] := if y_i[ind_comp] >= 1e-6 then
        (R_adsorpt[ind_comp] * T_adsorpt^2) *
        Modelica.Math.Matrices.det(numerator_i[ind_comp,:,:]) /
       Modelica.Math.Matrices.det(denominator_i[ind_comp,:,:]) else
        Modelica.Constants.small;
    end for;

    dh_ads[no_components] := if 1-sum(y_i) >= 1e-6 then
      (R_adsorpt[no_components] * T_adsorpt^2) *
      Modelica.Math.Matrices.det(numerator_i[no_components,:,:]) /
      Modelica.Math.Matrices.det(denominator_i[no_components,:,:]) else
      Modelica.Constants.small;

  end if;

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
end dhAds_ClausiusClapeyron;

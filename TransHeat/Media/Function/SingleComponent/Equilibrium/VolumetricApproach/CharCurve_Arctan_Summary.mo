within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
model CharCurve_Arctan_Summary
  "Summary of functions using arctan-approach"
  extends BaseClasses.PartialCharCurve_Summary;

equation
  //
  // Check form of characteristic curve
  //
  if type_charCurve == Internals.Types.Isotherm.Classical then
    //
    // Classical form of characteristic curve
    //
    A_output =-1
      "Adsorption potential";
    W_output = CharCurve_Arctan(A_int,c)
      "Specific volume of adsorbat";
    dh_bond =if calculate_dh_bond then -A_int + T_adsorpt*beta_adsorpt*
      W_output/CharCurve_Arctan__dWdA(A_int, c) else 0
      "Bonding enthalpy";

  else
    //
    // Inverse form of characteristic curve
    //
    A_output = CharCurve_Arctan_inverse(W_int,c)
      "Adsorption potential";
    W_output = -1
      "Specific volume of adsorbat";
    dh_bond =if calculate_dh_bond then -A_output + T_adsorpt*
      beta_adsorpt*W_int*CharCurve_Arctan__dAdW(W_int, c) else 0
      "Bonding enthalpy";

  end if;

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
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
end CharCurve_Arctan_Summary;

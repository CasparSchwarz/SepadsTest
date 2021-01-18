within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
model CharCurve_Arctan_Summary
  "Summary of functions using arctan-approach"
  extends BaseClasses.partialCharCurve_Summary;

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

end CharCurve_Arctan_Summary;

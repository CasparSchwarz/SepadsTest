within TransHeat.Media.Function.MultiComponent.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron_binaryMixture
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
  approach for a binary mixture"
  extends BaseClasses.partial_dhAds_ClausiusClapeyron(
    final no_components=2);

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_total_
    "Total equilibrium pressure";
  Modelica.SIunits.MoleFraction[no_components-1] y_i_
    "Mole fractions of independent components in vapor or gas phase";
  Real[no_components] flag_available
    "= 1, if component is available; otherwise, Modelica.Constants.small";

  Real numerator_summand1
    "First summand of numerator";
  Real numerator_summand2
    "Second summand of numerator";
  Real[no_components] numerator_i
    "Numerators";

  Real denominator
    "Denominator required to calculate adsorption enthalpies of both components";

algorithm
  //
  // Limiters to avoid numerical errors
  //
  p_total_ := max(p_total, 1e-6)
    "Avoid division by zero";
  y_i_[1] := min(max(y_i[1], 1e-6), 1-1e-6)
    "Avoid division by zero";

  if y_i[1] < 1e-6 then
    // Only component 1 available
    //
    flag_available[1] :=Modelica.Constants.small;
    flag_available[2] :=1;
  elseif y_i[1] > 1-1e-6 then
    // Only component 2 available
    //
    flag_available[1] :=1;
    flag_available[2] :=Modelica.Constants.small;
  else
    // Both components available
    //
    flag_available[1] :=1;
    flag_available[2] :=1;
  end if;

  //
  // Calculate numerators
  //
  numerator_summand1 := dx_adsorpt_dT[1]*dx_adsorpt_dy_i[2,1] -
    dx_adsorpt_dy_i[1,1]*dx_adsorpt_dT[2]
    "First summand of numerator";
  numerator_summand2 := dx_adsorpt_dp_total[1]*dx_adsorpt_dT[2] -
    dx_adsorpt_dT[1]*dx_adsorpt_dp_total[2]
    "Second summand of numerator";

  numerator_i[1] := 1/p_total_ * numerator_summand1 +
    1/y_i_[1] * numerator_summand2
    "Numerators: Component 1";
  numerator_i[2] := 1/p_total_ * numerator_summand1 -
    1/(1-y_i_[1]) * numerator_summand2
    "Numerators: Component 2";

  //
  // Calculate denominator
  //
  denominator := dx_adsorpt_dy_i[1,1]*dx_adsorpt_dp_total[2] -
    dx_adsorpt_dp_total[1]*dx_adsorpt_dy_i[2,1]
    "Denominator required to calculate adsorption enthalpies of both components";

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
    dh_ads := flag_available .* (R_adsorpt .* T_adsorpt^2) .* numerator_i ./
      denominator
      "Adsorption enthalpies of both components";
  end if;

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end dhAds_ClausiusClapeyron_binaryMixture;

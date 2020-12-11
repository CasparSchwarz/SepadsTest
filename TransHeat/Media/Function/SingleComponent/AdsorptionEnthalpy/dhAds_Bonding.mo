within TransHeat.Media.Function.SingleComponent.AdsorptionEnthalpy;
function dhAds_Bonding
  "Function that calculates adsorption enthalpy using bonding approach
   (e.g., Dubinin)"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificEnthalpy h_sorptive
    "Specific enthalpy of sorptive";
  input Modelica.SIunits.SpecificEnthalpy h_adsorpt
    "Specific enthalpy of adsorpt";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy";

algorithm
  dh_ads := h_sorptive - h_adsorpt
   "Calculation of adsorption enthalpy";

end dhAds_Bonding;

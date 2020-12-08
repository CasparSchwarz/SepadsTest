within TransHeat.Media.Functions.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron_num
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach and method of finite differences"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
    "Specific gas constant of adsorpt";

  input Modelica.SIunits.Pressure p_mdT
    "Pressure of adsorpt for x_adsorpt and T_mdT";
  input Modelica.SIunits.Pressure p_pdT
    "Pressure of adsorpt for x_adsorpt and T_pdT";
  input Modelica.SIunits.Temperature T_mdT
    "Temperature of adsorpt: (1-dT)*T_adsorpt";
  input Modelica.SIunits.Temperature T_pdT
    "Temperature of adsorpt: (1+dT)*T_adsorpt";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy";

algorithm
  dh_ads := -R_adsorpt*log(p_mdT/p_pdT)/(1/(T_mdT)-1/(T_pdT))
   "Calculation of adsorption enthalpy";

end dhAds_ClausiusClapeyron_num;

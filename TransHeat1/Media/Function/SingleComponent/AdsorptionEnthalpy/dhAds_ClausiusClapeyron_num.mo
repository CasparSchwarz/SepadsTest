within TransHeat.Media.Function.SingleComponent.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron_num
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach and method of finite differences"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
    "Specific gas constant of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_mdT
    "Pressure of adsorpt for x_adsorpt and T_mdT"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Pressure p_pdT
    "Pressure of adsorpt for x_adsorpt and T_pdT"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_mdT
    "Temperature of adsorpt: (1-dT)*T_adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_pdT
    "Temperature of adsorpt: (1+dT)*T_adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  dh_ads := -R_adsorpt*log(p_mdT/p_pdT)/(1/(T_mdT)-1/(T_pdT))
   "Calculation of adsorption enthalpy";

end dhAds_ClausiusClapeyron_num;

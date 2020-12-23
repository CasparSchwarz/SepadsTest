within TransHeat.Media.Function.SingleComponent.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
    "Specific gas constant of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_adsorpt
    "Pressure of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_adsorpt
    "Temperature of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));

  input Real dx_dT(unit="kg/(kg.K)")
    "Partial derivative of x_adsorpt w.r.t. temperature"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real dx_dp(unit="kg/(kg.Pa)")
    "Partial derivative of x_adsorpt w.r.t. pressure"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  dh_ads := -R_adsorpt*T_adsorpt*T_adsorpt/
    max(p_adsorpt, Modelica.Constants.small) * dx_dT /
    max(dx_dp, Modelica.Constants.small)
   "Calculation of adsorption enthalpy";

end dhAds_ClausiusClapeyron;

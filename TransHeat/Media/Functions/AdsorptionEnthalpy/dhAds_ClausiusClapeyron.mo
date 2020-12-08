within TransHeat.Media.Functions.AdsorptionEnthalpy;
function dhAds_ClausiusClapeyron
  "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
    "Specific gas constant of adsorpt";

  input Modelica.SIunits.Pressure p_adsorpt
    "Pressure of adsorpt";
  input Modelica.SIunits.Temperature T_adsorpt
    "Temperature of adsorpt";

  input Real dx_dT(unit="kg/(kg.K)")
    "Partial derivative of x_adsorpt w.r.t. temperature";
  input Real dx_dp(unit="kg/(kg.Pa)")
    "Partial derivative of x_adsorpt w.r.t. pressure";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy";

algorithm
  dh_ads := -R_adsorpt*T_adsorpt*T_adsorpt/p_adsorpt * dx_dT / dx_dp
   "Calculation of adsorption enthalpy";

end dhAds_ClausiusClapeyron;

within TransHeat.Media.Function.SingleComponent.AdsorptionEnthalpy.Tester;
model test_dhAds_ClausiusClapeyron_num
  "Model to test Clausius-Clapeyron approach for calculating adsorption enthalpy"
  extends Modelica.Icons.Example;

  //
  // Definition of temperature
  //
  parameter Modelica.SIunits.Pressure M = 0.018015
    "Molar mass of sorptive";

  parameter Modelica.SIunits.Pressure p = 250
    "Adsorption pressure";
  parameter  Modelica.SIunits.Temperature T = 303.15
    "Adsorption temperature";

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnthalpy dhAds
    "Specific enthalpy of adsorption";

equation
  //
  // Calculation of specific enthalpy of adsorption
  //
  dhAds =dhAds_ClausiusClapeyron_num(
        Modelica.Constants.R/M,
        0.99*p,
        1.01*p,
        0.99*T,
        1.01*T)
    "Calculating adsorption enthalpy";

end test_dhAds_ClausiusClapeyron_num;

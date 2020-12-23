within TransHeat.Media.Function.SingleComponent.AdsorptionEnthalpy.Tester;
model test_dhAds_Bonding
  "Model to test bonding enthalpy approach for calculating adsorption enthalpy"
  extends Modelica.Icons.Example;

  //
  // Definition of temperature
  //
  parameter Modelica.SIunits.SpecificEnthalpy h_sorptive = 2e6
    "Specific enthalpy of sorptive";
  parameter Modelica.SIunits.SpecificEnthalpy h_adsorpt = 1e6
    "Specific enthalpy of adsorpt";

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnthalpy dhAds
    "Specific enthalpy of adsorption";

equation
  //
  // Calculation of specific enthalpy of adsorption
  //
  dhAds = AdsorptionEnthalpy.dhAds_Bonding(h_sorptive, h_adsorpt)
    "Calculating adsorption enthalpy";

end test_dhAds_Bonding;

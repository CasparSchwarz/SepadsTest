within TransHeat.Media.Function.MultiComponent.BaseClasses;
partial function partial_dhAds_ClausiusClapeyron
  "Partial function to calculate adsorption enthalpy using Clausius-Clapeyron
   approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Integer no_components
    "Number of components"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt
    "Specific gas constants of all components"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T_adsorpt
    "Temperature of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));

  input Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
    "Derivatives of loadings wrt. total pressure in kg/kg/Pa"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[no_components,no_components-1] dx_adsorpt_dy_i(
    unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions in kg.mol/kg/mol"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
    "Adsorption enthalpies of all components"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

end partial_dhAds_ClausiusClapeyron;

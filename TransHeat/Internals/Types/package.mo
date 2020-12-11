within TransHeat.Internals;
package Types "Package containing type definitions"
  extends ClassTypes.InternalPackage;

  type SpecificEnthalpySorptive = enumeration(
    Media_pT
      "Media_pT - Use media model with states p_adsorpt and T_adsorpt",
    Media_VLE
      "Media_VLE - Use VLE media model with state T_adsorpt")
    "Type defining calculation approach for specific enthalpy of sorptive";

  type SpecificEnthalpyAdsorpt = enumeration(
    AdsEnthalpy
      "Adsorption enthalpy - Use definition of adsorption enthalpy: dh_ads = h_sorptive - h_adsorpt",
    BondEnthalpy
      "Bonding enthalpy - Use definition of bonding enthalpy: dh_bond = h_adsorpt - h_sat_liquid")
    "Type defining calculation approach for specific enthalpy of adsorpt";

  type SpecificHeatCapacityAdsorpt = enumeration(
    Constant
      "Constant - Use constant value",
    GasVapor
      "Gas or Vapor - Use specific heat capacity of gas or vapor phase",
    SatLiq
      "Saturated liquid - Use specific heat capacity of saturated liquid")
    "Type defining calculation approach for specific heat capacity of adsorpt";

  type SpecificVolumeAdsorpt = enumeration(
    SatLiq
      "Saturated liquid - Use specific volume of saturated liquid")
    "Type defining calculation approach for specific volume of adsorpt";
end Types;

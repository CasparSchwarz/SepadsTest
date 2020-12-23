within TransHeat.Internals.Types;
type SpecificEnthalpyAdsorpt = enumeration(
    AdsEnthalpy
    "Adsorption enthalpy - Use definition of adsorption enthalpy: dh_ads = h_sorptive - h_adsorpt",
    BondEnthalpy
    "Bonding enthalpy - Use definition of bonding enthalpy: dh_bond = h_adsorpt - h_sat_liquid")
  "Type defining calculation approach for specific enthalpy of adsorpt";

within TransHeat.Internals.Types;
type AdsorptionEnthalpy = enumeration(
    Bonding
    "Bonding - Using bonding enthalpy derived from characteristic curve",
    ClausiusClapeyron
    "ClausiusClapeyron - Using numerical-integration approach")
  "Type defining calculation approach for adsorption enthalpy";

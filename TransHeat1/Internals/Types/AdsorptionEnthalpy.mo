within TransHeat.Internals.Types;
type AdsorptionEnthalpy = enumeration(
    Bonding
    "Bonding - Use bonding enthalpy derived from characteristic curve",
    ClausiusClapeyron
    "ClausiusClapeyron - Use Clausius Clapeyron approach")
  "Type defining calculation approach for adsorption enthalpy";

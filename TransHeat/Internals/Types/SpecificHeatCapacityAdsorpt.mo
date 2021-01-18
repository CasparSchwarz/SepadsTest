within TransHeat.Internals.Types;
type SpecificHeatCapacityAdsorpt = enumeration(
    Constant
    "Constant - Use constant value",
    GasVapor
    "Gas or Vapor - Use specific heat capacity of gas or vapor phase",
    SatLiq
    "Saturated liquid - Use specific heat capacity of saturated liquid")
  "Type defining calculation approach for specific heat capacity of adsorpt";

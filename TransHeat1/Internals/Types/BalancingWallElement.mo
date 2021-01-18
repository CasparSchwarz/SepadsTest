within TransHeat.Internals.Types;
type BalancingWallElement = enumeration(
    NoResistances
    "Neither heat resistance for direction NS nor for WE",
    NS
    "Only heat resistance for direction NS",
    WE
    "Only heat resistance for direction WE",
    NSandWE
    "Heat resistances for directions NS and WE")
  "Type defining balancing approach for wall cells";

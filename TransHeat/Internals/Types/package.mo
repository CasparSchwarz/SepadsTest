within TransHeat.Internals;
package Types "Package containing type definitions"
  extends ClassTypes.InternalPackage;

  type BoundaryThermal = enumeration(
    Temperature
      "Temperature - Fixed temperature at boundary",
    HeatFlow
      "Heat flow - Fixed heat flow at boundary")
      "Type defining potential and flow variables of thermal boundary";

  type BoundaryPotentialFlow = enumeration(
    Pressure
      "Pressure - Fixed pressure at boundary",
    MassFlow
      "Mass flow - Fixed mass flow at boundary",
    VolumeFlow
      "Volume flow - Fixed volume flow at boundary")
      "Type defining potential and flow variables of media boundary";

  type BoundaryStream = enumeration(
    SpecificEnthalpy
      "Specific Enthalpy - Fixed specfici enthalpy at boundary",
    Temperature
      "Temperature - Fixed temperature at boundary")
      "Type defining stream variables of media boundary";
end Types;

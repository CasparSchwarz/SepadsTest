within TransHeat.Internals;
package Types "Package containing type definitions"
  extends ClassTypes.InternalPackage;

  type BoundaryPotentialFlow = enumeration(
    Pressure
      "Pressure - Fixed pressure at boundary",
    MassFlow
      "Mass flow - Fixed mass flow at boundary",
    VolumeFlow
      "Volume flow - Fixed volume flow at boundary")
      "Type defining potential and flow variables of boundary";

  type BoundaryStream = enumeration(
    SpecificEnthalpy
      "Specific Enthalpy - Fixed specfici enthalpy at boundary",
    Temperature
      "Temperature - Fixed temperature at boundary")
      "Type defining stream variables of boundary";
end Types;

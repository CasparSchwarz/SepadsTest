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

  type BalanceEquations = enumeration(
    Transient_FreeInitial
      "Transient balance equation - free initial state values",
    Transient_FixedInitial
      "Transient balance equation - fixed initial state values",
    Transient_SteadyStateInitial
      "Transient balance equation - steady-state initial state values",
    SteadyState_FreeInitial
      "Steady-state balance equation - free initial state values")
    "Type defining balance equations used in control volumes";

  type PositionProperties = enumeration(
    Average
      "Calculate average properties",
    ActualInlet
      "Use properties of actual inlet port",
    PortA
      "Use properties at port A",
    PortB
      "Use properties at port B")
    "Type defining how properties are calculated for models of transport phenomena";
end Types;

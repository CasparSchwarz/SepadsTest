within TransHeat.Components.Cells.TransportPhenomena.PropertyRecord;
record FluidCellProperties
  "Record containing all relevant properties of a fluid cell for model of transport phenomena"
  extends Internals.ClassTypes.Record;

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T(min=-1)
    "Temperature of fluid in cell";
  Modelica.SIunits.Density rho(min=-1)
    "Density of fluid in cell";

  Modelica.SIunits.ThermalConductivity lambda(min=-1)
    "Thermal of fluid in cell";
  Modelica.SIunits.DynamicViscosity eta(min=-1)
    "Dynamic viscosity of fluid in cell";
  Modelica.SIunits.PrandtlNumber Pr(min=-1)
    "Prandtl number of fluid in cell";

  Modelica.SIunits.MassFlowRate m_flow_portA
    "Mass flow rate at port A";
  Modelica.SIunits.MassFlowRate m_flow_portB
    "Mass flow rate at port B";
end FluidCellProperties;

within TransHeat.Components.Cells.TransportPhenomena.PropertyRecord;
record WallCellProperties
  "Record containing all relevant properties of a wall cell for model of transport phenomena"
  extends Internals.ClassTypes.Record;

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T
    "Temperature of wall cell";
  Modelica.SIunits.Density rho
    "Density of wall cell";

  Modelica.SIunits.SpecificHeatCapacity c
    "Heat capacity of wall cell";

  Modelica.SIunits.ThermalConductivity lambda
    "Thermal conductivity of wall cell";
end WallCellProperties;

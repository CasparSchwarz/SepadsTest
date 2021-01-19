within TransHeat.Components.Cells.Geometry;
record FluidCell "Record containing all relevant information of a fluid cell"
  extends Internals.ClassTypes.Record;

  parameter Modelica.SIunits.Diameter hydraulicDiameter = 0.01
    "Hydraulic diameter of cell";
  parameter Modelica.SIunits.Length length = 1
    "Length of cell";

  parameter Modelica.SIunits.Area hydraulicCrossSectionalArea=
    (Modelica.Constants.pi/4 * hydraulicDiameter^2)
    "Cross sectional area of cell";
  parameter Modelica.SIunits.Area heatTransferArea=
    Modelica.Constants.pi * hydraulicDiameter * length
    "Heat transfer area of cell";

  parameter Modelica.SIunits.Volume volume=
    hydraulicCrossSectionalArea * length
    "Volume of cell (e.g., used for calculation of mass)";

  parameter Real nParallelHydraulicFlows(min=1) = 1
    "Number of parallel flows";
end FluidCell;

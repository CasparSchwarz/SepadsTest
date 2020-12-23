within TransHeat.WillBeRemoved.C_old.Cells.Geometry;
record LiquidCellGeometry
  "Record containing minimum number of geometric definitions of liquid cell"
  extends Internals.ClassTypes.Record;

  parameter Modelica.SIunits.Length length = 1
    "Length of liquid cell";

  parameter Modelica.SIunits.Area hydraulicCrossSectionalArea=
    (Modelica.Constants.pi/4 * 0.01^2)
    "Cross sectional area of liquid cell";
  parameter Modelica.SIunits.Area heatTransferArea=
    Modelica.Constants.pi * 0.01 * length
    "Area for heat transfer of liquid cell";

  parameter Modelica.SIunits.Volume volume=
    hydraulicCrossSectionalArea * length
    "Volume of liquid cell (e.g., used for calculation of mass)";

  parameter Real nParallelHydraulicFlows(min=1) = 1
    "Number of parallel flows";

end LiquidCellGeometry;

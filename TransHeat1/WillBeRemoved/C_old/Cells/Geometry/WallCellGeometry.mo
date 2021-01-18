within TransHeat.WillBeRemoved.C_old.Cells.Geometry;
record WallCellGeometry
  "Record containing minimum number of geometric definitions of wall cell"
  extends Internals.ClassTypes.Record;

  parameter Modelica.SIunits.Length length_WE = 1
    "Length of wall cell (e.g., used for calculation of W-E heat transfer)";
  parameter Modelica.SIunits.Length length_NS = 1
    "Length of wall cell (e.g., used for calculation of N-S heat transfer)";
  parameter Modelica.SIunits.Area crossSectionalArea=
    Modelica.Constants.pi/4 * (0.012^2 - 0.01^2)
    "Cross-sectional area of wall (e.g., used for calculation of W-E heat transfer)";
  parameter Modelica.SIunits.Volume volume = 0.001
    "Volume of wall cell (e.g., used for calculation of mass)";

end WallCellGeometry;

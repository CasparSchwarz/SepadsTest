within TransHeat.Components.Cells.Geometry;
record WallCell
  "Record containing all relevant information of a wall cell"
  extends Internals.ClassTypes.Record;

  parameter Modelica.SIunits.Length length_WE = 1
    "Length of wall cell (e.g., used for calculation of W-E heat transfer 
    (e.g., in flow direction of a 1D tube))";
  parameter Modelica.SIunits.Length length_NS = 1
    "Length of wall cell (e.g., used for calculation of N-S heat transfer 
    (e.g., perpendicular to flow direction of a 1D tube)";

  parameter Modelica.SIunits.Area crossSectionalArea=
    Modelica.Constants.pi/4 * (0.012^2 - 0.01^2)
    "Cross-sectional area of wall (e.g., used for calculation of W-E heat transfer)";

  parameter Modelica.SIunits.Volume volume = crossSectionalArea*length_WE
    "Volume of wall cell (e.g., used for calculation of mass)";
end WallCell;

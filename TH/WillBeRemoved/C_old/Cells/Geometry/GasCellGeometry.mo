within TransHeat.WillBeRemoved.C_old.Cells.Geometry;
record GasCellGeometry
  "Record containing minimum number of geometric definitions of gas cell"
  extends Internals.ClassTypes.Record;

  parameter Real psi(final unit="1", min=0, max=1) = 1
    "Void percentage gas channel (1 = free channel)";

  parameter Modelica.SIunits.Diameter hydraulicDiameter = 0.01
    "Hydraulic diameter of gas cell";
  parameter Modelica.SIunits.Length length = 1
    "Length of gas cell";

  parameter Modelica.SIunits.Area hydraulicCrossSectionalArea=
    (Modelica.Constants.pi/4 * hydraulicDiameter^2)
    "Cross sectional area of gas cell";
  parameter Modelica.SIunits.Area heatTransferArea=
    (Modelica.Constants.pi * hydraulicDiameter * length)
    "Heat transfer area between gas and wall";

  parameter Modelica.SIunits.Volume volume=
    hydraulicCrossSectionalArea * length * psi
    "Volume of gas cell (e.g., used for calculation of mass)";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end GasCellGeometry;

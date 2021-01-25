within TransHeat.Components.HeatExchangers.EvaporatorCondenser.Geometry;
record EvpConGeometry
  "Record minimum number of geometric definitions for evaporator and condensers"
  extends Internals.ClassTypes.Record;

  parameter Modelica.SIunits.Length roughness = 7.5e-7
    "Roughness of heat exchanger tube";

  parameter Modelica.SIunits.Diameter d_inner = 0.01
    "Inner diameter of circular tube";
  parameter Modelica.SIunits.Diameter d_outer = 0.012
    "Outer diameter of circular tube";

  parameter Modelica.SIunits.Length wallThickness = (d_outer-d_inner)/2
    "Thickness of wall";

  parameter Modelica.SIunits.Length length = 1
    "Total length of circular tube";
  parameter Modelica.SIunits.Length length_heatTransfer = length
    "Length of circular tube available for heat transfer on liquid-side and 
     for wall N-S direction";

  parameter Modelica.SIunits.Area refrigerantArea = 0.05
    "Base area of phase seperator (i.e., refrigerant side, used to calculate
     relative height)";
  parameter Modelica.SIunits.Area innerCrossSectionalArea=
    Modelica.Constants.pi/4 * d_inner^2
    "Inner cross sectional area (e.g., used for pressure drop calculation)";
  parameter Modelica.SIunits.Area outerCrossSectionalArea=
    Modelica.Constants.pi/4 * d_outer^2
    "Outer cross sectional area";
  parameter Modelica.SIunits.Area wallCrossSectionalArea=
    outerCrossSectionalArea-innerCrossSectionalArea
    "Cross sectional area of wall (e.g., used for W-E heat transfer calculation)";

  parameter Modelica.SIunits.Volume refrigerantVolume = 3/1000
    "Total volume of phase seperator (i.e., refrigerant side)";
  parameter Modelica.SIunits.Volume innerVolume=
    innerCrossSectionalArea * length
    "Total inner tube volume (e.g., used for mass calculation of liquid)";
  parameter Modelica.SIunits.Volume outerVolume=
    outerCrossSectionalArea * length
    "Total outer tube volume";
  parameter Modelica.SIunits.Volume wallVolume=
    wallCrossSectionalArea * length
    "Wall volume (e.g., used for mass calculation of wall)";

  parameter Modelica.SIunits.Area innerHeatTransferArea=
    Modelica.Constants.pi * d_inner * length_heatTransfer
    "Inner heat transfer area";
  parameter Modelica.SIunits.Area outerHeatTransferArea=
    Modelica.Constants.pi * d_outer * length_heatTransfer
    "Outer heat transfer area";

  parameter Real nParallelTubes(min=1) = 1
    "Number of parallel tubes";

end EvpConGeometry;

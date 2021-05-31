within TransHeat.Components.HeatExchangers.Geometry;
record EvaporatorCondenser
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
    "Wall volume of tubes (e.g., used for mass calculation of wall)";
  parameter Modelica.SIunits.Volume casingVolume=
    0.0025
    "Wall volume of casing (e.g., used for mass calculation of casing)";

  parameter Modelica.SIunits.Area innerHeatTransferArea=
    Modelica.Constants.pi * d_inner * length_heatTransfer
    "Inner heat transfer area";
  parameter Modelica.SIunits.Area outerHeatTransferArea=
    Modelica.Constants.pi * d_outer * length_heatTransfer
    "Outer heat transfer area";

  parameter Real nParallelTubes(min=1) = 1
    "Number of parallel tubes";

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end EvaporatorCondenser;

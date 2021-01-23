within TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall;
model LambdaCircular_GeometryBased
  "Wall cell | Geometry-based heat transfer coefficient for circular heat flow"
  extends BaseClasses.partialWallHeatTransfer;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Diameter d_inner = 0.01
    "Inner diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"),
                HideResult = true);
  parameter Modelica.SIunits.Diameter d_outer = 0.012
    "Outer diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"),
                HideResult = true);

protected
  final parameter Modelica.SIunits.Diameter d_center = (d_inner+d_outer)/2
    "Center diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"),
                HideResult = true);

equation
  k_PortCenter = Modelica.Constants.pi*cellGeometry.length_WE /
    (1/(2*cellProperties.lambda) * Modelica.Math.log(d_center/d_inner))
    "Calculation of heat transfer coefficient: From heat port (e.g., S or W) to 
     cell center";
  k_CenterPort = Modelica.Constants.pi*cellGeometry.length_WE /
    (1/(2*cellProperties.lambda) * Modelica.Math.log(d_outer/d_center))
    "Calculation of heat transfer coefficient: From cell center to heat port 
     (e.g., N or E)";

end LambdaCircular_GeometryBased;

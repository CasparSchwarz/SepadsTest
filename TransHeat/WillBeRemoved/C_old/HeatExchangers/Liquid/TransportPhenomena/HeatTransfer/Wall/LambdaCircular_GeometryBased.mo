within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall;
model LambdaCircular_GeometryBased
  "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow"
  extends BaseClasses.PartialWallHeatTransfer(
      final usekState=false);

  //
  // Definition of parameters
  //
  final parameter Modelica.SIunits.Diameter d_inner = tubeGeometry.d_inner
    "Inner diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"));
  final parameter Modelica.SIunits.Diameter d_outer = tubeGeometry.d_outer
    "Outer diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"));

protected
  final parameter Modelica.SIunits.Diameter d_center = (d_inner+d_outer)/2
    "Center diameter of tube"
    annotation (Dialog(tab="General",group="Geometry"));

equation
  k_PortCenter = Modelica.Constants.pi*cellGeometry.length_NS /
    (1/(2*properties.lambda) * Modelica.Math.log(d_center/d_inner))
    "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
  k_CenterPort = Modelica.Constants.pi*cellGeometry.length_NS /
    (1/(2*properties.lambda) * Modelica.Math.log(d_outer/d_center))
    "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

end LambdaCircular_GeometryBased;

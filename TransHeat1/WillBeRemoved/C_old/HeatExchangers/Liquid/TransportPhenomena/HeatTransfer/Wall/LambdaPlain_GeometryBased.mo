within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall;
model LambdaPlain_GeometryBased
  "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"
  extends BaseClasses.PartialWallHeatTransfer(
      final usekState=false);

  //
  // Definition of parameters
  //
  final parameter Modelica.SIunits.Length thickness = cellGeometry.length_WE
    "Thickness of plain wall"
    annotation (Dialog(tab="General",group="Geometry"));
  final parameter Modelica.SIunits.Area crossSectionalArea=
    tubeGeometry.wallCrossSectionalArea
    "Cross-sectional area for heat flow calculation"
    annotation (Dialog(tab="General",group="Geometry"));

equation
  k_PortCenter = properties.lambda*crossSectionalArea/(thickness/2)
    "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
  k_CenterPort = properties.lambda*crossSectionalArea/(thickness/2)
    "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

end LambdaPlain_GeometryBased;

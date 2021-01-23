within TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall;
model LambdaPlain_GeometryBased
  "Wall cell | Geometry-based heat transfer coefficient for plain heat flow"
  extends BaseClasses.partialWallHeatTransfer;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Length thickness = cellGeometry.length_WE
    "Thickness of plain wall"
    annotation (Dialog(tab="General",group="Geometry"),
                HideResult = true);
  parameter Modelica.SIunits.Area crossSectionalArea = cellGeometry.crossSectionalArea
    "Cross-sectional area for heat flow calculation"
    annotation (Dialog(tab="General",group="Geometry"),
                HideResult = true);

equation
  k_PortCenter = cellProperties.lambda*crossSectionalArea/(thickness/2)
    "Calculation of heat transfer coefficient: From heat port (e.g., S or W) to 
     cell center";
  k_CenterPort = cellProperties.lambda*crossSectionalArea/(thickness/2)
    "Calculation of heat transfer coefficient: From cell center to heat port 
    (e.g., N or E)";

end LambdaPlain_GeometryBased;

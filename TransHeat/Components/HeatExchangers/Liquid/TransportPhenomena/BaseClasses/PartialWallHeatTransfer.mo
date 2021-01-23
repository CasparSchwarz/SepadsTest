within TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses;
partial model PartialWallHeatTransfer
  "Base class for wall heat transfer models"
  extends
    Cells.TransportPhenomena.HeatTransfer.BaseClasses.partialWallHeatTransfer;

protected
  outer parameter Geometry.TubeGeometry tubeGeometry
    "Tube geometry";

end PartialWallHeatTransfer;

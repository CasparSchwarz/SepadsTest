within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses;
partial model PartialLiquidHeatTransfer
  "Base class for tube-side heat transfer models"
  extends
    Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialLiquidHeatTransfer;

protected
  outer parameter Geometry.TubeGeometry tubeGeometry
    "Tube geometry";

end PartialLiquidHeatTransfer;

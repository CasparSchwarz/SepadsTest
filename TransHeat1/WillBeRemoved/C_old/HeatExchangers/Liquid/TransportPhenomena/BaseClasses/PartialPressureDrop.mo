within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses;
partial model PartialPressureDrop
  "Base class for tube-side pressure drop models"
  extends
    Cells.TransportPhenomena.PressureDrop.BaseClasses.PartialLiquidPressureDrop;

protected
  outer parameter Geometry.TubeGeometry tubeGeometry
    "Tube geometry";

end PartialPressureDrop;

within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Liquid;
model ZeroPressureDrop
  "Liquid Cell | Zero pressure drop (e.g. 0 Pa)"
  extends BaseClasses.PartialLiquidPressureDrop(
    final computeTransportProperties=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

end ZeroPressureDrop;

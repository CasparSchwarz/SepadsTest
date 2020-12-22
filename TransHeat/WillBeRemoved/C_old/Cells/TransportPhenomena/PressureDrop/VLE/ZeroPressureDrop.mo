within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.VLE;
model ZeroPressureDrop "VLE Cell | Zero pressure drop (e.g. 0 Pa)"
  extends BaseClasses.PartialLiquidPressureDrop(
    final computeTransportProperties=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

end ZeroPressureDrop;

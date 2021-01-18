within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Gas;
model ZeroPressureDrop
  "Gas cell | Zero pressure drop (e.g. 0 Pa)"
  extends BaseClasses.PartialGasPressureDrop(
    final computeTransportProperties=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

end ZeroPressureDrop;

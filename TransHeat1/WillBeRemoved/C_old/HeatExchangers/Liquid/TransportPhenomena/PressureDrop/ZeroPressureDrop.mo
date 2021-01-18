within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.PressureDrop;
model ZeroPressureDrop
  "Liquid heat exchanger | Zero pressure drop (e.g. 0 Pa)"
  extends BaseClasses.PartialPressureDrop(
      final computeTransportProperties=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

end ZeroPressureDrop;

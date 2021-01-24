within TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop;
model ZeroPressureDrop
  "Liquid heat exchanger | Zero pressure drop (i.e., 0 Pa)"
  extends BaseClasses.PartialPressureDrop(
      final calc_propertyRecord=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

end ZeroPressureDrop;

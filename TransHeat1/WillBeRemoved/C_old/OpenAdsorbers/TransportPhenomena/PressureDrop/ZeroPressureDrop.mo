within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop;
model ZeroPressureDrop
  "Open adsorber | Zero pressure drop (e.g. 0 Pa)"
  extends BaseClasses.PartialOpenAdsorberPressureDrop(
     final computeTransportProperties=false);

equation
  pressureDrop = 0.0
    "No pressure drop";

  annotation (Icon(graphics={Ellipse(
          extent={{100,100},{-100,-100}},
          lineColor={0,0,0},
          fillColor={150,225,102},
          fillPattern=FillPattern.Solid), Text(
          extent={{-80,60},{80,-60}},
          lineColor={0,0,0},
          fillColor={150,225,102},
          fillPattern=FillPattern.Solid,
          textString="p")}));
end ZeroPressureDrop;

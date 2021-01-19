within TransHeat.Components.Connectors.Thermal;
connector Port_b "Thermal connector at design outlet"
  extends BaseClasses.partialHeatConnector;

  //
  // Annotations
  //
  annotation (defaultComponentName="heatPort_a",
          Icon(graphics={Rectangle(
          extent={{-90,88},{90,-92}},
          lineColor={238,46,47},
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid,
          lineThickness=1), Rectangle(
          extent={{-72,72},{70,-72}},
          lineColor={255,255,255},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
                              Diagram(graphics={
                                          Text(extent={{-150,110},{150,50}},
            textString="%name"),
        Rectangle(
          extent={{-40,40},{40,-40}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-36,36},{36,-36}},
          lineColor={255,255,255},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}));
end Port_b;

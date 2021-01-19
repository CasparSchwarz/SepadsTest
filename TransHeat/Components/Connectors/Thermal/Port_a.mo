within TransHeat.Components.Connectors.Thermal;
connector Port_a
  "Thermal connector at design inlet"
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
          lineThickness=1)}), Diagram(graphics={
                                          Text(extent={{-150,110},{150,50}},
            textString="%name"), Rectangle(
          extent={{-40,40},{40,-40}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid)}));
end Port_a;

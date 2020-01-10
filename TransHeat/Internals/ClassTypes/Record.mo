within TransHeat.Internals.ClassTypes;
partial record Record
  "Icon for records"

annotation (Icon(graphics={
      Rectangle(
        extent={{-90,70},{90,-70}},
        lineColor={0,0,0},
        fillColor={255,255,255},
        fillPattern=FillPattern.Solid),
      Line(points={{-80,50},{80,50}}, color={0,0,0}),
      Line(points={{-60,30},{60,30}}, color={0,0,0}),
      Line(points={{-60,10},{60,10}}, color={0,0,0}),
      Line(points={{-60,-10},{60,-10}}, color={0,0,0}),
      Line(points={{-60,-30},{60,-30}}, color={0,0,0}),
      Line(points={{-60,-50},{60,-50}}, color={0,0,0}),
      Line(points={{0,50},{0,-50}}, color={0,0,0})}));
end Record;

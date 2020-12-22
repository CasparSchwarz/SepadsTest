within TransHeat.WillBeRemoved.C_old.SplitterJunctions.BaseClasses;
partial model partialSplitterJunction
  "Spliter and junction model for VLE fluids"

  //
  // Definition of parameters
  //
  parameter Integer n=2
    "Number of ports"
    annotation(Dialog(tab="General", group="General"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{40,80},{60,100}}, rotation=0)));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-60,
            -100},{60,100}}),                                   graphics={
        Rectangle(
          extent={{-60,100},{60,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-40,80},{-20,80}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-40,40},{-20,40}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-40,0},{-20,0}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-40,-80},{-20,-80}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-20,80},{20,0},{-20,-80}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{20,0},{40,0}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-40,-40},{-20,-40}},
          color={0,0,0},
          thickness=0.5)}), Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-60,-100},{60,100}})));
end partialSplitterJunction;

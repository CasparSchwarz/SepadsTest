within TransHeat.Components.Controller.PhaseTimeController;
model IdealAdsorptionHeatTransformer_CycleCount "Phase time controller for ideal adsorption heat transformer that also
  counts the number of complete cycles"
  extends IdealAdsorptionHeatTransformer;

  //
  // Definition of outputs
  //
  output Real cycle(start=0, fixed=true)
    "Actual cycle"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

algorithm
  //
  // Identify current phase and cycle
  //
  when time > cou*t_cycle then
    cycle := if cou >= 1 then cycle+1 else cycle
      "Increase cycle number";
  end when;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
      Rectangle(
        origin={0.0,35.1488},
        fillColor={255,255,255},
        extent={{-30.0,-20.1488},{30.0,20.1488}}),
      Rectangle(
        origin={0.0,-34.8512},
        fillColor={255,255,255},
        extent={{-30.0,-20.1488},{30.0,20.1488}}),
      Line(
        origin={-51.25,0.0},
        points={{21.25,-35.0},{-13.75,-35.0},{-13.75,35.0},{6.25,35.0}}),
      Polygon(
        origin={-40.0,35.0},
        pattern=LinePattern.None,
        fillPattern=FillPattern.Solid,
        points={{10.0,0.0},{-5.0,5.0},{-5.0,-5.0}}),
      Line(
        origin={51.25,0.0},
        points={{-21.25,35.0},{13.75,35.0},{13.75,-35.0},{-6.25,-35.0}}),
      Polygon(
        origin={40.0,-35.0},
        pattern=LinePattern.None,
        fillPattern=FillPattern.Solid,
        points={{-10.0,0.0},{5.0,5.0},{5.0,-5.0}})}), Diagram(coordinateSystem(
          preserveAspectRatio=false)));
end IdealAdsorptionHeatTransformer_CycleCount;

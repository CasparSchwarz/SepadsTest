within TransHeat.Components.Valves.BaseClasses;
partial model partialBinaryVLEValve
  "Base model for all binaryVLE valves"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of VLE components"
    annotation(Dialog(tab = "SIM", group = "SIM"));

  //
  // Definition of connectors
  //
  Components.Connectors.BinaryVLEPort vlePortA(final no_components=
        no_components)
    "VLE port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  Components.Connectors.BinaryVLEPort vlePortB(final no_components=
        no_components)
    "VLE port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  //
  // Mass balance
  //
  0 = vlePortA.m_flow + vlePortB.m_flow
    "Steady state mass balance";

  vlePortA.xi_outflow = inStream(vlePortB.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";
  vlePortB.xi_outflow = inStream(vlePortA.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";

  //
  // Energy balance
  //
  vlePortA.h_outflow = inStream(vlePortB.h_outflow)
    "Stream variable: Trivial equation since no change of energy";
  vlePortB.h_outflow = inStream(vlePortA.h_outflow)
    "Stream variable: Trivial equation since no change of energy";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(
          points={{-100,80},{-100,-80},{100,80},{100,-80},{-100,80}},
          lineColor={0,140,72},
          lineThickness=0.5)}),                                  Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialBinaryVLEValve;

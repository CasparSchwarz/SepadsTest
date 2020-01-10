within TransHeat.Components.Valves;
model VLEValve_ConstantFillingLevel
  "VLE valve that provides a constant filling level for component at port B"
  extends BaseClasses.partialVLEValve;

  //
  // Definition of parameters
  //
  parameter Real kp(final unit="kg/s") = 0.1
    "Linear valve coefficient for mass transfer"
    annotation(Dialog(tab="General", group="Valve characteristics"));
  parameter Real setPoint_fillingLevel(final unit="1") = 0.25
    "Set point for disired relative filling level of component at VLE port B"
    annotation(Dialog(tab="General", group="Valve characteristics"));

  //
  // Definition of inputs
  //
  input Real fillingLevel(final unit="1")
    "Current relative filling level of component at VLE port B"
    annotation(Dialog(tab="General", group="Inputs"));

equation
  //
  // Calculation of mass flow rate
  //
  vlePortA.m_flow = (setPoint_fillingLevel-fillingLevel)*kp
    "Linear change of mass flow rate";

  annotation (Diagram(graphics={Text(
          extent={{40,60},{80,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          textString="Desired relative
filling level at
VLE port B"), Line(
          points={{60,20},{90,10}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.None,Arrow.Filled})}));
end VLEValve_ConstantFillingLevel;

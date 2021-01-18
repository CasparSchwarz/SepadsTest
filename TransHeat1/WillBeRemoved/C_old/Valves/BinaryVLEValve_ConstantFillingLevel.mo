within TransHeat.WillBeRemoved.C_old.Valves;
model BinaryVLEValve_ConstantFillingLevel
  "Binary VLE valve that provides a constant filling level for component at port B"
  extends BaseClasses.partialBinaryVLEValve;

  //
  // Definition of parameters
  //
  parameter Real kp(final unit="kg/s") = 0.15
    "Linear valve coefficient for mass transfer"
    annotation(Dialog(tab="General", group="Valve characteristics"));
  parameter Real setPoint_fillingLevel(final unit="1") = 0.25
    "Set point for disired relative filling level of component at VLE port B"
    annotation(Dialog(tab="General", group="Valve characteristics"));
  parameter Boolean restrictFlow_BA = false
    "= true, if mass flow rate is only allowed from port B to A"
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
  if restrictFlow_BA then
    vlePortA.m_flow = smooth(1, min(setPoint_fillingLevel-fillingLevel, 0))*kp
      "Linear change of mass flow rate: Only flow from B to A allowed!";

  else
    vlePortA.m_flow = (setPoint_fillingLevel-fillingLevel)*kp
      "Linear change of mass flow rate";

  end if;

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
end BinaryVLEValve_ConstantFillingLevel;

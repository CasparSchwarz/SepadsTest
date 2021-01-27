within TransHeat.Components.Valves.BaseClasses;
partial model partialValve_constantFillingLevel
  "Base model for all valves ensuring a constant filling level at port B"
  extends partialValve;

  //
  // Definition of parameters
  //
  parameter Real kp(final unit="kg/s") = 0.15
    "Linear valve coefficient for mass transfer"
    annotation (Dialog(tab="General", group="Valve characteristics"),
                HideResult=true);
  parameter Real setPoint_fillingLevel(final unit="1") = 0.25
    "Set point for disired relative filling level of component at port B"
    annotation (Dialog(tab="General", group="Valve characteristics"),
                HideResult=true);
  parameter Boolean restrictFlow_BA = false
    "= true, if mass flow rate is only allowed from port B to A"
    annotation (Dialog(tab="General", group="Valve characteristics"),
                evaluate=true,
                HideResult=true);

  //
  // Definition of inputs
  //
  input Real fillingLevel(final unit="1")
    "Current relative filling level of component at port B"
    annotation(Dialog(tab="General", group="Inputs"));

equation
  //
  // Calculation of mass flow rate
  //
  if restrictFlow_BA then
    port_a.m_flow = smooth(1, min(setPoint_fillingLevel-fillingLevel, 0))*kp
      "Linear change of mass flow rate: Only flow from B to A allowed!";

  else
    port_a.m_flow = (setPoint_fillingLevel-fillingLevel)*kp
      "Linear change of mass flow rate";

  end if;

  //
  // Annotations
  //
  annotation (Diagram(graphics={Text(
          extent={{-80,60},{-40,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          textString="Desired relative
filling level at
port B"),     Line(
          points={{-60,28},{-80,0}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.None,Arrow.Filled})}));
end partialValve_constantFillingLevel;

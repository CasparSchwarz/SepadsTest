within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop;
model ConstantResistance
  "Open adsorber | Pressure drop calculated by constant resistance factor"
  extends BaseClasses.PartialOpenAdsorberPressureDrop(
     final computeTransportProperties=true);

  //
  // Definition of parameters
  //
  parameter Real zeta(unit="1") = 1
    "Resistance coefficient for pressure drop calculation"
    annotation (Dialog(tab="General",group="Pressure drop"));

  //
  // Definition of variables
  //
protected
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate used for pressure drop calculations";
  outer TILMedia.Internals.PropertyRecord properties
    "Gas property record for calculation of transport phenomena";

equation
  //
  // Calculation of pressureDrop
  //
  pressureDrop = 1/2 * zeta * 1/(properties.d*
    cellGeometry.hydraulicCrossSectionalArea^2)*m_flow_hydraulic^2
    "Pressure drop is a function of resistance coefficient";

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
end ConstantResistance;

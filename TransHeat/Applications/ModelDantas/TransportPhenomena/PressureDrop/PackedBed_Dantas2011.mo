within TransHeat.Applications.ModelDantas.TransportPhenomena.PressureDrop;
model PackedBed_Dantas2011
  "Pressure drop correlation for packed beds according to Dantas (2011)"
  extends
    Components.OpenAdsorbers.TransportPhenomena.PressureDrop.BaseClasses.PartialOpenAdsorberPressureDrop(
     final computeTransportProperties=true);

  //
  // Definition of variables
  //
protected
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate used for pressure drop calculations";
  outer TILMedia.Internals.PropertyRecord properties
    "Gas property record for calculation of transport phenomena";

public
  Real factor1(unit="Pa.s/m")
    "First factor of Ergun equation";
  Real factor2(unit="Pa.s2/m2")
    "Second factor of Ergun equation";

  Modelica.SIunits.Velocity u
    "Velocity of gas";

equation
  //
  // Calculation of factors of Ergun equation
  //
  factor1 = 150 * properties.transp.eta * (1-adsorberGeometry.psi_bed)^2 *
    cellGeometry.length / (adsorberGeometry.psi_bed^3 *
    adsorberGeometry.particleDiameter_sorbent^2)
    "First factor of Ergun equation";

  factor2 = 1.75 * properties.d * (1-adsorberGeometry.psi_bed) *
    cellGeometry.length / (adsorberGeometry.psi_bed^3 *
    adsorberGeometry.particleDiameter_sorbent)
    "Second factor of Ergun equation";

  //
  // Calculation of velocity
  //
  u = noEvent(abs(m_flow_hydraulic)) / (
    properties.d * adsorberGeometry.innerCrossSectionalArea_adsorber *
    adsorberGeometry.psi_bed)
    "Velocity of gas";

  //
  // Calculation of pressure drop
  //
  pressureDrop = factor1 * u + factor2 * u^2
    "Pressure drop correlation";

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
end PackedBed_Dantas2011;

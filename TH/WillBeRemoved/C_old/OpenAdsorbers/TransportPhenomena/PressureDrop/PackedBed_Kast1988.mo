within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop;
model PackedBed_Kast1988
  "Open adsorber | Pressure drop correlation for packed beds according to Kast (1988)"
  extends BaseClasses.PartialOpenAdsorberPressureDrop(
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
  Modelica.SIunits.ReynoldsNumber Re
    "Reynolds number";
  Real zeta(final unit="1")
    "Pressure drop coefficient";

equation
  //
  // Calculation of Reynolds number
  //
  Re = noEvent(abs(m_flow_hydraulic))*adsorberGeometry.particleDiameter_sorbent /
    (adsorberGeometry.innerCrossSectionalArea_adsorber*properties.transp.eta *
    adsorberGeometry.psi_bed)
    "Definition of Reynolds number";

  //
  // Calculation of pressure drop
  //
  zeta = 2.2*(64/(Re+1) + 1.8/(Re+1)^0.1)
    "Calculation approach of pressure drop coefficient";

  pressureDrop = (cellGeometry.length/adsorberGeometry.particleDiameter_sorbent) /
    (2*properties.d*adsorberGeometry.innerCrossSectionalArea_adsorber^2 *
    adsorberGeometry.psi_bed^2)*zeta *
    TIL.Utilities.Numerics.squareFunction(m_flow_hydraulic)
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
end PackedBed_Kast1988;

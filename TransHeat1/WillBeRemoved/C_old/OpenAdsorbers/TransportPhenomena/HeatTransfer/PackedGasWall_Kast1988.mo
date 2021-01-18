within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer;
model PackedGasWall_Kast1988
  "Open adsorber | Heat transfer between gas and wall according to Kast (1988)"
  extends BaseClasses.PartiaOpenAdsorberHeatTransfer(final
      computeTransportProperties=true, final useAlphaAState=false);

  //
  // Definition of parameters
  //
  parameter Real c = 12
    "Particle form consideration (e.g. 12 for spherical particles)"
    annotation(Dialog(tab = "General", group = "Sorbent"));
  parameter Real length_mixture = 1.15*adsorberGeometry.particleDiameter_sorbent
    "Particle mixture length (e.g. 1.15*d_particle for spherical particles)"
    annotation(Dialog(tab = "General", group = "Sorbent"));

  //
  // Definition of variables
  //
protected
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate used for pressure drop calculations";
  outer TILMedia.Internals.PropertyRecord properties
    "Gas property record for calculation of transport phenomena";

public
  Modelica.SIunits.PecletNumber Pe
    "Peclet number";

  Modelica.SIunits.NusseltNumber Nu
    "Nusselt number";

  Modelica.SIunits.NusseltNumber Nu_lengthCorrection
    "Nusselt number that is corrected by mixture length";

equation
  //
  // Calculation of Peclet number
  //
  Pe = noEvent(abs(m_flow_hydraulic)) /
    (properties.d*adsorberGeometry.innerCrossSectionalArea_adsorber*
    adsorberGeometry.psi_bed)*length_mixture / (properties.transp.lambda/
    properties.d/properties.cp)
    "Definition of Peclet number";

  //
  // Calculation of Nusselt number
  //
  Nu_lengthCorrection = -1.55e-6*Pe^2 + 0.04285*Pe + 24.57
    "Fit for spherical particles from Kast (1988), page 136";

  Nu = Nu_lengthCorrection / (1+c*adsorberGeometry.length_adsorber/
    adsorberGeometry.d_hydraulic_adsorber/ (Pe+0.1))
    "Nusselt correlation from Kast (1988)";

  //
  // Calculation of heat transfer coefficient
  //
  alphaA = Nu*properties.transp.lambda/length_mixture*
    cellGeometry.heatTransferArea
    "Dependency on Nusselt number: Using heat transfer area of one cell";

end PackedGasWall_Kast1988;

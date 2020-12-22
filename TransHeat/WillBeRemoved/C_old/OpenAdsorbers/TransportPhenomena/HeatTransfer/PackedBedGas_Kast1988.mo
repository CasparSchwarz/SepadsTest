within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer;
model PackedBedGas_Kast1988
  "Open adsorber | Heat transfer between packed bed and gas according to Kast (1988)"
  extends BaseClasses.PartiaOpenAdsorberHeatTransfer(
    final computeTransportProperties=true,
    final useAlphaAState=false);

  //
  // Definition of parameters
  //
  parameter Real nCells = 10
    "Number of discretisation cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Real formFactor = 1+1.5*(1-adsorberGeometry.psi_bed)
    "Form factor (e.g. 1+1.5*(1-psi) for spherical particles)"
    annotation(Dialog(tab = "General", group = "Sorbent"));
  parameter Modelica.SIunits.NusseltNumber Nu_min_par = 2
    "Minimum Nusselt number for one particle (e.g. 2 for spherical particles)"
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
  Modelica.SIunits.ReynoldsNumber Re_par
    "Reynolds-Number for one particle";

  Modelica.SIunits.NusseltNumber Nu_lam_par
    "Laminar Nusselt number for one particle";
  Modelica.SIunits.NusseltNumber Nu_turb_par
    "Turbulent Nusselt number for one particle";
  Modelica.SIunits.NusseltNumber Nu_par
    "Nusselt number for one particle";
  Modelica.SIunits.NusseltNumber Nu
    "Nusselt number for all particles (i.e. bed)";

equation
  //
  // Calculation of Reynolds number
  //
  Re_par = noEvent(abs(m_flow_hydraulic)) *
    adsorberGeometry.particleDiameter_sorbent /
    (adsorberGeometry.innerCrossSectionalArea_adsorber*properties.transp.eta*
    adsorberGeometry.psi_bed)
    "Definition of Reynolds number";

  //
  // Calculation of Nusselt number
  //
  Nu_lam_par = 0.664*(Re_par+1)^0.5 * properties.transp.Pr^0.5
    "Laminar Nusselt number for one particle";
  Nu_turb_par = (0.037*(Re_par+1)^0.8 * properties.transp.Pr) /
    (1 + 2.443*(Re_par+1)^(-0.8)*(properties.transp.Pr^(2/3) - 1))
    "Turbulent Nusselt number for one particle";
  Nu_par = Nu_min_par + (Nu_lam_par^2 + Nu_turb_par^2)^0.5
    "Nusselt number for one particle";
  Nu = formFactor*Nu_par
    "Nusselt number for all particles (i.e. bed)";

  //
  // Calculation of heat transfer coefficient
  //
  alphaA = Nu*properties.transp.lambda /
    adsorberGeometry.particleDiameter_sorbent *
    adsorberGeometry.overallParticleSurface_sorbent/nCells
    "Dependency on Nusselt number: Using heat transfer area of one cell";

end PackedBedGas_Kast1988;

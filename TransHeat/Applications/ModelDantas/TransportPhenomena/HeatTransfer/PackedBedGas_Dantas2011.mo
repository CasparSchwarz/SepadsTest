within TransHeat.Applications.ModelDantas.TransportPhenomena.HeatTransfer;
model PackedBedGas_Dantas2011
  "Heat transfer between packed bed and gas according to Dantas (2011)"
  extends
    Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.BaseClasses.PartiaOpenAdsorberHeatTransfer(
     final computeTransportProperties=true, final useAlphaAState=false);

  //
  // Definition of parameters
  //
  parameter Real nCells = 10
    "Number of discretisation cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Real correction = 1
    "Correction factor for alphaA"
    annotation(Dialog(tab = "General", group = "Correction"));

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
  Nu = 2.0 + 1.1 * Re_par^0.6 * properties.transp.Pr^(1/3)
    "Nusselt number for all particles (i.e. bed)";

  //
  // Calculation of heat transfer coefficient
  //
  alphaA = correction*Nu*properties.transp.lambda /
    adsorberGeometry.particleDiameter_sorbent *
    adsorberGeometry.overallParticleSurface_sorbent / nCells
    "Dependency on Nusselt number: Using heat transfer area of one cell";

end PackedBedGas_Dantas2011;

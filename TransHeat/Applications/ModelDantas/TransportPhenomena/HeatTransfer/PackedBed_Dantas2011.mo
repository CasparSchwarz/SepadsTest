within TransHeat.Applications.ModelDantas.TransportPhenomena.HeatTransfer;
model PackedBed_Dantas2011
  "Heat transfer between packed bed cells according to Dantas (2011)"
  extends
    Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.BaseClasses.PartiaOpenAdsorberHeatTransfer(
    final computeTransportProperties=true,
    final useAlphaAState=false);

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
  Nu = 10 + 0.5 * Re_par * properties.transp.Pr
    "Nusselt number for all particles (i.e. bed)";

  //
  // Calculation of heat transfer coefficient
  //
  alphaA = correction * Nu * properties.transp.lambda *
    adsorberGeometry.innerCrossSectionalArea_adsorber *
    adsorberGeometry.psi_bed / (adsorberGeometry.length_adsorber/nCells)
    "Dependency on Nusselt number: Using heat transfer area of one cell";

end PackedBed_Dantas2011;

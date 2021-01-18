within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer;
model PackedBedGas_HougenMarshall1947
  "Open adsorber | Heat transfer between packed bed and gas according to Hougen and Marshall (1947)"
  extends BaseClasses.PartiaOpenAdsorberHeatTransfer(
    final computeTransportProperties=true,
    final useAlphaAState=false);

  //
  // Definition of parameters
  //
  parameter Real nCells = 10
    "Number of discretisation cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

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
    "Reynolds number for one particle";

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
  // Calculation of heat transfer coefficient
  //
  alphaA = 0.683*properties.cp*m_flow_hydraulic /
    (adsorberGeometry.innerCrossSectionalArea_adsorber *
    adsorberGeometry.psi_bed)*(Re_par+1)^(-0.51) *
    adsorberGeometry.overallParticleSurface_sorbent/nCells
    "Dependency on Nusselt number: Using heat transfer area of one cell";

end PackedBedGas_HougenMarshall1947;

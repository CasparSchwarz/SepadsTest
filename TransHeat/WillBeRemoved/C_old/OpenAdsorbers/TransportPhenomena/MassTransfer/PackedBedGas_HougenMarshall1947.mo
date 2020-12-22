within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer;
model PackedBedGas_HougenMarshall1947
  "Open adsorber | Mass transfer between packed bed and gas according to Hougen and Marshall (1947)"
  extends BaseClasses.partialMassTransferOpenAdsorber_dp(
    final computeTransportProperties = true);

  //
  // Definition of parameters
  //
  parameter Real nCells = 10
    "Number of discretisation cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  //
  // Definition of variables
  //
  Modelica.SIunits.ReynoldsNumber Re_par
    "Reynolds number for one particle";

protected
  outer TILMedia.Internals.PropertyRecord properties_gasCell
    "Properties of gas";
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate";

equation
  //
  // Calculation of Reynolds number
  //
  Re_par = noEvent(abs(m_flow_hydraulic)) *
    adsorberGeometry.particleDiameter_sorbent /
    (adsorberGeometry.innerCrossSectionalArea_adsorber*
    properties_gasCell.transp.eta*adsorberGeometry.psi_bed);

  //
  // Calculation of mass transfer coefficient
  //
  beta = 0.704*noEvent(abs(m_flow_hydraulic)) /
    (adsorberGeometry.innerCrossSectionalArea_adsorber*
    adsorberGeometry.psi_bed)*(Re_par+1)^(-0.51)*(M_sorptive/M_carrier) /
    properties_gasCell.p*adsorberGeometry.overallParticleSurface_sorbent/nCells;

end PackedBedGas_HougenMarshall1947;

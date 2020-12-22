within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer;
model PackedBedGas_Kast1988
  "Open adsorber | Mass transfer between packed bed and gas according to Kast (1988)"
  extends BaseClasses.partialMassTransferOpenAdsorber_dp(
    final computeTransportProperties = true);

  //
  // Definition of parameters
  //
  parameter Real nCells = 10
    "Number of discretisation cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Real Sh_min = 2
    "Minium Sherwood number (e.g. 2 for sherical particles)"
    annotation(Dialog(tab = "General", group = "Mass transfer"));
  parameter Real formFactor = 1+1.5*(1-adsorberGeometry.psi_bed)
    "Form factor (e.g. 1+1.5*(1-psi)_bed for sherical particles)"
    annotation(Dialog(tab = "General", group = "Mass transfer"));

  //
  // Definition of variables
  //
  Modelica.SIunits.DiffusionCoefficient D
    "Diffusion coefficient in binary mixture";

  Modelica.SIunits.ReynoldsNumber Re_par
    "Reynolds number for one particle";
  Modelica.SIunits.SchmidtNumber Sc
    "Schmidt number";
  Real Sh_lam
    "Laminar Sherwood number";
  Real Sh_turb
    "Turbulent Sherwood number";
  Real Sh_par
    "Sherwood number for one particle";
  Real Sh_bed
    "Sherwood number for entire bed";

protected
  outer TILMedia.Internals.PropertyRecord properties_gasCell
    "Properties of gas";
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate";

equation
  //
  // Calculation of difussion coefficient
  //
  D = 1.72e-7*properties_gasCell.T-2.438e-5;

  //
  // Calculation of Reynolds number
  //
  Re_par = noEvent(abs(m_flow_hydraulic)) *
    adsorberGeometry.particleDiameter_sorbent /
    (adsorberGeometry.innerCrossSectionalArea_adsorber*
    properties_gasCell.transp.eta*adsorberGeometry.psi_bed);

  //
  // Calculation of Schmidt number
  //
  Sc = properties_gasCell.transp.eta/properties_gasCell.d/D;

  //
  // Calculation of Sherwood number
  //
  Sh_lam = 0.664*(Re_par+1)^0.5*Sc^0.5
    "Laminar Sherwood number";
  Sh_turb = (0.037*(Re_par+1)^0.8*Sc) /
    (1 + 2.443*(Re_par+1)^(-0.8)*(Sc^(2/3) - 1))
    "Turbulent Sherwood number";
  Sh_par = Sh_min + (Sh_lam^2 + Sh_turb^2)^0.5
    "Sherwood number for one particle";
  Sh_bed = formFactor*Sh_par
    "Sherwood number for entire bed";

  //
  // Calculation of mass transfer coefficient
  //
  beta = Sh_bed*D/adsorberGeometry.particleDiameter_sorbent*M_sorptive /
    (properties_gasCell.T*Modelica.Constants.R) *
    adsorberGeometry.overallParticleSurface_sorbent/nCells;

end PackedBedGas_Kast1988;

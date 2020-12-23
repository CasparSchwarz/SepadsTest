within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dx_GlueckaufArrhenius
  "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dx(
    final calculate_FluidProperties = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Mass m_sorbent(start=2) = 2.5
    "Mass of dry sorbent material"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Mass M_sorbent = 0.018
    "Molar mass of sorbent material"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Modelica.SIunits.Radius r_sorbent = 0.001
    "Radius of sorbent material"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Real D(final unit="m2/s", start=1e-10) = 1e-10
    "Diffusion coefficient"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.SpecificEnergy Ea(start=2.33e6) = 2.33e6
    "Activation energy"
    annotation(Dialog(tab="General", group="Mass transfer"));

  //
  // Definition of variables
  //
protected
  outer Modelica.Blocks.Interfaces.RealOutput T_equ_internal(final unit="K")
    "Sorbent temperature";

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = 15*m_sorbent*D/r_sorbent^2 *
    exp(-Ea/((Modelica.Constants.R/M_sorbent)*T_equ_internal));

end dx_GlueckaufArrhenius;

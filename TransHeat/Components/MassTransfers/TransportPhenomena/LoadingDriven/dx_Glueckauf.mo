within TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven;
model dx_Glueckauf
  "Mass Transfer | Glückauf-approach for loading-driven mass transfer"
  extends TransportPhenomena.BaseClasses.partialMassTransfer_dx(
    final calculate_FluidProperties=false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Mass m_sorbent(start=2) = 2.5
    "Mass of dry sorbent material"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);
  parameter Modelica.SIunits.Radius r_sorbent = 0.001
    "Radius of sorbent material"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);
  parameter Real D(unit="m2/s") = 1e-10
    "Diffusion coefficient"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = 15*m_sorbent*D/r_sorbent^2;

end dx_Glueckauf;

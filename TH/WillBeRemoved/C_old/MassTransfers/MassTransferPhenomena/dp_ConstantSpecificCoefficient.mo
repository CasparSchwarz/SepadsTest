within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dp_ConstantSpecificCoefficient
  "Mass Transfer | Constant specific mass transfer coefficient for pressure-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dp(
    final calculate_FluidProperties = false);

  //
  // Definition of parameters
  //
  parameter Real constantSpecificCoefficient(final unit="m.s/(m2)")= 1e-7
    "Constant specific mass transfer coefficient for loading-driven mass transfer"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Area massTransferArea = 1
    "Mass transfer area"
    annotation(Dialog(tab="General", group="Mass transfer"));

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = constantSpecificCoefficient*massTransferArea;

end dp_ConstantSpecificCoefficient;

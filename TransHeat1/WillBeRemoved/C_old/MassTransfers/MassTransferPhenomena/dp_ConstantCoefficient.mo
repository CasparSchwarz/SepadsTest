within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dp_ConstantCoefficient
  "Mass Transfer | Constant mass transfer coefficient for pressure-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dp(
    final calculate_FluidProperties = false);

  //
  // Definition of parameters
  //
  parameter Real constantCoefficient(final unit="m.s")= 1e-7
    "Constant mass transfer coefficient for loading-driven mass transfer"
    annotation(Dialog(tab="General", group="Mass transfer"));

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = constantCoefficient;

end dp_ConstantCoefficient;

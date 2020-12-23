within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dx_ConstantCoefficient
  "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dx(
    final calculate_FluidProperties = false);

  //
  // Definition of parameters
  //
  parameter Real constantCoefficient(final unit="kg/s")= 1e-7
    "Constant mass transfer coefficient for loading-driven mass transfer"
    annotation(Dialog(tab="General", group="Mass transfer"));

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = constantCoefficient;

end dx_ConstantCoefficient;

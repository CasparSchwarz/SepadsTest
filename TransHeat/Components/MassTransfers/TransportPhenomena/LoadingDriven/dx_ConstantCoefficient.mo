within TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven;
model dx_ConstantCoefficient
  "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"
  extends TransportPhenomena.BaseClasses.partialMassTransfer_dx(
    final calculate_FluidProperties=false);

  //
  // Definition of parameters
  //
  parameter Real constantCoefficient(final unit="kg/s")= 1e-7
    "Constant mass transfer coefficient for loading-driven mass transfer"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = constantCoefficient;

end dx_ConstantCoefficient;

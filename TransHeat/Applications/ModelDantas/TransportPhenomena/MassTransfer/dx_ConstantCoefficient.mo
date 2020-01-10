within TransHeat.Applications.ModelDantas.TransportPhenomena.MassTransfer;
model dx_ConstantCoefficient
  "Constant mass transfer coefficient for loading-driven mass transfer"
  extends
    Components.OpenAdsorbers.TransportPhenomena.MassTransfer.BaseClasses.partialMassTransferOpenAdsorber_dx(
      final calculate_FluidProperties=false);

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

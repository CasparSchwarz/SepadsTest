within TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven;
model dx_ConstantSpecificCoefficient
  "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfer"
  extends TransportPhenomena.BaseClasses.partialMassTransfer_dx(
    final calculate_FluidProperties=false);

  //
  // Definition of parameters
  //
  parameter Real constantSpecificCoefficient(final unit="kg/(s.m2)")= 1e-7
    "Constant specific mass transfer coefficient for loading-driven mass transfer"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);
  parameter Modelica.SIunits.Area massTransferArea = 1
    "Mass transfer area"
    annotation (Dialog(tab="General", group="Mass transfer"),
                HideResult=true);

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = constantSpecificCoefficient*massTransferArea;

end dx_ConstantSpecificCoefficient;

within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dp_DarcyPorousMedia
  "Mass Transfer | Mass transfer in porous media following Darcy's law for pressure-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dp(
    final calculate_FluidProperties = true);

  //
  // Definition of parameters
  //
  parameter Real k(final unit="m2")= 1
    "Permeability of packed bed"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Modelica.SIunits.Length thickness = 0.1
    "Thickness of packed bed"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Area massTransferArea = 1
    "Mass transfer area"
    annotation(Dialog(tab="General", group="Mass transfer"));

  //
  // Definition of variables
  //
protected
  outer TILMedia.Internals.PropertyRecord properties
    "Fluid properties for calculation of mass transfer";

equation
  //
  // Calculation of mass transfer coefficient
  //
  beta = (k/properties.transp.eta)*(2/thickness)*massTransferArea*properties.d;

end dp_DarcyPorousMedia;

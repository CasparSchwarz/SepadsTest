within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dp_DarcyPackedBedSphere
  "Mass Transfer | Mass transfer in packed beds with spheres following Darcy's law for pressure-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dp(
    final calculate_FluidProperties = true);

  //
  // Definition of parameters
  //
  parameter Real psi = 0.32
    "Porosity of bed"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Modelica.SIunits.Length diameter_spheres = 0.001
    "Diameter of spheres"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Length thickness = 0.1
    "Thickness of packed bed"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Area massTransferArea = 1
    "Mass transfer area"
    annotation(Dialog(tab="General", group="Mass transfer"));

  final parameter Real k(final unit="m2")=
    (diameter_spheres^2 * psi^3)/(150 * (1-psi)^2)
    "Permeability of bed"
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

end dp_DarcyPackedBedSphere;

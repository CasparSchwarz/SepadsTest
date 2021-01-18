within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena;
model dp_LaminarFlow
  "Mass Transfer | Mass transfer coefficient of laminar flows for pressure-driven mass transfer"
  extends MassTransferPhenomena.BaseClasses.partialMassTransfer_dp(
    final calculate_FluidProperties = true);

  //
  // Definition of parameters
  //
  parameter Real zeta_lam(min=1)= 1
    "Additional factor to account non-ideality of tube or valve"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Modelica.SIunits.Length length = 0.1
    "Length of valve or tube"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Diameter inner_diameter = 0.3
    "Inner diameter of valve or tube"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.Area inner_crossSectionalArea=
    Modelica.Constants.pi*(inner_diameter/2)^2
    "Inner cross-sectional area of valve or tube"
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
  beta = inner_crossSectionalArea^2 / (8*Modelica.Constants.pi*length) *
    properties.d/properties.transp.eta / zeta_lam;

end dp_LaminarFlow;

within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer.BaseClasses;
partial model partialMassTransferOpenAdsorber_dp
  "Base model for mass transfer models of open adsorber"
  extends
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer_dp;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.MolarMass M_sorptive = 0.018
    "Molar mass of sorptive"
    annotation(Dialog(tab="General", group="Mass transfer"));
  parameter Modelica.SIunits.MolarMass M_carrier = 0.10
    "Molar mass of carrier gas"
    annotation(Dialog(tab="General", group="Mass transfer"));

  parameter Boolean computeTransportProperties = false
    "= true, if transport properties are required and must be calculated"
    annotation (Dialog(tab="General",group="Fluid properties"));

protected
  outer parameter Geometry.GenericOpenAdsorber adsorberGeometry
    "Cell geometry record";

end partialMassTransferOpenAdsorber_dp;

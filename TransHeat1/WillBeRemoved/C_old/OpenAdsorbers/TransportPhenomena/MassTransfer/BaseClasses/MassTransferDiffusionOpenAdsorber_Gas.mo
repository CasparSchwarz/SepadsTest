within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer.BaseClasses;
model MassTransferDiffusionOpenAdsorber_Gas
  "Model describing mass transfer of open adsorber using gas media models"
  extends MassTransfers.MassTransferDiffusion_Gas;

  //
  // Definition of inputs
  //
  inner input TILMedia.Internals.PropertyRecord properties_gasCell
    "Properties of gas"
    annotation(Dialog(tab="General",group="Inputs"));
  inner input Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate"
    annotation(Dialog(tab="General",group="Inputs"));

end MassTransferDiffusionOpenAdsorber_Gas;

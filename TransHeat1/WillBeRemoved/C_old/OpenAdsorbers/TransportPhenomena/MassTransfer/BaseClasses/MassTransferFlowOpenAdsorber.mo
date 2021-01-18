within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer.BaseClasses;
model MassTransferFlowOpenAdsorber
  "Model describing mass transfer of open adsorber"
  extends MassTransfers.MassTransferFlow;

  //
  // Definition of inputs
  //
  inner input TILMedia.Internals.PropertyRecord properties_gasCell
    "Properties of gas"
    annotation(Dialog(tab="General",group="Inputs"));
  inner input Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate"
    annotation(Dialog(tab="General",group="Inputs"));

end MassTransferFlowOpenAdsorber;

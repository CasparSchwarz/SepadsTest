within TransHeat.Components.MassTransfers;
model MassTransferFlow "Mass transfer caused by flow"
  extends BaseClasses.partialMassTransferFlow;

equation
  //
  // Calculate mass transport
  //
  vlePortA.m_flow = massTransfer.beta*(vlePortA.p - vlePortB.p)
    "Mass flow depends on status of mass transfer (e.g. open)";

end MassTransferFlow;

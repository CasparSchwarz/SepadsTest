within TransHeat.Components.MassTransfers;
model MassTransferFlow_Gas
  "Mass transfer caused by flow using gas media models"
  extends BaseClasses.partialMassTransferFlow_Gas;

equation
  //
  // Calculate mass transport
  //
  gasPortA.m_flow = massTransfer.beta*(gasPortA.p - gasPortB.p)
    "Mass flow depends on status of mass transfer (e.g. open)";

end MassTransferFlow_Gas;

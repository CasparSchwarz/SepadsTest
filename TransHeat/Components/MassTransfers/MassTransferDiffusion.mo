within TransHeat.Components.MassTransfers;
model MassTransferDiffusion "Mass transfer caused by diffusion"
  extends BaseClasses.partialMassTransferDiffusion;

equation
  //
  // Calculate mass transport
  //
  vlePortA.m_flow = massTransfer.beta*(x_Aequ - x_Bequ_internal)
    "Mass flow depends on diffusion coefficient";

end MassTransferDiffusion;

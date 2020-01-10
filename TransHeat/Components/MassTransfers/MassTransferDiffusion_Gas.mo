within TransHeat.Components.MassTransfers;
model MassTransferDiffusion_Gas
  "Mass transfer caused by diffusion using gas media models"
  extends BaseClasses.partialMassTransferDiffusion_Gas;

equation
  //
  // Calculate mass transport
  //
  gasPortA.m_flow = massTransfer.beta*(x_Aequ - x_Bequ_internal)
    "Mass flow depends on diffusion coefficient";

end MassTransferDiffusion_Gas;

within TransHeat.Applications.ModelDantas.OpenAdsorber;
model MassTransferDiffusionOpenAdsorber_Gas_Dantas
  "Model describing mass transfer of open adsorber using gas media models"
  extends Components.MassTransfers.BaseClasses.partialMassTransferDiffusion_Gas;

  //
  // Definition of inputs
  //
  inner input TILMedia.Internals.PropertyRecord properties_gasCell
    "Properties of gas"
    annotation(Dialog(tab="General",group="Inputs"));
  inner input Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate"
    annotation(Dialog(tab="General",group="Inputs"));

equation
  //
  // Calculate mass transport
  //
  gasPortA.m_flow = massTransfer.beta*(x_Aequ - x_Bequ_internal)
    "Mass flow depends on diffusion coefficient";

end MassTransferDiffusionOpenAdsorber_Gas_Dantas;

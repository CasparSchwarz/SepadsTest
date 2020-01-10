within TransHeat.Components.MassTransfers;
model MassTransferDiffusion_Closable
  "Mass transfer caused by diffusion that can be turned on/off"
  extends BaseClasses.partialMassTransferDiffusion;

  //
  // Definition of models
  //
  Modelica.Blocks.Interfaces.RealInput open
    ">= 1, if mass transport is activated otherwise deactivated"
    annotation(Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,origin={0,-100})));

equation
  //
  // Calculate mass transport
  //
  vlePortA.m_flow = if noEvent(open > 0.5) then
    massTransfer.beta*(x_Aequ - x_Bequ_internal) else 0
    "Mass flow depends on status of mass transfer (e.g. open)";

end MassTransferDiffusion_Closable;

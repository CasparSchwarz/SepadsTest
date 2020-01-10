within TransHeat.Components.MassTransfers;
model MassTransferFlow_Closable
  "Mass transfer caused by flow that can be turned on/off"
  extends BaseClasses.partialMassTransferFlow;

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
    massTransfer.beta*(vlePortA.p - vlePortB.p) else 0
    "Mass flow depends on status of mass transfer (e.g. open)";

end MassTransferFlow_Closable;

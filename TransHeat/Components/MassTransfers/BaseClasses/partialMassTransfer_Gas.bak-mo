within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialMassTransfer_Gas
  "Base model for all mass transfer models using gas media models"

  //
  // Definition of parameters
  //
  parameter Boolean calculate_FluidProperties = false
    "= true, if fluid properties at port A and B are needed"
    annotation(Dialog(tab="General", group="General"));

  parameter Modelica.SIunits.Pressure pInitial = 1e5
    "Initial value for pressure at port A"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.gasType1 "Gas 1 as defined in SIM",
               choice = sim.gasType2 "Gas 2 as defined in SIM",
               choice = sim.gasType3 "Gas 3 as defined in SIM"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model MassTransfer =
    MassTransferPhenomena.dx_Glueckauf
    constrainedby MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

  //
  // Instantiation of models
  //
  MassTransfer massTransfer
    "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of media models
  //
  TILMedia.Gas_ph gasA(
    final gasType=gasType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(gasPortA.h_outflow)),
    final p=gasPortA.p,
    final xi=noEvent(actualStream(gasPortA.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Gas properties at port A" annotation (Placement(transformation(extent={{-100,
            20},{-80,40}}, rotation=0)));

  TILMedia.Gas_ph gasB(
    final gasType=gasType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(gasPortB.h_outflow)),
    final p=gasPortB.p,
    final xi=noEvent(actualStream(gasPortB.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Gas properties at port B" annotation (Placement(transformation(extent={{80,
            20},{100,40}}, rotation=0)));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType,
    m_flow(final start=m_flowInitial),
    p(start=pInitial)) "Gas port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType,
    m_flow(final start=-m_flowInitial),
    p(start=pInitial)) "Gas port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure dp
    "Total pressure drop";

  //
  // Definition of inner variables
  //
  inner TILMedia.Internals.PropertyRecord properties=
      TILMedia.Internals.PropertyRecord(
      d=(gasA.d + gasB.d)/2,
      h=(gasA.h + gasB.h)/2,
      p=(gasA.p + gasA.p)/2,
      s=(gasA.s + gasB.s)/2,
      T=(gasA.T + gasB.T)/2,
      cp=(gasA.cp + gasB.cp)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(gasA.transp.Pr + gasB.transp.Pr)/2,
        lambda=(gasA.transp.lambda + gasA.transp.lambda)/2,
        eta=(gasA.transp.eta + gasB.transp.eta)/2,
        sigma=(gasA.transp.sigma + gasB.transp.sigma)/2)) if
    calculate_FluidProperties or massTransfer.calculate_FluidProperties "Calculation of fluid property record if required for calculation of
    mass transfer coefficient";

equation
  //
  // Momentum balance
  //
  dp =gasPortA.p  -gasPortB.p
    "Pressure drop dp must be calculated in model derived from partial model";

  //
  // Energy balance
  //
  gasPortA.h_outflow = inStream(gasPortB.h_outflow)
    "No change of energy";
  gasPortB.h_outflow = inStream(gasPortA.h_outflow)
    "No change of energy";

  //
  // Mass balance
  //
  0 = gasPortA.m_flow + gasPortB.m_flow
    "No change of mass";

  gasPortA.xi_outflow = inStream(gasPortB.xi_outflow)
    "No change of transported substandes";
  gasPortB.xi_outflow = inStream(gasPortA.xi_outflow)
    "No change of transported substandes";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer_Gas;

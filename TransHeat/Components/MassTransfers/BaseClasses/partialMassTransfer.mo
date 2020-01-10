within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialMassTransfer
  "Base model for all mass transfer models"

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

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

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
  TILMedia.VLEFluid_ph vleFluidA(
    final vleFluidType=vleType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortA.h_outflow)),
    final p=vlePortA.p,
    final xi=noEvent(actualStream(vlePortA.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Fluid properties at port A"
    annotation (Placement(transformation(extent={{-100,20},{-80,40}}, rotation=0)));

  TILMedia.VLEFluid_ph vleFluidB(
    final vleFluidType=vleType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortB.h_outflow)),
    final p=vlePortB.p,
    final xi=noEvent(actualStream(vlePortB.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Fluid properties at port B"
    annotation (Placement(transformation(extent={{80,20},{100,40}}, rotation=0)));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.VLEFluidPort vlePortA(
    final vleFluidType=vleType,
    final h_limit=-1e6,
    m_flow(final start=m_flowInitial),
    p(start=pInitial))
    "VLE port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.VLEFluidPort vlePortB(
    final vleFluidType=vleType,
    final h_limit=-1e6,
    m_flow(final start=-m_flowInitial),
    p(start=pInitial))
    "VLE port B"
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
      d=(vleFluidA.d + vleFluidB.d)/2,
      h=(vleFluidA.h + vleFluidB.h)/2,
      p=(vleFluidA.p + vleFluidA.p)/2,
      s=(vleFluidA.s + vleFluidB.s)/2,
      T=(vleFluidA.T + vleFluidB.T)/2,
      cp=(vleFluidA.cp + vleFluidB.cp)/2,
      q=(vleFluidA.q + vleFluidB.q)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(vleFluidA.transp.Pr + vleFluidB.transp.Pr)/2,
        lambda=(vleFluidA.transp.lambda + vleFluidA.transp.lambda)/2,
        eta=(vleFluidA.transp.eta + vleFluidB.transp.eta)/2,
        sigma=(vleFluidA.transp.sigma + vleFluidB.transp.sigma)/2),
      VLE=vleFluidA.VLE,
      VLETransp=vleFluidA.VLETransp,
      crit=vleFluidA.crit) if
    calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Calculation of fluid property record if required for calculation of
    mass transfer coefficient";

equation
  //
  // Momentum balance
  //
  dp = vlePortA.p - vlePortB.p
    "Pressure drop dp must be calculated in model derived from partial model";

  //
  // Energy balance
  //
  vlePortA.h_outflow = inStream(vlePortB.h_outflow)
    "No change of energy";
  vlePortB.h_outflow = inStream(vlePortA.h_outflow)
    "No change of energy";

  //
  // Mass balance
  //
  0 = vlePortA.m_flow + vlePortB.m_flow
    "No change of mass";

  vlePortA.xi_outflow = inStream(vlePortB.xi_outflow)
    "No change of transported substandes";
  vlePortB.xi_outflow = inStream(vlePortA.xi_outflow)
    "No change of transported substandes";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer;

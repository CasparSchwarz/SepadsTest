within TransHeat.WillBeRemoved.C_old.MassTransfers.BaseClasses;
partial model partialSingleMassTransferVLE
  "Base model for all mass transfer models using pure VLE media models"
  extends partialSingleMassTransfer;

  //
  // Definition of parameters
  //
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  //
  // Definition of media models
  //
public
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

  TILMedia.VLEFluid_ph vleFluidA_instream(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final p=vlePortA.p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortA.xi_outflow),
    final h=inStream(vlePortA.h_outflow)) if
       calc_temperaturesInternally and not is_pressureFlapValve
    "Instreaming fluid properties at port A"
    annotation (Placement(transformation(extent={{-70,20},{-50,40}},
                                                                   rotation=0)));

  TILMedia.VLEFluid_ph vleFluidB_instream(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final p=vlePortB.p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortB.xi_outflow),
    final h=inStream(vlePortB.h_outflow)) if
       (calc_temperaturesInternally and not is_pressureFlapValve) or
       calc_temperaturesInternally_B
    "Instreaming fluid properties at port B"
    annotation (Placement(transformation(extent={{50,20},{70,40}}, rotation=0)));

  //
  // Definition of connectors
  //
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
  // Definition of inner variables
  //
  inner TILMedia.Internals.PropertyRecord properties=
    TILMedia.Internals.PropertyRecord(
      d=(vleFluidA.d + vleFluidB.d)/2,
      h=(vleFluidA.h + vleFluidB.h)/2,
      p=(vleFluidA.p + vleFluidB.p)/2,
      s=(vleFluidA.s + vleFluidB.s)/2,
      T=(vleFluidA.T + vleFluidB.T)/2,
      cp=(vleFluidA.cp + vleFluidB.cp)/2,
      q=(vleFluidA.q + vleFluidB.q)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(vleFluidA.transp.Pr + vleFluidB.transp.Pr)/2,
        lambda=(vleFluidA.transp.lambda + vleFluidB.transp.lambda)/2,
        eta=(vleFluidA.transp.eta + vleFluidB.transp.eta)/2,
        sigma=(vleFluidA.transp.sigma + vleFluidB.transp.sigma)/2),
      VLE=vleFluidA.VLE,
      VLETransp=vleFluidA.VLETransp,
      crit=vleFluidA.crit) if
    calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Calculation of actual fluid property record if required for calculation of
    mass transfer coefficient: Average properties!";

  //
  // Definition of connectors for conditional removed models / variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput T_A_calc(final unit="K")=
    vleFluidA_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port A calculated internally";
  Modelica.Blocks.Interfaces.RealInput T_B_calc(final unit="K")=
    vleFluidB_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port B calculated internally";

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
  // Determine mass flow
  //
  vlePortA.m_flow = if noEvent(open > 0.5) then
    massTransfer.beta*drivingForce else 0
    "Mass flow depends on status of driving force (i.e., open or closed)";

  //
  // Connections
  //
  connect(T_A_internal, T_A_calc);
  connect(T_B_internal, T_B_calc);

end partialSingleMassTransferVLE;

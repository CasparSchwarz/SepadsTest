within TransHeat.WillBeRemoved.C_old.MassTransfers.BaseClasses;
partial model partialBinaryMassTransferVLE
  "Base model for all mass transfer models using binary VLE media models"
  extends partialBinaryMassTransfer;

  //
  // Definition of parameters
  //
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType1 = sim.vleFluidType1
    "VLE type of component 1"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType2 = sim.vleFluidType1
    "VLE type of component 2"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

protected
  final parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components]
    vleTypes = {vleType1, vleType2}
    "VLE types of components";

  //
  // Definition of media models
  //
public
  TILMedia.VLEFluid_ph vleFluidA_comp1(
    final vleFluidType=vleType1,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortA[1].h_outflow)),
    final p=vlePortA[1].p,
    final xi=noEvent(actualStream(vlePortA[1].xi_outflow))) if
       calculate_FluidProperties or massTransfer_comp1.calculate_FluidProperties
    "Fluid properties of component 1 at port A"
    annotation (Placement(transformation(extent={{-100,20},{-80,40}}, rotation=0)));
  TILMedia.VLEFluid_ph vleFluidA_comp2(
    final vleFluidType=vleType2,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortA[2].h_outflow)),
    final p=vlePortA[2].p,
    final xi=noEvent(actualStream(vlePortA[2].xi_outflow))) if
       calculate_FluidProperties or massTransfer_comp2.calculate_FluidProperties
    "Fluid properties of component 2 at port A"
    annotation (Placement(transformation(extent={{-100,-40},{-80,-20}},
                                                                      rotation=0)));

  TILMedia.VLEFluid_ph vleFluidB_comp1(
    final vleFluidType=vleType1,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortB[1].h_outflow)),
    final p=vlePortB[1].p,
    final xi=noEvent(actualStream(vlePortB[1].xi_outflow))) if
       calculate_FluidProperties or massTransfer_comp1.calculate_FluidProperties
    "Fluid properties of component 1 at port B"
    annotation (Placement(transformation(extent={{80,20},{100,40}}, rotation=0)));
  TILMedia.VLEFluid_ph vleFluidB_comp2(
    final vleFluidType=vleType2,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(vlePortB[2].h_outflow)),
    final p=vlePortB[2].p,
    final xi=noEvent(actualStream(vlePortB[2].xi_outflow))) if
       calculate_FluidProperties or massTransfer_comp2.calculate_FluidProperties
    "Fluid properties of component 2 at port B"
    annotation (Placement(transformation(extent={{80,-40},{100,-20}},
                                                                    rotation=0)));

  TILMedia.VLEFluid_ph vleFluidA_comp1_instream(
    final vleFluidType=vleType1,
    final computeTransportProperties=false,
    final p=vlePortA[1].p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortA[1].xi_outflow),
    final h=inStream(vlePortA[1].h_outflow)) if
       calc_temperaturesInternally and not is_pressureFlapValve
    "Instreaming fluid properties of component 1 at port A"
    annotation (Placement(transformation(extent={{-70,20},{-50,40}},
                                                                   rotation=0)));
  TILMedia.VLEFluid_ph vleFluidA_comp2_instream(
    final vleFluidType=vleType2,
    final computeTransportProperties=false,
    final p=vlePortA[2].p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortA[2].xi_outflow),
    final h=inStream(vlePortA[2].h_outflow)) if
       calc_temperaturesInternally and not is_pressureFlapValve
    "Instreaming fluid properties of component 2 at port A"
    annotation (Placement(transformation(extent={{-70,-40},{-50,-20}},
                                                                   rotation=0)));

  TILMedia.VLEFluid_ph vleFluidB_comp1_instream(
    final vleFluidType=vleType1,
    final computeTransportProperties=false,
    final p=vlePortB[1].p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortB[1].xi_outflow),
    final h=inStream(vlePortB[1].h_outflow)) if
       (calc_temperaturesInternally and not is_pressureFlapValve) or
       calc_temperaturesInternally_B
    "Instreaming fluid properties of component 1 at port B"
    annotation (Placement(transformation(extent={{50,20},{70,40}}, rotation=0)));
  TILMedia.VLEFluid_ph vleFluidB_comp2_instream(
    final vleFluidType=vleType2,
    final computeTransportProperties=false,
    final p=vlePortB[2].p,
    final computeSurfaceTension=false,
    final xi=inStream(vlePortB[2].xi_outflow),
    final h=inStream(vlePortB[2].h_outflow)) if
       (calc_temperaturesInternally and not is_pressureFlapValve) or
       calc_temperaturesInternally_B
    "Instreaming fluid properties of component 2 at port B"
    annotation (Placement(transformation(extent={{50,-40},{70,-20}},
                                                                   rotation=0)));

  //
  // Definition of connectors
  //
  TIL.Connectors.VLEFluidPort[no_components] vlePortA(
    final vleFluidType=vleTypes,
    each final h_limit=-1e6,
    m_flow(final start=m_flowInitial),
    p(start=pInitial))
    "VLE port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.VLEFluidPort[no_components] vlePortB(
    final vleFluidType=vleTypes,
    each final h_limit=-1e6,
    m_flow(final start=-1.*m_flowInitial),
    p(start=pInitial))
    "VLE port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

  //
  // Definition of (inner) variables
  //
  inner TILMedia.Internals.PropertyRecord properties_comp1=
    TILMedia.Internals.PropertyRecord(
      d=(vleFluidA_comp1.d + vleFluidB_comp1.d)/2,
      h=(vleFluidA_comp1.h + vleFluidB_comp1.h)/2,
      p=(vleFluidA_comp1.p + vleFluidB_comp1.p)/2,
      s=(vleFluidA_comp1.s + vleFluidB_comp1.s)/2,
      T=(vleFluidA_comp1.T + vleFluidB_comp1.T)/2,
      cp=(vleFluidA_comp1.cp + vleFluidB_comp1.cp)/2,
      q=(vleFluidA_comp1.q + vleFluidB_comp1.q)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(vleFluidA_comp1.transp.Pr + vleFluidB_comp1.transp.Pr)/2,
        lambda=(vleFluidA_comp1.transp.lambda + vleFluidB_comp1.transp.lambda)/2,
        eta=(vleFluidA_comp1.transp.eta + vleFluidB_comp1.transp.eta)/2,
        sigma=(vleFluidA_comp1.transp.sigma + vleFluidB_comp1.transp.sigma)/2),
      VLE=vleFluidA_comp1.VLE,
      VLETransp=vleFluidA_comp1.VLETransp,
      crit=vleFluidA_comp1.crit) if
    calculate_FluidProperties or massTransfer_comp1.calculate_FluidProperties
    "Calculation of actual fluid property record if required for calculation of
    mass transfer coefficient: Average properties of component 1!";

  inner TILMedia.Internals.PropertyRecord properties_comp2=
    TILMedia.Internals.PropertyRecord(
      d=(vleFluidA_comp2.d + vleFluidB_comp2.d)/2,
      h=(vleFluidA_comp2.h + vleFluidB_comp2.h)/2,
      p=(vleFluidA_comp2.p + vleFluidB_comp2.p)/2,
      s=(vleFluidA_comp2.s + vleFluidB_comp2.s)/2,
      T=(vleFluidA_comp2.T + vleFluidB_comp2.T)/2,
      cp=(vleFluidA_comp2.cp + vleFluidB_comp2.cp)/2,
      q=(vleFluidA_comp2.q + vleFluidB_comp2.q)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(vleFluidA_comp2.transp.Pr + vleFluidB_comp2.transp.Pr)/2,
        lambda=(vleFluidA_comp2.transp.lambda + vleFluidB_comp2.transp.lambda)/2,
        eta=(vleFluidA_comp2.transp.eta + vleFluidB_comp2.transp.eta)/2,
        sigma=(vleFluidA_comp2.transp.sigma + vleFluidB_comp2.transp.sigma)/2),
      VLE=vleFluidA_comp2.VLE,
      VLETransp=vleFluidA_comp2.VLETransp,
      crit=vleFluidA_comp2.crit) if
    calculate_FluidProperties or massTransfer_comp2.calculate_FluidProperties
    "Calculation of actual fluid property record if required for calculation of
    mass transfer coefficient: Average properties of component 1!";

  //
  // Definition of connectors for conditional removed models / variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput T_A_calc(final unit="K")=
    vleFluidA_comp1_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port A calculated internally: All components have the same temperature";
  Modelica.Blocks.Interfaces.RealInput T_B_calc(final unit="K")=
    vleFluidB_comp1_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port B calculated internally All components have the same temperature";

equation
  //
  // Momentum balances
  //
  dp = vlePortA.p - vlePortB.p
    "Pressure drops dp must be calculated in model derived from partial model";
  dp_total = sum(vlePortA.p) - sum(vlePortB.p)
    "Total pressure drop: Required for flap valve";

  //
  // Energy balances
  //
  for i in 1:no_components loop
    vlePortA[i].h_outflow = inStream(vlePortB[i].h_outflow)
      "No change of energy";
    vlePortB[i].h_outflow = inStream(vlePortA[i].h_outflow)
      "No change of energy";
  end for;

  //
  // Mass balances
  //
  for i in 1:no_components loop
    0 = vlePortA[i].m_flow + vlePortB[i].m_flow
      "No change of mass";

    vlePortA[i].xi_outflow = inStream(vlePortB[i].xi_outflow)
      "No change of transported substandes";
    vlePortB[i].xi_outflow = inStream(vlePortA[i].xi_outflow)
      "No change of transported substandes";
  end for;

  //
  // Determine mass flows
  //
  vlePortA[1].m_flow = if noEvent(open[1] > 0.5) then
    massTransfer_comp1.beta*drivingForce[1] else 0
    "Mass flow depends on status of driving force (i.e., open or closed)";
  vlePortA[2].m_flow = if noEvent(open[2] > 0.5) then
    massTransfer_comp2.beta*drivingForce[2] else 0
    "Mass flow depends on status of driving force (i.e., open or closed)";

  //
  // Connections
  //
  connect(T_A_internal, T_A_calc);
  connect(T_B_internal, T_B_calc);
end partialBinaryMassTransferVLE;

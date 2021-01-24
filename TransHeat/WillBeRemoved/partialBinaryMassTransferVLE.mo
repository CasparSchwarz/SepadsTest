within TransHeat.WillBeRemoved;
partial model partialBinaryMassTransferVLE
  "Base model for all mass transfer models using binary VLE media models"
  extends Components.MassTransfers.BaseClasses.partialBinaryMassTransfer;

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
  // Connections
  //
  connect(T_B_internal, T_B_calc);
end partialBinaryMassTransferVLE;

within TransHeat.WillBeRemoved;
partial model partialSingleMassTransferVLE
  "Base model for all mass transfer models using pure VLE media models"
  extends Components.MassTransfers.BaseClasses.partialSingleMassTransfer;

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

end partialSingleMassTransferVLE;

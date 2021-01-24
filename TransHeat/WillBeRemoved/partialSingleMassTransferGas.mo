within TransHeat.WillBeRemoved;
partial model partialSingleMassTransferGas
  "Base model for all mass transfer models using pure gas media models"
  extends Components.MassTransfers.BaseClasses.partialSingleMassTransfer;

  //
  // Definition of parameters
  //
  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.gasType1 "Gas 1 as defined in SIM",
               choice = sim.gasType2 "Gas 2 as defined in SIM",
               choice = sim.gasType3 "Gas 3 as defined in SIM"));

  //
  // Definition of media models
  //
public
  TILMedia.Gas_ph gasA(
    final gasType=gasType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(gasPortA.h_outflow)),
    final p=gasPortA.p,
    final xi=noEvent(actualStream(gasPortA.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Fluid properties at port A"
    annotation (Placement(transformation(extent={{-100,20},{-80,40}}, rotation=0)));

  TILMedia.Gas_ph gasB(
    final gasType=gasType,
    final computeTransportProperties=true,
    final h=noEvent(actualStream(gasPortB.h_outflow)),
    final p=gasPortB.p,
    final xi=noEvent(actualStream(gasPortB.xi_outflow))) if
       calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Fluid properties at port B"
    annotation (Placement(transformation(extent={{80,20},{100,40}}, rotation=0)));

  TILMedia.Gas_ph gasA_instream(
    final gasType=gasType,
    final computeTransportProperties=false,
    final p=gasPortA.p,
    final xi=inStream(gasPortA.xi_outflow),
    final h=inStream(gasPortA.h_outflow)) if
       calc_temperaturesInternally and not is_pressureFlapValve
    "Instreaming fluid properties at port A"
    annotation (Placement(transformation(extent={{-70,20},{-50,40}},
                                                                   rotation=0)));

  TILMedia.Gas_ph gasB_instream(
    final gasType=gasType,
    final computeTransportProperties=false,
    final p=gasPortB.p,
    final xi=inStream(gasPortB.xi_outflow),
    final h=inStream(gasPortB.h_outflow)) if
       (calc_temperaturesInternally and not is_pressureFlapValve) or
       calc_temperaturesInternally_B
    "Instreaming fluid properties at port B"
    annotation (Placement(transformation(extent={{50,20},{70,40}}, rotation=0)));

  //
  // Definition of connectors
  //
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType,
    m_flow(final start=m_flowInitial),
    p(start=pInitial))
    "VLE port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType,
    m_flow(final start=-m_flowInitial),
    p(start=pInitial))
    "VLE port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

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
    calculate_FluidProperties or massTransfer.calculate_FluidProperties
    "Calculation of actual fluid property record if required for calculation of
    mass transfer coefficient: Average properties!";

  //
  // Definition of connectors for conditional removed models / variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput T_A_calc(final unit="K")=
    gasA_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port A calculated internally";
  Modelica.Blocks.Interfaces.RealInput T_B_calc(final unit="K")=
    gasB_instream.T if not is_pressureFlapValve and
    calc_temperaturesInternally
    "Temperature at port B calculated internally";

equation
  //
  // Momentum balance
  //
  dp = gasPortA.p - gasPortB.p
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
  // Determine mass flow
  //
  gasPortA.m_flow = if noEvent(open > 0.5) then
    massTransfer.beta*drivingForce else 0
    "Mass flow depends on status of driving force (i.e., open or closed)";

  //
  // Connections
  //
  connect(T_A_internal, T_A_calc);
  connect(T_B_internal, T_B_calc);

end partialSingleMassTransferGas;

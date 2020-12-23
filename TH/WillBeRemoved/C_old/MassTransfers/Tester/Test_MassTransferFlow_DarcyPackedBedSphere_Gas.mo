within TransHeat.WillBeRemoved.C_old.MassTransfers.Tester;
model Test_MassTransferFlow_DarcyPackedBedSphere_Gas
  "Tester for flow mass transfer model using Darcy's spherical packed bed approach for the  mass transfer coefficient"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
public
  MassTransfers.MassTransferFlow_Gas massTransferFlow(
    is_flapValve=true,
    is_flowAB=false,
    is_pressureFlapValve=false,
    is_temperature_AB=false,
    calc_temperaturesInternally=true,
    redeclare model MassTransfer_dp = MassTransferPhenomena.dp_DarcyPorousMedia
        (k=0.5, thickness=0.32)) "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,-8},{10,12}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression temperature(y=303.15 + 75*time/500)
    "Input for temperature"
    annotation (Placement(transformation(extent={{80,-10},{60,10}})));
  Modelica.Blocks.Sources.Sine sine(
    offset=1800,
    freqHz=1/100,
    amplitude=300)
    "Inputsignal for pressure at port A"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));

  TIL.GasComponents.Boundaries.Boundary vleBoundaryInlet1(
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    boundaryType="p",
    use_pressureInput=true,
    use_massFlowRateInput=false,
    streamVariablesInputType="T",
    TFixed=308.15)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,-8},{-36,12}})));
  TIL.GasComponents.Boundaries.Boundary vleBoundaryOutlet1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1900,
    hFixed=2.8e6,
    streamVariablesInputType="T",
    use_specificEnthalpyInput=false,
    use_temperatureInput=true)
    "Outlet conditions"
    annotation (Placement(transformation(extent={{44,-8},{36,12}})));

equation
  //
  // Connections
  //

  connect(sine.y, vleBoundaryInlet1.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,8},{-44,8}},   color={0,0,127}));
  connect(vleBoundaryInlet1.port, massTransferFlow.gasPortA) annotation (Line(
      points={{-40,2},{-10,2}},
      color={255,153,0},
      thickness=0.5));
  connect(massTransferFlow.gasPortB, vleBoundaryOutlet1.port) annotation (Line(
      points={{10,2},{40,2}},
      color={255,153,0},
      thickness=0.5));
  connect(temperature.y, vleBoundaryOutlet1.T_in)
    annotation (Line(points={{59,0},{50,0},{50,-4},{44,-4}}, color={0,0,127}));
  annotation (experiment(StopTime=500));
end Test_MassTransferFlow_DarcyPackedBedSphere_Gas;

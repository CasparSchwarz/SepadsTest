within TransHeat.Components.HeatExchangers.EvaporatorCondenser.Tester;
model Test_VariableDisrectisation_BinaryFluid_GE
  "Tester using only secondary circuit of heat exchanger"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  EvaporatorCondenser.VariableDisrectisation_BinaryFluid_GE
    evaporator(
    nCells_wall=10,
    nCells_liquid=10,
    TInitial_wallCell1=288.15,
    TInitial_wallCellN=288.15,
    TInitial_liquidCell1=288.15,
    TInitial_liquidCellN=288.15,
    evpConGeometry(length=3),
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Copper,
    redeclare model VLESideHeatTransferModel =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
         constantAlphaA=250),
    redeclare model TubeSideHeatTransferModel =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate,
    redeclare model HeatTransferModel_NS =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare model HeatTransferModel_WE =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=1e12),
    volumeVLE(displayUnit="l"),
    p_guess(displayUnit="kPa")) "Evaporator model"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.Step stepTemperature(
    height=30,
    offset=283.15,
    startTime=500) "Inlet temperature of evaporator"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet(
     m_flowFixed=-0.001,
    liquidType=sim.liquidType1,
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    use_temperatureInput=true,
    TFixed=283.15) "Boundary for heat exchanger inlet"
    annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet(boundaryType="p",
      liquidType=sim.liquidType1) "Boundary for heat exchanger outlet"
    annotation (Placement(transformation(extent={{36,-10},{44,10}})));

equation
  //
  // Connections
  //
  connect(boundary_inlet.port, evaporator.portA) annotation (Line(
      points={{-40,0},{-10,0}},
      color={0,170,238},
      thickness=0.5));
  connect(evaporator.portB, boundary_outlet.port) annotation (Line(
      points={{10,0},{40,0}},
      color={0,170,238},
      thickness=0.5));

  connect(stepTemperature.y, boundary_inlet.T_in) annotation (Line(points={{-59,
          0},{-52,0},{-52,-2},{-44,-2}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_VariableDisrectisation_BinaryFluid_GE;

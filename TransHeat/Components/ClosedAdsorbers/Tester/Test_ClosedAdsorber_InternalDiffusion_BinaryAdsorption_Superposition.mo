within TransHeat.Components.ClosedAdsorbers.Tester;
model Test_ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition
  "Test for closed adsorber with internal diffusion model of binary mixture"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  TILMedia.VLEFluid_dT evap_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=evap_comp1.VLE.d_v,
    T=283.15) "Fluid properties of component 1 at evaporator"
    annotation (Placement(transformation(extent={{-80,-80},{-60,-60}})));
  TILMedia.VLEFluid_dT evap_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=evap_comp2.VLE.d_v,
    T=283.15) "Fluid properties of component 2 at evaporator"
    annotation (Placement(transformation(extent={{60,-80},{80,-60}})));


  TILMedia.VLEFluid_dT cond_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=cond_comp1.VLE.d_l,
    T=303.15) "Fluid properties of component 1 at condenser"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  TILMedia.VLEFluid_dT cond_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=cond_comp2.VLE.d_l,
    T=303.15) "Fluid properties of component 2 at condenser"
    annotation (Placement(transformation(extent={{60,60},{80,80}})));

  ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition
    closedAdsorber(
    adsorberGeometry(length_hx=7),
    nCells_sorbent=1,
    nCells_wall=20,
    nCells_liquid=20,
    TInitial_wallCell1=303.15,
    TInitial_wallCellN=303.15,
    TInitial_liquidCell1=303.15,
    TInitial_liquidCellN=303.15,
    liquidType=sim.liquidType1,
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Copper,
    redeclare model WorkingPairHeatTransfer =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=150),
    redeclare model WallHeatTransferModel_NS =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare model WallHeatTransferModel_WE =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12),
    redeclare model TubeSideHeatTransferModel =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate,
    TInitial=303.15,
    xInitial={0.05,0.05},
    vleType1=sim.vleFluidType1,
    vleType2=sim.vleFluidType2,
    redeclare model WorkingPair_comp1 =
        WillBeRemovedSoon.Media_RS.H2O_Silicagel123_Schawe (
                                                   type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare model WorkingPair_comp2 =
        WillBeRemovedSoon.Media_RS.EtOH_Silicagel_LambertEtAl (
                                                      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare model WorkingPair_diffusion_comp1 =
        WillBeRemovedSoon.Media_RS.H2O_Silicagel123_Schawe (
                                                   calculate_caloric_properties=
           false),
    redeclare model WorkingPair_diffusion_comp2 =
        WillBeRemovedSoon.Media_RS.EtOH_Silicagel_LambertEtAl (
          calculate_caloric_properties=false)) "Closed adsorber model"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

protected
  Connectors.Converter.BinaryVLEToVLEPorts condenserConverter
    "Port converter at condenser" annotation (Placement(transformation(
        extent={{-5,-6},{5,6}},
        rotation=90,
        origin={0,29})));
  Connectors.Converter.BinaryVLEToVLEPorts condenserConverter1
    "Port converter at condenser" annotation (Placement(transformation(
        extent={{5,-6},{-5,6}},
        rotation=90,
        origin={0,-29})));

  Modelica.Blocks.Sources.RealExpression specificEnthalpyEvaporator_comp1(y=
        evap_comp1.h) "Specific enthalpy of component 1 at evaporator"
    annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=270,
        origin={-30,-70})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyEvaporator_comp2(y=
        evap_comp2.h) "Specific enthalpy of component 2 at evaporator"
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={30,-70})));

  Modelica.Blocks.Sources.RealExpression PressureEvaporator_comp1(y=evap_comp1.p)
    "Pressure of component 1 at evaporator" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={-16,-70})));
  Modelica.Blocks.Sources.RealExpression PressureEvaporator_comp2(y=evap_comp2.p)
    "Pressure of component 2 at evaporator" annotation (Placement(
        transformation(
        extent={{10,10},{-10,-10}},
        rotation=270,
        origin={16,-70})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryEvaporator_comp1(
    vleFluidType=sim.vleFluidType1,
    use_specificEnthalpyInput=true,
    boundaryType="p",
    use_pressureInput=true)
                  "Conditions at evaporator of component 1" annotation (
      Placement(transformation(
        extent={{-4,10},{4,-10}},
        rotation=90,
        origin={-20,-40})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryEvaporator_comp2(
    vleFluidType=sim.vleFluidType2,
    use_specificEnthalpyInput=true,
    boundaryType="p",
    use_pressureInput=true)
                  "Conditions at evaporator of component 2" annotation (
      Placement(transformation(
        extent={{-4,-10},{4,10}},
        rotation=90,
        origin={20,-40})));

  Modelica.Blocks.Sources.RealExpression specificEnthalpyCondenser_comp1(y=
        cond_comp1.h) "Specific enthalpy of component 1 at condenser"
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-30,70})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyCondenser_comp2(y=
        cond_comp2.h) "Specific enthalpy of component 2 at condenser"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,70})));

  Modelica.Blocks.Sources.RealExpression PressureCondenser_comp1(y=cond_comp1.p)
    "Pressure of component 1 at condenser" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-16,70})));
  Modelica.Blocks.Sources.RealExpression PressureCondenser_comp2(y=cond_comp2.p)
    "Pressure of component 2 at condenser" annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={16,70})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryCondenser_comp1(
    vleFluidType=sim.vleFluidType1,
    use_specificEnthalpyInput=true,
    boundaryType="p",
    use_pressureInput=true)
            "Conditions at condenser of component 1" annotation (
      Placement(transformation(
        extent={{4,10},{-4,-10}},
        rotation=90,
        origin={-20,40})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryCondenser_comp2(
    vleFluidType=sim.vleFluidType2,
    use_specificEnthalpyInput=true,
    boundaryType="p",
    use_pressureInput=true)
            "Conditions at condenser of component 2" annotation (
      Placement(transformation(
        extent={{4,-10},{-4,10}},
        rotation=90,
        origin={20,40})));

  Modelica.Blocks.Sources.Step step(
    height=60,
    offset=273.15 + 30,
    startTime=10000) "Inlet temperature of adsorber"
    annotation (Placement(transformation(extent={{80,-30},{60,-10}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryA1(
    boundaryType="V_flow",
    m_flowFixed=-0.1,
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    use_temperatureInput=true,
    TFixed=303.15)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryB1(boundaryType="p",
      pFixed=1000000)
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{44,30},{36,10}})));


equation
  //
  // Connections
  //
  connect(PressureEvaporator_comp2.y, vleBoundaryEvaporator_comp2.p_in)
    annotation (Line(points={{16,-59},{16,-54},{14,-54},{14,-44}}, color={0,0,127}));
  connect(specificEnthalpyEvaporator_comp2.y, vleBoundaryEvaporator_comp2.h_in)
    annotation (Line(points={{30,-59},{30,-54},{22,-54},{22,-44}}, color={0,0,127}));
  connect(PressureEvaporator_comp1.y, vleBoundaryEvaporator_comp1.p_in)
    annotation (Line(points={{-16,-59},{-16,-54},{-14,-54},{-14,-44}}, color={0,
          0,127}));
  connect(specificEnthalpyEvaporator_comp1.y, vleBoundaryEvaporator_comp1.h_in)
    annotation (Line(points={{-30,-59},{-30,-54},{-22,-54},{-22,-44}}, color={0,
          0,127}));
  connect(PressureCondenser_comp1.y, vleBoundaryCondenser_comp1.p_in)
    annotation (Line(points={{-16,59},{-16,50},{-14,50},{-14,44}}, color={0,0,127}));
  connect(PressureCondenser_comp2.y, vleBoundaryCondenser_comp2.p_in)
    annotation (Line(points={{16,59},{16,50},{14,50},{14,44}}, color={0,0,127}));
  connect(specificEnthalpyCondenser_comp1.y, vleBoundaryCondenser_comp1.h_in)
    annotation (Line(points={{-30,59},{-30,50},{-22,50},{-22,44}}, color={0,0,127}));
  connect(specificEnthalpyCondenser_comp2.y, vleBoundaryCondenser_comp2.h_in)
    annotation (Line(points={{30,59},{30,50},{22,50},{22,44}}, color={0,0,127}));
  connect(liquidBoundaryA1.port, closedAdsorber.liquidPortA) annotation (Line(
      points={{40,-20},{30,-20},{30,-8},{20,-8}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryB1.port, closedAdsorber.liquidPortB) annotation (Line(
      points={{40,20},{30,20},{30,8},{20,8}},
      color={0,170,238},
      thickness=0.5));
  connect(closedAdsorber.vlePortA, condenserConverter.binaryVLEPorts)
    annotation (Line(
      points={{0,20},{0,24}},
      color={0,140,72},
      thickness=0.5));
  connect(vleBoundaryCondenser_comp1.port, condenserConverter.VLEPorts[1])
    annotation (Line(
      points={{-20,40},{-20,34},{0,34}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryCondenser_comp2.port, condenserConverter.VLEPorts[2])
    annotation (Line(
      points={{20,40},{20,34},{0,34}},
      color={153,204,0},
      thickness=0.5));
  connect(closedAdsorber.vlePortB, condenserConverter1.binaryVLEPorts)
    annotation (Line(
      points={{0,-20},{0,-24}},
      color={0,140,72},
      thickness=0.5));
  connect(vleBoundaryEvaporator_comp1.port, condenserConverter1.VLEPorts[1])
    annotation (Line(
      points={{-20,-40},{-20,-34},{0,-34}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryEvaporator_comp2.port, condenserConverter1.VLEPorts[2])
    annotation (Line(
      points={{20,-40},{20,-34},{0,-34}},
      color={153,204,0},
      thickness=0.5));
  connect(liquidBoundaryA1.T_in, step.y) annotation (Line(points={{44,-22},{52,-22},
          {52,-20},{59,-20}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=20000));
end Test_ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition;

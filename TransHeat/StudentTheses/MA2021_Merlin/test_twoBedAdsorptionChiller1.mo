within TransHeat.StudentTheses.MA2021_Merlin;
model test_twoBedAdsorptionChiller1
  "Model to test two-bed adsorption chiller model"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Applications.AdsorptionChiller.ModelicaMediaLibrary.TwoBedAdsorptionChiller adsorptionChiller(
    evaporatorGeometry(length=7),
    condenserGeometry(length=6),
    adsorberGeometry(length_hx=10),
    is_flapValve=true) "Model of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  //
  // Definition of boundaries
  //
  Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump simplePump(
      m_flow_fixed=0.16)
    annotation (Placement(transformation(extent={{-56,34},{-44,46}})));
  Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump simplePump1(
      m_flow_fixed=0.16)
    annotation (Placement(transformation(extent={{-56,-16},{-44,-4}})));
  Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump simplePump2(
      m_flow_fixed=0.16)
    annotation (Placement(transformation(extent={{-56,-46},{-44,-34}})));
  Components.Machines.Pumps.ModelicaMediaLibrary.SimplePump simplePump3(
      m_flow_fixed=0.16) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=180,
        origin={50,-10})));
  Components.HeatExchangers.Recooler.ModelicaMediaLibrary.DryCooler dryCooler(
    T_air_in=308.15,
    scaleFactor=0.25,
    flowDirection=1)
    annotation (Placement(transformation(extent={{54,60},{74,68}})));
  Modelica.Blocks.Sources.RealExpression realExpression(y=noEvent(actualStream(
        condenserOutlet.port.h_outflow)))
    annotation (Placement(transformation(extent={{-102,24},{-82,44}})));
  Modelica.Blocks.Sources.RealExpression realExpression1(y=1)
    annotation (Placement(transformation(extent={{52,26},{72,46}})));
protected
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberInlet_bed1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=1000000,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,-20},{-50,0}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberOutlet_bed1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,0},{-50,20}})));
  Modelica.Blocks.Sources.Pulse temperatureInput_bed1(
    amplitude=-60,
    period=1000,
    offset=273.15 + 90) "Temperature input for adsorber heat exchanger"
    annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary evaporatorInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=100000,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=278.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for evaporator"
    annotation (Placement(transformation(extent={{-70,-50},{-50,-30}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary evaporatorOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for evaporator"
    annotation (Placement(transformation(extent={{50,-50},{70,-30}})));
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary condenserInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    use_hInput=true,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=303.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for condenser"
    annotation (Placement(transformation(extent={{-70,30},{-50,50}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary condenserOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for condenser"
    annotation (Placement(transformation(extent={{84,54},{104,74}})));

  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberOutlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,0},{50,20}})));
protected
  Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary adsorberInlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=1000000,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,-20},{50,0}})));

  Modelica.Blocks.Sources.Pulse temperatureInput_bed2(
    amplitude=60,
    period=1000,
    offset=273.15 + 30) "Temperature input for adsorber heat exchanger"
    annotation (Placement(transformation(extent={{100,-18},{80,2}})));

equation
  //
  // Connection of fluid ports
  //
  connect(adsorptionChiller.evaporator_out, evaporatorOutlet.port) annotation (
      Line(
      points={{30,-21},{40,-21},{40,-40},{60,-40}},
      color={28,108,200},
      thickness=1));
  connect(adsorberOutlet_bed1.port, adsorptionChiller.adsorberBedOne_out)
    annotation (Line(
      points={{-60,10},{-40,10},{-40,4.2},{-30,4.2}},
      color={28,108,200},
      thickness=1));
  connect(temperatureInput_bed1.y, adsorberInlet_bed1.T_input) annotation (Line(
        points={{-79,-10},{-70,-10},{-70,-17},{-61.2,-17}}, color={0,0,127}));
  connect(adsorberOutlet_bed2.port, adsorptionChiller.adsorberBedTwo_out)
    annotation (Line(
      points={{60,10},{40,10},{40,4.8},{30,4.8}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed2.T_input, temperatureInput_bed2.y) annotation (Line(
        points={{61.2,-17},{70,-17},{70,-8},{79,-8}}, color={0,0,127}));

  //
  // Annotations
  //
  connect(condenserInlet.port, simplePump.port_a) annotation (Line(
      points={{-60,40},{-56,40}},
      color={28,108,200},
      thickness=1));
  connect(simplePump.port_b, adsorptionChiller.condenser_in) annotation (Line(
      points={{-44.12,40},{-40,40},{-40,21},{-30,21}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed1.port, simplePump1.port_a) annotation (Line(
      points={{-60,-10},{-56,-10}},
      color={28,108,200},
      thickness=1));
  connect(simplePump1.port_b, adsorptionChiller.adsorberBedOne_in) annotation (
      Line(
      points={{-44.12,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
      color={28,108,200},
      thickness=1));
  connect(evaporatorInlet.port, simplePump2.port_a) annotation (Line(
      points={{-60,-40},{-56,-40}},
      color={28,108,200},
      thickness=1));
  connect(simplePump2.port_b, adsorptionChiller.evaporator_in) annotation (Line(
      points={{-44.12,-40},{-40,-40},{-40,-21},{-30,-21}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed2.port, simplePump3.port_a) annotation (Line(
      points={{60,-10},{56,-10}},
      color={28,108,200},
      thickness=1));
  connect(simplePump3.port_b, adsorptionChiller.adsorberBedTwo_in) annotation (
      Line(
      points={{44.12,-10},{40,-10},{40,-3},{30,-3}},
      color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, dryCooler.port_b) annotation (Line(
      points={{94,64},{73.8,64}},
      color={28,108,200},
      thickness=1));
  connect(dryCooler.port_a, adsorptionChiller.condenser_out) annotation (Line(
      points={{54,64},{40,64},{40,21},{30,21}},
      color={28,108,200},
      thickness=1));
  connect(realExpression.y, condenserInlet.h_input) annotation (Line(points={{
          -81,34},{-72,34},{-72,36},{-61.2,36}}, color={0,0,127}));
  connect(realExpression1.y, dryCooler.relativeFanSpeed) annotation (Line(
        points={{73,36},{68,36},{68,58},{64,58}}, color={0,0,127}));
  annotation (experiment(StopTime=10000));
end test_twoBedAdsorptionChiller1;

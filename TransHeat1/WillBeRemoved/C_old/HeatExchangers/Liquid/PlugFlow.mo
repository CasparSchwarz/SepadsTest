within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid;
model PlugFlow "Tube model using plug flow approach"

  //
  // Definition of parameters
  //
  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));
  parameter Boolean startDelay = true
    "= true, if initial delay is used for constant m_flow; otherwise, start from 0"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidInlet=283.15
    "Initial value for liquid temperature at inlet"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidOutlet=303.15
    "Initial value for liquid temperature at outlet"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter String calcPropertiesReference = "staticReference"
    "Calculation of reference properties for plug flow elements"
    annotation(Evaluate=true,
      Dialog(tab="Advanced", group="Calculation approaches"),
      choices(choice="staticReference",
              choice="staticInlet",
              choice="staticInletOutlet",
              choice="dynamicInletOutlet"));
  parameter Modelica.SIunits.Temperature TReference=298.15
    "Reference temperature for calculation of fluid velocity"
    annotation(Dialog(tab="Advanced", group="Calculation approaches"));

  parameter Modelica.SIunits.MassFlowRate m_flow_small = 1e-4
    "Small mass flow rate for regularization of zero flow"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  //
  // Definition of inner parameters
  //
  inner replaceable parameter
    Geometry.TubeGeometry tubeGeometry
    constrainedby Geometry.TubeGeometry
    "Tube geometry"
    annotation(Dialog(tab = "General", group = "Geometry"),
               choicesAllMatching=true);

  //
  // Definition of final parameters
  //
  final parameter Modelica.SIunits.Density dReference(fixed=false)
    "Reference density for calculation of fluid velocity"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  final parameter Modelica.SIunits.SpecificHeatCapacity cpReference(fixed=false)
    "Reference density for calculation of fluid velocity"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{60,20},{80,40}},rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall solid type"
    annotation(Dialog(tab = "SIM", group = "SIM"),
               choicesAllMatching=true);

  replaceable model TubeSideHeatTransferModel =
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartiaPlugFlowHeatTransfer
    "Tube side heat transfer model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaPlugFlow
                         "Liquid heat exchanger plug flow | Constant alpha for each cell"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
                         "Liquid heat exchanger plug flow | Constant alphaA for entire tube"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTatePlugFlow
                         "Liquid heat exchanger plug flow | Sieder-Tate correlation"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SchmidtPlugFlow
                         "Liquid heat exchanger plug flow | Schmidt-Korrelation")));

  replaceable model SorbentSideHeatTransferModel =
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartiaPlugFlowHeatTransfer
    "Sorbent side heat transfer model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model SorbentSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaPlugFlow
                         "Liquid heat exchanger plug flow | Constant alpha for each cell"),
                       choice(redeclare model SorbentSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
                         "Liquid heat exchanger plug flow | Constant alphaA for entire tube"),
                       choice(redeclare model SorbentSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTatePlugFlow
                         "Liquid heat exchanger plug flow | Sieder-Tate correlation"),
                       choice(redeclare model SorbentSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SchmidtPlugFlow
                         "Liquid heat exchanger plug flow | Schmidt-Korrelation")));

  //
  // Instantiation of models
  //
  TILMedia.Solid wallMaterial(
    final T = fluidProperties.T,
    redeclare final model SolidType = WallMaterial)
    "Wall material properties for calculation of wall heat capacity"
    annotation(Placement(transformation(extent={{30,-32},{50,-12}},
                                                                  rotation=0)));
  TubeSideHeatTransferModel tubeSideHeatTransferModel
    "Tube side heat transfer model"
    annotation(Placement(transformation(extent={{-6,-34},{6,-22}},rotation=0)));
  SorbentSideHeatTransferModel sorbentSideHeatTransferModel
    "Sorbent side heat transfer model"
    annotation(Placement(transformation(extent={{-6,-18},{6,-6}}, rotation=0)));

  PlugFlowElements.PlugFlowElement plugFlow(
    final d_hydraulic=tubeGeometry.d_inner,
    final length=tubeGeometry.length,
    final crossSectionalArea=tubeGeometry.innerCrossSectionalArea,
    final liquidType=liquidType,
    final m_flowInitial=m_flowInitial,
    final TInitial_inlet=TInitial_liquidInlet,
    final TInitial_outlet=TInitial_liquidOutlet)
    "Plug flow of fluid: Change of fluid properties due convective transport"
    annotation (Placement(transformation(extent={{-48,-4},{-32,4}})));

  PlugFlowElements.PlugFlowHeatTransfer plugFlowHeatTransfer(
    final R=R,
    final d_hydraulic=tubeGeometry.d_inner,
    final length=tubeGeometry.length,
    final liquidType=liquidType,
    final startDelay=startDelay,
    final m_flowInitial=m_flowInitial,
    final TInitial=TInitial_liquidOutlet,
    final m_flow_small=m_flow_small)
    "Change of fluid properties due to heat transfer"
    annotation (Placement(transformation(extent={{-8,-4},{8,4}})));

  PlugFlowElements.PlugFlowWallVolume plugFlowWallVolume(
    final fluidVolume=fluidVolume,
    final liquidType=liquidType,
    final m_flowInitial=m_flowInitial,
    final TInitial=TInitial_liquidOutlet)
    "Equvivalent liquid volume for wall heat capacity: Thermal inertia due to thermal capacity of wall volume"
    annotation (Placement(transformation(extent={{36,-4},{44,4}})));

  //
  // Definition of media models
  //
  TILMedia.Liquid_ph liquidA(
    final p=portA.p,
    final liquidType=liquidType,
    final computeTransportProperties=
      tubeSideHeatTransferModel.computeTransportProperties,
    final h=inStream(portA.h_outflow),
    final xi=inStream(portA.xi_outflow))
    "Fluid properties streaming into port A"
  annotation (Placement(transformation(extent={{-50,10},{-30,30}},rotation=0)));

  TILMedia.Liquid_ph liquidB(
    final p=portB.p,
    final liquidType=liquidType,
    final computeTransportProperties=
      tubeSideHeatTransferModel.computeTransportProperties,
    final h=portB.h_outflow,
    final xi=portB.xi_outflow) "Fluid properties leaving port B"
    annotation (Placement(transformation(extent={{30,10},{50,30}}, rotation=0)));

  //
  // Definition of connectors
  //
  TIL.Connectors.LiquidPort portA(
    final liquidType = liquidType,
    m_flow(final start = m_flowInitial))
    "Fluid portA"
    annotation(Placement(transformation(extent={{-90,-10},{-70,10}},
               rotation=0),iconTransformation(extent={{-90,-10},{-70,10}})));

  TIL.Connectors.LiquidPort portB(
    final liquidType = liquidType,
    m_flow(final start = -m_flowInitial))
    "Fluid portB"
    annotation(Placement(transformation(extent={{70,-10},{90,10}},rotation=0),
               iconTransformation(extent={{70,-10},{90,10}})));

  TIL.Connectors.HeatPort heatPort
    "Heat port between heat heat exchanger wall and sorbent"
    annotation(Placement(transformation(extent={{-10,10},{10,30}},rotation=0),
               iconTransformation(extent={{-10,10},{10,30}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Volume fluidVolume= tubeGeometry.wallVolume * wallMaterial.d*
    wallMaterial.cp / (fluidPropertiesReference.d*fluidPropertiesReference.cp)
    "Equivalent fluid volume for wall heat capacity";
  Real R(unit="(m.K)/W") = (max(1/tubeSideHeatTransferModel.alphaA, 0) +
    1/sorbentSideHeatTransferModel.alphaA) * tubeGeometry.length
    "Thermal resistance per unit length from fluid to boundary temperature 
     (inner resistance can be neglected by defining negative value)";

  //
  // Definition of inner variables
  //
  inner TILMedia.Internals.PropertyRecord fluidProperties(
    final d = (liquidA.d+liquidB.d)/2,
    final h = (liquidA.h+liquidB.h)/2,
    final p = (liquidA.p+liquidB.p)/2,
    final s = (liquidA.s+liquidB.s)/2,
    final T = (liquidA.T+liquidB.T)/2,
    final cp = (liquidA.cp+liquidB.cp)/2,
    final transp= TILMedia.Internals.TransportPropertyRecord(
      Pr = (liquidA.transp.Pr+liquidB.transp.Pr)/2,
      lambda = (liquidA.transp.lambda+liquidB.transp.lambda)/2,
      eta = (liquidA.transp.eta+liquidB.transp.eta)/2,
      sigma = (liquidA.transp.sigma+liquidB.transp.sigma)/2))
    "Average fluid property record for calculation of heat transfer and pressure drop";

  inner TILMedia.Internals.PropertyRecord fluidPropertiesReference(
    final d = if calcPropertiesReference=="dynamicInletOutlet" then
      fluidProperties.d else dReference,
    final cp = if calcPropertiesReference=="dynamicInletOutlet" then
      fluidProperties.cp else cpReference)
    "Fluid property record for calculation of fluid velocity and equivalent fluid volume";

  inner Modelica.SIunits.MassFlowRate mdotHydraulic(
    start = m_flowInitial / tubeGeometry.nParallelTubes)
    "Hydraulic mass flow rate";

initial equation
  //
  // Calculate reference fluid properties for fluid velocity calculation
  //
  if calcPropertiesReference=="staticInlet" then
    //
    // Properties at heat exchanger inlet
    //
    dReference = liquidA.d;
    cpReference = liquidA.cp;

  elseif calcPropertiesReference=="staticInletOutlet" then
    //
    // Average properties of heat exchanger
    //
     dReference = fluidProperties.d;
     cpReference = fluidProperties.cp;

  else
    //
    // Properties calculated from reference temperature
    //
    dReference = TILMedia.LiquidFunctions.density_Txi(
      liquidType=liquidType,
      T=TReference);
    cpReference = TILMedia.LiquidFunctions.specificIsobaricHeatCapacity_Txi(
      liquidType=liquidType,
      T=TReference);

  end if;

equation
  //
  // Calculation of hydraulic mass flow rate
  //
  mdotHydraulic = portA.m_flow / tubeGeometry.nParallelTubes
    "Since mode is only valid for flow direction A->B, we use mass flow rate at
     port A for hydraulic mass flow calculation";

  //
  // Connection of fluid ports
  //
  connect(portA, plugFlow.portA) annotation (Line(
      points={{-80,0},{-48,0}},
      color={0,170,238},
      thickness=0.5));
  connect(plugFlow.portB, plugFlowHeatTransfer.portA) annotation (Line(
      points={{-32,0},{-8,0}},
      color={0,170,238},
      thickness=0.5));
  connect(plugFlowHeatTransfer.portB, plugFlowWallVolume.portA) annotation (
      Line(
      points={{8,0},{36,0}},
      color={0,170,238},
      thickness=0.5));
  connect(plugFlowWallVolume.portB, portB) annotation (Line(
      points={{44,0},{80,0}},
      color={0,170,238},
      thickness=0.5));

  //
  // Connection of heat ports
  //
  connect(plugFlowHeatTransfer.heatPort, heatPort) annotation (Line(
      points={{0,2},{0,20}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},
            {80,40}}),                                          graphics={
        Rectangle(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,20},{-20,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{20,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-40,0},{40,0}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Open})}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}})));
end PlugFlow;

within TransHeat.Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary.Tester;
model TestEvaporatorCondenser_binaryMixture_GE
  "Example model to check evaporator and condenser model of  a binary mixture based on the GE-approach"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  EvaporatorCondenser_BinaryMixture_GE evaporatorCondenser_BinaryMixture_GE(
    no_cells_liquid=10,
    heatExchangerGeometry(length=7),
    use_casing=true,
    redeclare model HeatTransfer_VLESide =
        HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA (
          constantAlphaA=250),
    redeclare model HeatTransferModel_TubeSide =
        HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate,
    redeclare model PressureDropModel =
        Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.Konakov,
    TInitial_liquidCell_1=288.15,
    TInitial_liquidCell_N=288.15,
    TInitial_wallCell_1=288.15,
    TInitial_wallCell_N=288.15,
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Copper,
    redeclare model CasingMaterial =
        TILMedia.SolidTypes.TILMedia_StainlessSteel,
    z_iInitial_VLE={0.78}) "Model of an evaporator"
    annotation (Placement(transformation(extent={{-10,-4},{10,4}})));

  //
  // Definition of boundaries
  //
protected
  Boundaries.TILMediaLibrary.LiquidBoundary      liquidBoundary_inlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_VFlowInput=false,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=303.15)
    "Inlet of evaporator"
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));

  Boundaries.TILMediaLibrary.LiquidBoundary      liquidBoundary_inlet1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=100000,
    T=363.15)
    "Inlet of evaporator"
    annotation (Placement(transformation(extent={{50,-10},{30,10}})));

  Modelica.Blocks.Sources.Step input_VolumeFlow(
    height=30,
    offset=283.15,
    startTime=500)
    "Input for volume flow rate" annotation (Placement(transformation(
        extent={{4,-4},{-4,4}},
        rotation=180,
        origin={-60,0})), HideResult=true);

equation
  //
  // Connections
  //
  connect(evaporatorCondenser_BinaryMixture_GE.port_a, liquidBoundary_inlet.port)
    annotation (Line(
      points={{-10,0},{-26,0},{-26,0},{-40,0}},
      color={28,108,200},
      thickness=1));
  connect(evaporatorCondenser_BinaryMixture_GE.port_b, liquidBoundary_inlet1.port)
    annotation (Line(
      points={{9.8,0},{40,0}},
      color={28,108,200},
      thickness=1));
  connect(input_VolumeFlow.y, liquidBoundary_inlet.T_input) annotation (Line(
        points={{-55.6,0},{-48,0},{-48,-7},{-41.2,-7}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000), Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end TestEvaporatorCondenser_binaryMixture_GE;

within TransHeat.Components.HeatExchangers.Liquid.TILMediaLibrary;
package VerificationWithTIL
  "Package containing verification models to ensure that new models have physical sound behaiviour"
extends Internals.ClassTypes.ApplicationPackage;

  model verify_liquidHeatExchanger
    "Model to test tube model with equal discretisation"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //

    TIL.LiquidComponents.Tubes.Tube TILTube(
      tubeGeometry(wallThickness=0.001, length=10),
      redeclare model TubeSideHeatTransferModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlphaA
          (constantAlphaA=25),
      redeclare model PressureDropModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.Konakov,
      redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
      wallCellStateType="state center",
      enableHeatPorts=true,
      initLiquid="linearTemperatureDistribution",
      redeclare model WallHeatConductionModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.GeometryBasedConduction,
      nCells=20,
      TInitialWall=303.15,
      TInitialLiquid_Cell1=283.15,
      TInitialLiquid_CellN=283.15)
      "Model of a tube using finite volume approach for balancing"
      annotation (Placement(transformation(extent={{-8,-54},{8,-50}})));

    //
    // Definition of boundaries
    //

    TILMediaLibrary.LiquidHeatExchanger liquidHeatExchanger(
      no_components=1,
      no_cells_liquid=20,
      heatExchangerGeometry(length=10),
      redeclare model HeatTransferModel_TubeSide =
          HeatTransfers.TransportPhenomena.External.LiquidTube.ConstantAlphaA (
            constantAlphaA=25),
      redeclare model HeatTransferModel_NS =
          HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,
      redeclare model HeatTransferModel_WE =
          HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (constantR=
              1e12),
      redeclare model PressureDropModel =
          Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.Konakov,
      pInitial_liquidCell_1=100000,
      TInitial_liquidCell_1=283.15,
      TInitial_liquidCell_N=283.15,
      TInitial_wallCell_1=303.15,
      TInitial_wallCell_N=303.15) "Heat exchanger model"
      annotation (Placement(transformation(extent={{-10,6},{10,14}})));

    Boundaries.TILMediaLibrary.LiquidBoundary inletBoundary(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
      use_mFlowInput=true,
      m_flow=-0.001,
      V_flow=-10/1000/60,
      T=298.15) "Inlet of heat exchanger"
      annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
    Boundaries.TILMediaLibrary.LiquidBoundary outletBoundary(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
      p=101300,
      m_flow=0,
      T=298.15) "Outlet boundary"
      annotation (Placement(transformation(extent={{30,0},{50,20}})));
    Boundaries.Thermal.HeatSource heatSource[20](each boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature,
      each use_TInput=true,
      each T=373.15)
      annotation (Placement(transformation(extent={{-18,26},{2,46}})));
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      use_massFlowRateInput=true,
       m_flowFixed=-0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-60},{44,-40}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2[20](
      each use_temperatureInput=true,
      each Q_flowFixed=-100,
      each boundaryType="T",
      each TFixed=373.15) "Heat source boundary of fluid cell" annotation (
        Placement(transformation(
          extent={{-4,-6},{4,6}},
          rotation=90,
          origin={0,-40})));

    Modelica.Blocks.Sources.Sine input_VolumeFlow(
      amplitude=0.001/2,
      freqHz=1/250,
      offset=-0.001) "Input for volume flow rate"
                                   annotation (Placement(transformation(
          extent={{4,-4},{-4,4}},
          rotation=180,
          origin={-76,-10})),
                            HideResult=true);
    Modelica.Blocks.Sources.Sine input_VolumeFlow1[20](
      each amplitude=50,
      each freqHz=1/250,
      each offset=373.15) "Input for volume flow rate" annotation (Placement(
          transformation(
          extent={{4,-4},{-4,4}},
          rotation=180,
          origin={-50,56})), HideResult=true);
  equation
    //
    // Connections
    //
    connect(boundary_inlet2.port, TILTube.portA) annotation (Line(
        points={{-40,-50},{-24,-50},{-24,-52},{-8,-52}},
        color={0,170,238},
        thickness=0.5));
    connect(TILTube.portB, boundary_outlet2.port) annotation (Line(
        points={{8,-52},{24,-52},{24,-50},{40,-50}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILTube.heatPort) annotation (Line(
        points={{0,-40},{0,-50}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    connect(inletBoundary.port, liquidHeatExchanger.port_a) annotation (Line(
        points={{-40,10},{-10,10}},
        color={28,108,200},
        thickness=1));
    connect(liquidHeatExchanger.port_b, outletBoundary.port) annotation (Line(
        points={{9.8,10},{40,10}},
        color={28,108,200},
        thickness=1));
    connect(heatSource.port, liquidHeatExchanger.heatPort) annotation (Line(
        points={{-8,36},{0,36},{0,14}},
        color={238,46,47},
        thickness=1));
    connect(input_VolumeFlow.y, inletBoundary.m_flow_input) annotation (Line(
          points={{-71.6,-10},{-56,-10},{-56,14},{-41.2,14}}, color={0,0,127}));
    connect(input_VolumeFlow.y, boundary_inlet2.m_flow_in) annotation (Line(
          points={{-71.6,-10},{-58,-10},{-58,-48},{-44,-48}}, color={0,0,127}));
    connect(input_VolumeFlow1.y, heatSource.T_input) annotation (Line(points={{
            -45.6,56},{-28,56},{-28,41.2},{-9,41.2}}, color={0,0,127}));
    connect(input_VolumeFlow1.y, heatBoundary2.T_in) annotation (Line(points={{
            -45.6,56},{-26,56},{-26,-44},{-4,-44}}, color={0,0,127}));
    annotation (experiment(StopTime=1000), Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",   info="<html>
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
  end verify_liquidHeatExchanger;
annotation (Documentation(revisions="<html>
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
end VerificationWithTIL;

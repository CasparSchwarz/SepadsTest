within TransHeat.Components.Cells.TILMediaLibrary.VerificationWithSorpLib;
model verify_condensingGasCell
  "Compare condensing gas celll with model implemented in original SorpLib"
  extends Modelica.Icons.Example;

  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
      TILMedia.GasTypes.TILMedia_MoistAir gasType1)
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  CondensingGasCell gasCell2(xiInitial={0.02})
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));
  SorpLib.Components.Cells.Gas.Gas gas_SL_2(
    redeclare model PressureDropModel =
        SorpLib.Components.Cells.Gas.PressureDropCorrelations.ZeroPressureDrop,
    cellGeometry(
      length=1,
      hydraulicDiameter=0.01,
      flowCrossSection=Modelica.Constants.pi/4*0.01^2,
      psi=1),
    TInitial=306.3434,
    xiInitial={0.02},
    pInitial=100000)
    annotation (Placement(transformation(extent={{-10,-40},{10,-60}})));

  TIL.GasComponents.Boundaries.Boundary gasBoundaryA(
    streamVariablesInputTypeConcentration="xi",
    phiFixed=0,
    mixingRatioFixed={0.02,1 - 0.02},
    m_flowFixed=-0.00101,
    TFixed=323.15)
    annotation (Placement(transformation(extent={{-74,-60},{-66,-40}})));
  TIL.GasComponents.Boundaries.Boundary gasBoundaryB(m_flowFixed=0.001, TFixed=
        323.15)
    annotation (Placement(transformation(extent={{66,-60},{74,-40}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(boundaryType="Q_flow",
      Q_flowFixed=-25) annotation (Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,-72})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundary2(
    boundaryType="m_flow",
    streamVariablesInputType="T",
    TFixed=413.15,
    use_massFlowRateInput=true,
    m_flowFixed=0) annotation (Placement(transformation(
        extent={{4,-10},{-4,10}},
        rotation=90,
        origin={0,-28})));
protected
  Boundaries.TILMediaLibrary.GasBoundary inlet_phxi_1(
    no_components=2,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.00101,
    xi={0.02},
    T=323.15,
    redeclare TILMedia.GasTypes.TILMedia_MoistAir Medium)
    "Inlet for gas cell using p, h, and xi as states" annotation (Placement(
        transformation(extent={{-80,20},{-60,40}})),
                                                   HideResult=true);
  Boundaries.TILMediaLibrary.GasBoundary outlet_phxi_1(
    no_components=2,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=100000,
    m_flow=0.001,
    T=323.15,
    redeclare TILMedia.GasTypes.TILMedia_MoistAir Medium)
    "Outlet for gas cell using p, h, and xi as states" annotation (Placement(
        transformation(extent={{60,20},{80,40}})), HideResult=true);
  Boundaries.TILMediaLibrary.VLEBoundary boundary_adsorptiv_phxi_1(
    no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_mFlowInput=true,
    T=413.15,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water Medium)
    "Inlet for gas cell using p, h, and xi as states" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,10})),  HideResult=true);
protected
  Modelica.Blocks.Sources.Sine input_massFlow_phxi_1(amplitude=0.00001, freqHz=
        5)
    "Input for mass flow of adsorptiv"
    annotation (Placement(transformation(
        extent={{4,4},{-4,-4}},
        rotation=180,
        origin={-24,0})), HideResult=true);
  Boundaries.Thermal.HeatSource heatSource_phxi_1(boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
      Q_flow=-25)
    "Heat source for gas cell"
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,50})),  HideResult=true);
equation
  connect(input_massFlow_phxi_1.y, boundary_adsorptiv_phxi_1.m_flow_input)
    annotation (Line(points={{-19.6,0},{-4,0},{-4,8.8}}, color={0,0,127}));
  connect(boundary_adsorptiv_phxi_1.port, gasCell2.port_adsorptiv) annotation (
      Line(
      points={{0,10},{0,24}},
      color={0,140,72},
      thickness=1));
  connect(heatSource_phxi_1.port, gasCell2.heatPort) annotation (Line(
      points={{0,50},{0,36}},
      color={238,46,47},
      thickness=1));
  connect(heatBoundary2.heatPort, gas_SL_2.heatPortB) annotation (Line(
      points={{0,-72},{0,-60}},
      color={204,0,0},
      thickness=0.5));
  connect(gas_SL_2.vlePort, vleBoundary2.port) annotation (Line(
      points={{-6,-40},{-6,-32},{0,-32},{0,-28}},
      color={153,204,0},
      thickness=0.5));
  connect(input_massFlow_phxi_1.y, vleBoundary2.m_flow_in)
    annotation (Line(points={{-19.6,0},{-2,0},{-2,-24}}, color={0,0,127}));
  connect(inlet_phxi_1.port, gasCell2.port_a) annotation (Line(
      points={{-70,30},{-7,30}},
      color={244,125,35},
      thickness=1));
  connect(gasCell2.port_b, outlet_phxi_1.port) annotation (Line(
      points={{5.2,30},{70,30}},
      color={244,125,35},
      thickness=1));
  connect(gasBoundaryB.port, gas_SL_2.gasPortB) annotation (Line(
      points={{70,-50},{9.8,-50}},
      color={255,153,0},
      thickness=0.5));
  connect(gas_SL_2.gasPortA, gasBoundaryA.port) annotation (Line(
      points={{-10,-50},{-70,-50}},
      color={255,153,0},
      thickness=0.5));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics={Text(
          extent={{20,20},{80,-40}},
          lineColor={0,0,0},
          textString="The difference in the energy balances
is caused by a wrong conversion of
the VLE enthalpy to the gas enthalpy
in the SorpLib model!")}),
    experiment(StopTime=1000),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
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
</html>", revisions="<html>
<ul>
  <li>
  January 12, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>"));
end verify_condensingGasCell;

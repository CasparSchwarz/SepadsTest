within TransHeat.Components.Cells.TILMediaLibrary.VerificationWithSorpLib;
model verify_singleVLEWPairCell
  "Compare single-component working pair cell with model implemented in original SorpLib"
  extends Modelica.Icons.Example;

  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    annotation (Placement(transformation(extent={{80,80},{100,100}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundary1(
      streamVariablesInputType="T",                       use_massFlowRateInput=
       true) annotation (Placement(transformation(extent={{-34,30},{-26,50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundary2(
    hFixed=2538000,
    pFixed(displayUnit="kPa") = 0,
    m_flowFixed=0,
    boundaryType="m_flow") annotation (Placement(transformation(
        extent={{-4,-10},{4,10}},
        rotation=180,
        origin={32,40})));
  SorpLib.Components.Cells.Adsorbent.Adsorbent WPair_SorpLib(
    vleFluidType=sim.vleFluidType1,
    redeclare model AdsorbentAdsorbateModel =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    massAdsorbent=5,
    xInitial=0.25,
    initial_x=true,
    pInitial(displayUnit="kPa") = 100,
    TInitial=298.15,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Inverse)
    "Model as implemented in SorpLib library"
    annotation (Placement(transformation(extent={{-11,28},{11,52}})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_Losses1(
    Q_flowFixed=0,
    boundaryType="T",
    TFixed=453.15) annotation (Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,82})));

  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=-0.003,
    offset=0.003,
    startTime=200)
    annotation (Placement(transformation(extent={{-55,37},{-45,47}})));
  SorpLib.Components.HeatTransfer.HeatTransfer heatTransfer(redeclare model
      HeatTransfer =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=100), n=1) annotation (Placement(transformation(
        extent={{-8,-4},{8,4}},
        rotation=90,
        origin={0,66})));
  SingleVLEWPairCell WPair_TH(
    m_sorbent=WPair_SorpLib.massAdsorbent,
    TInitial=WPair_SorpLib.TInitial,
    redeclare model SingleWPair =
        Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
        (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE),
    xInitial=WPair_SorpLib.xInitial,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    nPorts_B=1) "Model as implemented in TransHeat library"
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));

  Boundaries.TILMediaLibrary.VLEBoundary vLEBoundary(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_mFlowInput=true,
    T=298.15)
    annotation (Placement(transformation(extent={{-40,-70},{-20,-50}})));
  Boundaries.TILMediaLibrary.VLEBoundary vLEBoundary1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    m_flow=0) annotation (Placement(transformation(extent={{20,-70},{40,-50}})));
  Boundaries.Thermal.HeatSource heatSource(boundaryType=TransHeat.Internals.Types.BoundaryThermal.Temperature,
      T=453.15) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-20})));
  HeatTransfers.HeatTransfer heatTransfer1(redeclare model HeatTransfer =
        HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA (
          constantAlphaA=100)) annotation (Placement(transformation(
        extent={{-10,-4},{10,4}},
        rotation=90,
        origin={0,-36})));
equation
  connect(WPair_SorpLib.vlePortB, vleBoundary2.port) annotation (Line(
      points={{7.92,40},{32,40}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundary1.port, WPair_SorpLib.vlePortA) annotation (Line(
      points={{-30,40},{-7.92,40}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundary1.m_flow_in, stepVLEBoundary1.y)
    annotation (Line(points={{-34,42},{-44.5,42}},
                                                 color={0,0,127}));
  connect(heatBoundary_Losses1.heatPort, heatTransfer.heatPortB[1]) annotation (
     Line(
      points={{0,82},{0,74}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer.heatPortA, WPair_SorpLib.heatPortB) annotation (Line(
      points={{0,58},{0,47.2}},
      color={204,0,0},
      thickness=0.5));
  connect(vLEBoundary.port, WPair_TH.port_a) annotation (Line(
      points={{-30,-60},{-7,-60}},
      color={0,140,72},
      thickness=1));
  connect(stepVLEBoundary1.y, vLEBoundary.m_flow_input) annotation (Line(points=
         {{-44.5,42},{-38,42},{-38,-56},{-31.2,-56}}, color={0,0,127}));
  connect(WPair_TH.port_b[1], vLEBoundary1.port) annotation (Line(
      points={{5.2,-60},{30,-60}},
      color={0,140,72},
      thickness=1));
  connect(heatSource.port, heatTransfer1.heatPort_b[1]) annotation (Line(
      points={{0,-20},{0,-26}},
      color={238,46,47},
      thickness=1));
  connect(heatTransfer1.heatPort_a[1], WPair_TH.heatPort_b) annotation (Line(
      points={{0,-46},{0,-54}},
      color={238,46,47},
      thickness=1));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}})),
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
end verify_singleVLEWPairCell;

within TransHeat.Applications.AdsorptionChiller.TILMediaLibrary.VerificationWithSorpLib;
package Internal
  "Package containing internal models required for validation purposes"
extends Internals.ClassTypes.InternalPackage;
  model twoBedChiller_SorpLib "Model of a two-bed chiller from the SorpPropLib"
    extends Modelica.Icons.Example;

    SorpLib.Components.EvpCond.EvpCond evaporator(
      nports=2,
      enableHeatPort=false,
      vleFluidType=sim.vleFluidType1,
      liquidType=sim.liquidType1,
      nCells=10,
      freeVolume(displayUnit="l") = 0.003,
      redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Copper,
      massCasing=1,
      redeclare model WallMaterial_casing = TILMedia.SolidTypes.TILMedia_Steel,
      redeclare model TubeSideHeatTransferModel =
          SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,
      redeclare model PressureDropModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      includeDefaultSummary=true,
      generateEventsAtFlowReversal=false,
      kports=1,
      redeclare model VLESideHeatTransferModel =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=3000),
      redeclare model HeatTransferModel_InternalCoupling =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=50),
      redeclare record TubeGeometry =
          SorpLib.Components.EvpCond.Geometry.EvpLanzerath2014 (length=3),
      enableCasing=false,
      dInitial=175,
      TInitial=283.15,
      hx_TInitialCell1=283.15,
      hx_TInitialCelln=283.15,
      hx_TInitialWall=283.15,
      TInitialCasing=283.15)
      annotation (Placement(transformation(extent={{-15,-76},{15,-64}})));

    SorpLib.Components.EvpCond.EvpCond condenser(
      nports=2,
      enableHeatPort=false,
      vleFluidType=sim.vleFluidType1,
      liquidType=sim.liquidType1,
      nCells=10,
      freeVolume(displayUnit="l") = 0.002,
      redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Copper,
      massCasing=1,
      redeclare model WallMaterial_casing = TILMedia.SolidTypes.TILMedia_Steel,
      redeclare model HeatTransferModel_InternalCoupling =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=30),
      redeclare model TubeSideHeatTransferModel =
          SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.Schmidt,
      redeclare model PressureDropModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      includeDefaultSummary=true,
      generateEventsAtFlowReversal=false,
      kports=1,
      redeclare model VLESideHeatTransferModel =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=3000),
      redeclare record TubeGeometry =
          SorpLib.Components.EvpCond.Geometry.CondLanzerath2014 (length=4.5),
      enableCasing=false,
      dInitial=351,
      TInitial=303.15,
      hx_TInitialCell1=303.15,
      hx_TInitialCelln=303.15,
      hx_TInitialWall=303.15,
      TInitialCasing=303.15)
      annotation (Placement(transformation(extent={{-16,76},{16,64}})));

    SorpLib.Components.ClosedAdsorber.Adsorber adsorber2(
      enableHeatPort=false,
      vleFluidType=sim.vleFluidType1,
      liquidType=sim.liquidType1,
      redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
      redeclare record TubeGeometry =
          SorpLib.Components.ClosedAdsorber.Geometry.Adsorber_Finned_Tubes_Alu,
      nCells=10,
      massCasing=2,
      redeclare model WallMaterial_casing = TILMedia.SolidTypes.TILMedia_Steel,
      redeclare model HeatTransferModel_HX =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=150),
      redeclare model TubeSideHeatTransferModel =
          SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,
      redeclare model PressureDropModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      includeDefaultSummary=true,
      generateEventsAtFlowReversal=false,
      xInitial=0.1,
      massAdsorbent=2,
      redeclare model HeatTransferModel_InternalCoupling =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=6),
      redeclare model AdsorbentAdsorbateModel =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      enableCasing=false,
      abortion=SorpLib.Internals.Types.Abortion.Off,
      characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
      TInitial=303.15,
      hx_TInitialCell1=303.15,
      hx_TInitialCelln=303.15,
      hx_TInitialWall=303.15,
      TInitialCasing=303.15)
      annotation (Placement(transformation(extent={{26,-10},{52,10}})));

    SorpLib.Components.ClosedAdsorber.Adsorber adsorber1(
      enableHeatPort=false,
      vleFluidType=sim.vleFluidType1,
      liquidType=sim.liquidType1,
      redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
      redeclare record TubeGeometry =
          SorpLib.Components.ClosedAdsorber.Geometry.Adsorber_Finned_Tubes_Alu,
      nCells=10,
      massCasing=2,
      redeclare model WallMaterial_casing = TILMedia.SolidTypes.TILMedia_Steel,
      redeclare model PressureDropModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      includeDefaultSummary=true,
      xInitial=0.1,
      massAdsorbent=2,
      redeclare model HeatTransferModel_InternalCoupling =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=6),
      redeclare model AdsorbentAdsorbateModel =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
      redeclare model HeatTransferModel_HX =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=150),
      redeclare model TubeSideHeatTransferModel =
          SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,
      enableCasing=false,
      abortion=SorpLib.Internals.Types.Abortion.Off,
      TInitial=303.15,
      hx_TInitialCell1=303.15,
      hx_TInitialCelln=303.15,
      hx_TInitialWall=303.15,
      TInitialCasing=303.15)
      annotation (Placement(transformation(extent={{-24,-10},{-50,10}})));

    SorpLib.Components.MassTransfer.MassTransferDiffusion     massTransfer_ads1_evp(
      isFlap=true,
      vleFluidType=sim.vleFluidType1,
      redeclare model AdsorbentAdsorbate =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      inputChoice="dx",
      redeclare model MassTransfer_diffusion_dx =
          SorpLib.Components.MassTransfer.Record.DiffusionCoefficients.Lanzerath2015_SilicaGel
          (m_ads=2),
      abortion=SorpLib.Internals.Types.Abortion.Off)
                     annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=90,
          origin={-37,-30})));

    SorpLib.Components.MassTransfer.MassTransferDiffusion     massTransfer_ads2_evp(
      isFlap=true,
      openingDirection=true,
      vleFluidType=sim.vleFluidType1,
      redeclare model AdsorbentAdsorbate =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      inputChoice="dx",
      redeclare model MassTransfer_diffusion_dx =
          SorpLib.Components.MassTransfer.Record.DiffusionCoefficients.Lanzerath2015_SilicaGel
          (m_ads=2),
      abortion=SorpLib.Internals.Types.Abortion.Off)
                     annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=90,
          origin={38,-30})));

    SorpLib.Components.MassTransfer.MassTransferDiffusion     massTransfer_ads1_cond(
      isFlap=true,
      openingDirection=false,
      redeclare model AdsorbentAdsorbate =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      inputChoice="dx",
      vleFluidType=sim.vleFluidType1,
      redeclare model MassTransfer_diffusion_dx =
          SorpLib.Components.MassTransfer.Record.DiffusionCoefficients.Lanzerath2015_SilicaGel
          (m_ads=2),
      abortion=SorpLib.Internals.Types.Abortion.Off)
                     annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={-38,30})));

    SorpLib.Components.MassTransfer.MassTransferDiffusion     massTransfer_ads2_cond(
      isFlap=true,
      openingDirection=false,
      redeclare model AdsorbentAdsorbate =
          SorpLib.Media.AdsorbentAdsorbate.SilgelGrace123WaterSchawe,
      inputChoice="dx",
      vleFluidType=sim.vleFluidType1,
      redeclare model MassTransfer_diffusion_dx =
          SorpLib.Components.MassTransfer.Record.DiffusionCoefficients.Lanzerath2015_SilicaGel
          (m_ads=2),
      abortion=SorpLib.Internals.Types.Abortion.Off)
                     annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={38,32})));

    inner TIL.SystemInformationManager sim(redeclare
        TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
        TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      annotation (Placement(transformation(extent={{80,80},{100,100}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryAds2B(boundaryType="p", pFixed=
          1000000)
      annotation (Placement(transformation(extent={{64,2},{72,22}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryAds2A(
      use_temperatureInput=true,
      boundaryType="V_flow",
      V_flowFixed(displayUnit="l/min") = -0.00016666666666667)
      annotation (Placement(transformation(extent={{72,-22},{64,-2}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryAds1A(
      use_temperatureInput=true,
      boundaryType="V_flow",
      V_flowFixed(displayUnit="l/min") = -0.00016666666666667)
      annotation (Placement(transformation(extent={{-72,-22},{-64,-2}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryAds1B(boundaryType="p", pFixed=
          1000000)
      annotation (Placement(transformation(extent={{-72,2},{-64,22}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryEvpA(
      boundaryType="V_flow",
      V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
      TFixed=283.15)
      annotation (Placement(transformation(extent={{-30,-82},{-22,-62}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryEvpB(boundaryType="p")
      annotation (Placement(transformation(extent={{23,-82},{31,-62}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryCondA(
      boundaryType="V_flow",
      use_massFlowRateInput=false,
      V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
      TFixed=303.15)
      annotation (Placement(transformation(extent={{-34,62},{-26,82}})));
    TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryCondB(boundaryType="p")
      annotation (Placement(transformation(extent={{25,62},{33,82}})));
    SorpLib.Components.Valves.VLE_Valves.ValveConstantFillingLevel valve_returnflow(
      vleFluidType=sim.vleFluidType1,
      l=condenser.volume.l_relative,
      kp=0.15,
      ls=0.25) annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=90,
          origin={-94,-2})));
    Modelica.Blocks.Sources.Pulse pulse(
      amplitude=60,
      offset=303.15,
      period=1000)
      annotation (Placement(transformation(extent={{-84,-17},{-78,-11}})));
    Modelica.Blocks.Sources.Pulse pulse1(
      amplitude=-60,
      offset=363.15,
      period=1000) annotation (Placement(transformation(
          extent={{-3,-3},{3,3}},
          rotation=180,
          origin={81,-14})));

    /*******************Summary**********************/
  public
    final inner parameter Boolean includeDefaultSummary=true
      "include default entries in summary"
      annotation (Dialog(tab="Advanced", group="Summary"));

  protected
    record Summary
      extends TIL.Internals.ClassTypes.Record;
      Modelica.SIunits.Pressure p_ad_1 if include;
      Real x_ad_1 if include;
      Modelica.SIunits.Temperature T_ad_1 if include;
      Modelica.SIunits.Pressure p_ad_2 if include;
      Real x_ad_2 if include;
      Modelica.SIunits.Temperature T_ad_2 if include;
      Modelica.SIunits.EnthalpyFlowRate H_flow_evaporator if include;
      Modelica.SIunits.EnthalpyFlowRate H_flow_condenser if include;
      Modelica.SIunits.EnthalpyFlowRate H_flow_adsorber1 if include;
      Modelica.SIunits.EnthalpyFlowRate H_flow_adsorber2 if include;

    protected
      outer parameter Boolean includeDefaultSummary;
      parameter Boolean include=includeDefaultSummary;

    end Summary;

    replaceable record SummaryClass = Summary;

  public
    SummaryClass summary(
      p_ad_1=adsorber1.adsorbent.p,
      x_ad_1=adsorber1.adsorbent.x,
      T_ad_1=adsorber1.adsorbent.T,
      p_ad_2=adsorber2.adsorbent.p,
      x_ad_2=adsorber2.adsorbent.x,
      T_ad_2=adsorber2.adsorbent.T,
      H_flow_evaporator = evaporator.summary.DeltaH_flow_liq,
      H_flow_condenser = condenser.summary.DeltaH_flow_liq,
      H_flow_adsorber1 = adsorber1.summary.DeltaH_flow_liq,
      H_flow_adsorber2 = adsorber2.summary.DeltaH_flow_liq) annotation (Placement(transformation(extent={{77,-97},
              {97,-77}}, rotation=0)));
  equation
    connect(massTransfer_ads2_evp.vlePortB, adsorber2.vlePortB) annotation (Line(
        points={{38,-20.8},{38,-20.8},{38,-7},{39.2,-7}},
        color={153,204,0},
        thickness=0.5));
    connect(adsorber1.vlePortB, massTransfer_ads1_evp.vlePortB) annotation (Line(
        points={{-37.2,-7},{-37,-7},{-37,-20.8}},
        color={153,204,0},
        thickness=0.5));
    connect(adsorber1.vlePortA, massTransfer_ads1_cond.vlePortB) annotation (Line(
        points={{-37.2,7.4},{-38,7.4},{-38,20.8}},
        color={153,204,0},
        thickness=0.5));
    connect(adsorber2.vlePortA, massTransfer_ads2_cond.vlePortB) annotation (Line(
        points={{39.2,7.4},{38,7.4},{38,22.8}},
        color={153,204,0},
        thickness=0.5));
    connect(massTransfer_ads1_cond.vlePortA, condenser.vlePort_vapour[1])
      annotation (Line(
        points={{-38,39.1},{-38,39.1},{-38,50},{0,50},{0,65.05}},
        color={153,204,0},
        thickness=0.5));
    connect(condenser.vlePort_vapour[2], massTransfer_ads2_cond.vlePortA)
      annotation (Line(
        points={{0,63.55},{0,63.55},{0,50},{38,50},{38,41.1}},
        color={153,204,0},
        thickness=0.5));
    connect(massTransfer_ads2_evp.vlePortA, evaporator.vlePort_vapour[1])
      annotation (Line(
        points={{38,-39.1},{38,-52},{0,-52},{0,-65.05}},
        color={153,204,0},
        thickness=0.5));
    connect(evaporator.vlePort_vapour[2], massTransfer_ads1_evp.vlePortA)
      annotation (Line(
        points={{0,-63.55},{0,-52},{-37,-52},{-37,-39.1}},
        color={153,204,0},
        thickness=0.5));
    connect(liquidBoundaryAds2A.port, adsorber2.liquidPortA) annotation (Line(
        points={{68,-12},{60,-12},{60,-4.2},{53,-4.2}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidBoundaryAds2B.port, adsorber2.liquidPortB) annotation (Line(
        points={{68,12},{60,12},{60,4},{53,4}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidBoundaryAds1A.port, adsorber1.liquidPortA) annotation (Line(
        points={{-68,-12},{-60,-12},{-60,-4.2},{-51,-4.2}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidBoundaryAds1B.port, adsorber1.liquidPortB) annotation (Line(
        points={{-68,12},{-60,12},{-60,4},{-51,4}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidBoundaryEvpA.port, evaporator.liquidPortA) annotation (Line(
        points={{-26,-72},{-15,-72},{-15,-71.5}},
        color={0,170,238},
        thickness=0.5));
    connect(evaporator.liquidPortB, liquidBoundaryEvpB.port) annotation (Line(
        points={{15,-71.5},{20.5,-71.5},{20.5,-72},{27,-72}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidBoundaryCondA.port, condenser.liquidPortA) annotation (Line(
        points={{-30,72},{-16,72},{-16,71.5}},
        color={0,170,238},
        thickness=0.5));
    connect(condenser.liquidPortB, liquidBoundaryCondB.port) annotation (Line(
        points={{16,71.5},{22,71.5},{22,72},{29,72}},
        color={0,170,238},
        thickness=0.5));
    connect(valve_returnflow.portB, condenser.vlePort_liquid[1]) annotation (Line(
        points={{-94,6},{-94,6},{-94,80},{-94,90},{-94,92},{0,92},{0,75.7}},
        color={153,204,0},
        thickness=0.5));
    connect(valve_returnflow.portA, evaporator.vlePort_liquid[1]) annotation (
        Line(
        points={{-94,-10},{-94,-10},{-94,-82},{-94,-94},{0,-94},{0,-75.7}},
        color={153,204,0},
        thickness=0.5));
    connect(pulse.y, liquidBoundaryAds1A.T_in) annotation (Line(points={{-77.7,-14},
            {-77.7,-14},{-72,-14}}, color={0,0,127}));
    connect(liquidBoundaryAds2A.T_in, pulse1.y)
      annotation (Line(points={{72,-14},{77.7,-14}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=10000, Interval=1),
      Documentation(revisions="<html>
<ul>
  <li>
  January 26, 2021, by Mirko Engelpracht:<br/>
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
  end twoBedChiller_SorpLib;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 26, 2021, by Mirko Engelpracht:<br/>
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
end Internal;

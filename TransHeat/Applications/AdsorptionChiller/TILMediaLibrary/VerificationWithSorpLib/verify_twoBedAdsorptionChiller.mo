within TransHeat.Applications.AdsorptionChiller.TILMediaLibrary.VerificationWithSorpLib;
model verify_twoBedAdsorptionChiller
  "Model to comapre two-bed adsorption chiller model with original model in SorpLib"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  TwoBedAdsorptionChiller adsorptionChiller(
    no_ads_cells_liquid=10,
    evaporatorGeometry(
      d_inner=0.01467,
      d_outer=0.017675,
      length=3,
      refrigerantArea=3*0.017675,
      refrigerantVolume(displayUnit="l") = 0.003),
    condenserGeometry(
      d_inner=0.008,
      d_outer=0.01,
      length=4.5,
      refrigerantArea=4.5*0.01,
      refrigerantVolume(displayUnit="l") = 0.002),
    adsorberGeometry(
      d_inner_hx=0.01288,
      d_outer_hx=0.02086,
      length_hx=7.355),
    is_flapValve=true,
    redeclare model HeatTransfer_evap_VLESide =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=3000),
    redeclare model HeatTransferModel_evap_NS =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (
          constantR=3.31745e-5),
    redeclare model PressureDropModel_evap =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
    redeclare model HeatTransfer_cond_VLESide =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=3000),
    redeclare model HeatTransferModel_cond_NS =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (
          constantR=2.64835e-05),
    redeclare model PressureDropModel_cond =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
    redeclare model HeatTransfer_ads_WPair_to_TubeWall =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=150),
    redeclare model PressureDropModel_ads =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.TIL_VLE.H2O_Silicagel123_Schawe (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE),
    m_sorbent=2,
    redeclare model MassTransfer_evaporator =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (
        m_sorbent=2,
        r_sorbent(displayUnit="mm") = 0.00045,
        D=1.8e-10),
    redeclare model MassTransfer_condenser =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (
        m_sorbent=2,
        r_sorbent(displayUnit="mm") = 0.00045,
        D=1.8e-10),
    TInitial_evap_VLE=283.15,
    rhoInitial_evap_VLE=175,
    rhoInitial_cond_VLE=351,
    xInitial_Wpair_ads2=0.1,
    adsorberBedTwo(massTransfer_evap_to_WPair(each
          calculate_equilibriumPropertiesInternally=true),
        massTransfer_cond_to_WPair(each
          calculate_equilibriumPropertiesInternally=true)),
    adsorberBedOne(massTransfer_evap_to_WPair(each
          calculate_equilibriumPropertiesInternally=true),
        massTransfer_cond_to_WPair(each
          calculate_equilibriumPropertiesInternally=true)))
    "Model of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  //
  // Definition of boundaries
  //
  Internal.twoBedChiller_SorpLib twoBedChiller_SorpLib
    "Model as provided in SorpLib library"
    annotation (Placement(transformation(extent={{-10,60},{10,80}})));
protected
  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberInlet_bed1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,-20},{-50,0}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberOutlet_bed1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,0},{-50,20}})));
  Modelica.Blocks.Sources.Pulse temperatureInput_bed1(
    amplitude=60,
    period=1000,
    offset=273.15 + 30) "Temperature input for adsorber heat exchanger"
    annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
  Components.Boundaries.TILMediaLibrary.LiquidBoundary      evaporatorInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=283.15)
    "Inlet boundary for evaporator"
    annotation (Placement(transformation(extent={{-70,-50},{-50,-30}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      evaporatorOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for evaporator"
    annotation (Placement(transformation(extent={{50,-50},{70,-30}})));
  Components.Boundaries.TILMediaLibrary.LiquidBoundary      condenserInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=false,
    T=303.15)
    "Inlet boundary for condenser"
    annotation (Placement(transformation(extent={{-70,30},{-50,50}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      condenserOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for condenser"
    annotation (Placement(transformation(extent={{50,30},{70,50}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberOutlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,0},{50,20}})));
protected
  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberInlet_bed2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,-20},{50,0}})));

  Modelica.Blocks.Sources.Pulse temperatureInput_bed2(
    amplitude=-60,
    period=1000,
    offset=363.15)      "Temperature input for adsorber heat exchanger"
    annotation (Placement(transformation(extent={{100,-18},{80,2}})));

equation
  //
  // Connection of fluid ports
  //
  connect(evaporatorInlet.port, adsorptionChiller.evaporator_in) annotation (
      Line(
      points={{-60,-40},{-40,-40},{-40,-21},{-30,-21}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionChiller.evaporator_out, evaporatorOutlet.port) annotation (
      Line(
      points={{30,-21},{40,-21},{40,-40},{60,-40}},
      color={28,108,200},
      thickness=1));
  connect(condenserInlet.port, adsorptionChiller.condenser_in) annotation (Line(
      points={{-60,40},{-40,40},{-40,21},{-30,21}},
      color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, adsorptionChiller.condenser_out) annotation (
      Line(
      points={{60,40},{40,40},{40,21},{30,21}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed1.port, adsorptionChiller.adsorberBedOne_in)
    annotation (Line(
      points={{-60,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
      color={28,108,200},
      thickness=1));
  connect(adsorberOutlet_bed1.port, adsorptionChiller.adsorberBedOne_out)
    annotation (Line(
      points={{-60,10},{-40,10},{-40,4.2},{-30,4.2}},
      color={28,108,200},
      thickness=1));
  connect(temperatureInput_bed1.y, adsorberInlet_bed1.T_input) annotation (Line(
        points={{-79,-10},{-70,-10},{-70,-17},{-61.2,-17}}, color={0,0,127}));
  connect(adsorberInlet_bed2.port, adsorptionChiller.adsorberBedTwo_in)
    annotation (Line(
      points={{60,-10},{40,-10},{40,-3},{30,-3}},
      color={28,108,200},
      thickness=1));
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
  annotation (experiment(StopTime=10000), Documentation(revisions="<html>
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
end verify_twoBedAdsorptionChiller;

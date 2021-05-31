within TransHeat.Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary;
model EvaporatorCondenser_BinaryMixture_GE
  "Evaporator or condenser model of a binary mixture using a GE modell"
  extends BaseClasses.PartialEvaporatorCondenser(
    no_components = 1,
    no_components_phaseSeperator = 2,
    type_overallMassBalance=
      TransHeat.Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_independentMassBalances=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare Connectors.TILMediaLibrary.LiquidPort_a port_a(
      final liquidType=Liquid_Medium),
    redeclare Connectors.TILMediaLibrary.LiquidPort_b port_b(
      final liquidType=Liquid_Medium),
    redeclare Connectors.GenericMediaLibrary.Port_a liquidPort(each final
        no_components=2),
    redeclare Connectors.GenericMediaLibrary.Port_a vaporPort(each final
        no_components=2),
    redeclare PhaseSeperators.TILMediaLibrary.BinaryPhaseSeperator_GE
      phaseSeperator(
      final M=M,
      redeclare final model ActivityModel = ActivityModel,
      final pInitial=pInitial_VLE,
      final TInitial=TInitial_VLE,
      final v_mInitial=v_mInitial_VLE,
      final u_mInitial=u_mInitial_VLE,
      final z_iInitial=z_iInitial_VLE,
      final K_start=K_start,
      final q_start=q_start,
      final vleFluidType1=VLE_Medium_comp1,
      final vleFluidType2=VLE_Medium_comp2,
      nPorts_Vapor_comp1=nPorts_Vapor_comp1,
      nPorts_Vapor_comp2=nPorts_Vapor_comp2),
    redeclare Liquid.TILMediaLibrary.LiquidHeatExchanger
      heatExchangerTubes(
        redeclare final model WallMaterial = WallMaterial,
        final liquidType=Liquid_Medium),
    redeclare Cells.TILMediaLibrary.WallCell casing(
        redeclare final model WallMaterial = CasingMaterial));

  //
  // Definition of general parameters
  //
  parameter Integer nPorts_Vapor_comp1 = 0
    "Number of vapor ports of component 1"
    annotation (Dialog(connectorSizing=true),
                HideResult = true);
  parameter Integer nPorts_Vapor_comp2 = 0
    "Number of vapor ports of component 2"
    annotation (Dialog(connectorSizing=true),
                HideResult = true);

  //
  // Definition of parameters describing the medium
  //
  parameter Modelica.SIunits.MolarMass[no_components_phaseSeperator] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate = true,
                HideResult = true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water VLE_Medium_comp1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media of component 2 (i.e., used within phase seperator)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol VLE_Medium_comp2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media of component 1 (i.e., used within phase seperator)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Liquid_Medium
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media (i.e., used within heat exchanger tube)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model CasingMaterial =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media of casing"
    annotation (Dialog(tab = "Media", group = "Media Model",
                enable = use_casing),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  replaceable model ActivityModel =
    Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol
    constrainedby
    Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses.PartialActivityModel
    "Activity model"
    annotation (Dialog(tab="Media", group="VLE Model"),
                choicesAllMatching=true,
                Evaluate = true,
                HideResult = true);

  //
  // Definition of parameters deschribing the initialisation
  //
  parameter Modelica.SIunits.Pressure pInitial_VLE = 5000
    "Initial value for pressure of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.Temperature TInitial_VLE = 293.15
    "Initial value for temperature of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.MolarVolume v_mInitial_VLE = 0.2666245
    "Start value for molar volume of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.MolarInternalEnergy u_mInitial_VLE = 23660.6
    "Start value for molar internal energy of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.MoleFraction[no_components_phaseSeperator-1]
    z_iInitial_VLE={0.90901}
    "Start values for overall molar composition of independent components
     of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

  parameter Real K_start[no_components_phaseSeperator]=
    fill(1, no_components_phaseSeperator)
    "Guess values for K-values"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);
  parameter Real q_start=1e-4
    "Guess value for vaporized fraction"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);

  //
  // Definition of ports
  //
  Connectors.TILMediaLibrary.VLEPort_a[nPorts_Vapor_comp1]
    vaporPorts_comp1(each final no_components=1, each final vleFluidType=
        VLE_Medium_comp1)
    "Individual vapor ports for component 1"
    annotation (Placement(transformation(extent={{-40,30},{-20,50}}),
                iconTransformation(extent={{-40,30},{-20,50}})));
  Connectors.TILMediaLibrary.VLEPort_a[nPorts_Vapor_comp2]
    vaporPorts_comp2(each final no_components=1, each final vleFluidType=
        VLE_Medium_comp2)
    "Individual vapor ports for component 2"
    annotation (Placement(transformation(extent={{20,30},{40,50}}),
                iconTransformation(extent={{22,30},{42,50}})));

  //
  // Definition of variables
  //
  SummaryRecords.BinaryEvaporatorCondenser summary(
    final p_VLE=phaseSeperator.p,
    final rho_VLE=phaseSeperator.rho,
    final T_VLE=phaseSeperator.T,
    final z_m=phaseSeperator.flash_calculation.z_m,
    final x_m=phaseSeperator.flash_calculation.x_m,
    final y_m=phaseSeperator.flash_calculation.y_m,
    final Dh_vap=phaseSeperator.Dh_vap,
    final mass_i=phaseSeperator.mass_i,
    final p_liq_inlet=heatExchangerTubes.stateProperties_portA.p,
    final p_liq_outlet=heatExchangerTubes.stateProperties_portB.p,
    final p_liq_avg=sum(heatExchangerTubes.liquidCellls.liquid_pT.p)/
        heatExchangerTubes.no_cells_liquid,
    final T_liq_inlet=heatExchangerTubes.stateProperties_portA.T,
    final T_liq_outlet=heatExchangerTubes.stateProperties_portB.T,
    final T_liq_avg=sum(heatExchangerTubes.liquidCellls.liquid_pT.T)/
        heatExchangerTubes.no_cells_liquid,
    final T_wall_avg=sum(heatExchangerTubes.wallCells.T)/heatExchangerTubes.no_cells_wall,
    final m_flow_hxTwpair=sum(vaporPort.m_flow),
    final m_flow_hxThx=sum(liquidPort.m_flow),
    final m_flow_liq_inlet=port_a.m_flow,
    final m_flow_liq_outlet=port_b.m_flow,
    final Q_flow_wallTVLE=heatExchangerTubes.Q_flow,
    final DH_liquid=heatExchangerTubes.DH_flow)
    "Summary record containing most import variables of model"
    annotation (Placement(transformation(extent={{-100,20},{-60,60}})));

equation
  //
  // Connections
  //
  connect(vaporPorts_comp1, phaseSeperator.vaporPorts_comp1) annotation (Line(
      points={{-30,40},{-28,40},{-28,20},{-3,20},{-3,18.8}},
      color={0,140,72},
      thickness=1));
  connect(vaporPorts_comp2, phaseSeperator.vaporPorts_comp2) annotation (Line(
      points={{30,40},{30,18.8},{3.2,18.8}},
      color={0,140,72},
      thickness=1));

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{-74,24},{-86,12}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,14},{-50,2}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-46,38},{-58,26}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,18},{56,6}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{98,38},{86,26}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,12},{14,0}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{0,30},{-12,18}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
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
end EvaporatorCondenser_BinaryMixture_GE;

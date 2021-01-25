within TransHeat.Components.HeatExchangers.EvaporatorCondenser;
model VariableDisrectisation_BinaryFluid_GE
  "Heat exchanger models with variable discretisation for liquid and wall cell for binary fluid using GE model"
  extends BaseClasses.partialEvaporatorCondenser;

  //
  // Definition of parameters required internally by Modelica
  //
  parameter Integer nPorts_vaporPort_comp1=0
    "Number of VLE ports for vapor of component 1"
    annotation (Dialog(connectorSizing=true));
  parameter Integer nPorts_vaporPort_comp2=0
    "Number of VLE ports for vapor of component 2"
    annotation (Dialog(connectorSizing=true));


  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of VLE components"
    annotation(Dialog(tab = "SIM", group = "VLE"));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType1 = sim.vleFluidType1
    "VLE type of component 1"
    annotation(Dialog(tab = "SIM", group = "VLE"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType2 = sim.vleFluidType2
    "VLE type of component 2"
    annotation(Dialog(tab = "SIM", group = "VLE"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="SIM", group="VLE"));

  replaceable model ActivityModel =
    Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol
    annotation (Dialog(tab = "SIM", group = "VLE"),
                __Dymola_choicesAllMatching=true);


  parameter Modelica.SIunits.Volume volumeVLE = 3/1000
    "Fluid volume of VLE (i.e. volume of component)"
    annotation(Dialog(group = "Geometry", tab = "General"));


  parameter Modelica.SIunits.MolarVolume v_m_start = 0.0001
    "Start value for molar volume in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start = 2500
    "Start value for molar internal energy in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_i_start=
    {0.78}
    "Start values for overall molar composition of independent components in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Real K_start[no_components]=fill(1, no_components)
    "Guess values for K-values in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Guess Values"));
  parameter Real q_start=0.25
    "Start value for vaporized fraction in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Guess Values"));
  parameter Modelica.SIunits.Pressure p_guess = 2500
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Guess Values"));
  parameter Modelica.SIunits.Temperature T_guess = 278.15
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Guess Values"));

  parameter Boolean use_individualVaporPorts = true
    "= true, if individual vaport ports are used for components; otherwise, one port"
    annotation(Dialog(tab = "Advanced", group = "Cell Design"));

  //
  // Definition of models
  //
  PhaseSeperators.TILMediaLibrary.BinaryPhaseSeperator_GE phaseSeperator(
    final vleFluidType1=vleType1,
    final vleFluidType2=vleType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final V_total=volumeVLE,
    final z_i_start=z_i_start,
    final K_start=K_start,
    final q_start=q_start,
    final v_m_start=v_m_start,
    final u_m_start=u_m_start,
    final p_guess=p_guess,
    final T_guess=T_guess,
    nPorts_vaporPort_comp1=nPorts_vaporPort_comp1,
    nPorts_vaporPort_comp2=nPorts_vaporPort_comp2)
    "Phase seperator model for binary mixture"
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));


  //
  // Definition of connectors
  //
  WillBeRemoved.BinaryVLEPort liquidPort(final no_components=no_components)
    "Liquid port" annotation (Placement(transformation(extent={{-10,-10},{10,-30}}),
        iconTransformation(extent={{-10,-50},{10,-30}})));
  WillBeRemoved.BinaryVLEPort vaporPort(final no_components=no_components) if
                                          not use_individualVaporPorts
    "Vapor port" annotation (Placement(transformation(extent={{-10,30},{10,50}}),
        iconTransformation(extent={{-10,30},{10,50}})));

  WillBeRemoved.BinaryVLEPort[nPorts_vaporPort_comp1] vaporPorts_comp1(each final
            no_components=1) if    use_individualVaporPorts
    "Vapor ports of component 1" annotation (Placement(transformation(extent={{
            -40,30},{-20,50}}), iconTransformation(extent={{-40,30},{-20,50}})));
  WillBeRemoved.BinaryVLEPort[nPorts_vaporPort_comp2] vaporPorts_comp2(each final
            no_components=1) if    use_individualVaporPorts
    "Vapor ports of component 2" annotation (Placement(transformation(extent={{
            20,30},{40,50}}), iconTransformation(extent={{20,30},{40,50}})));


equation
  //
  // Connection of fluid ports
  //
  connect(phaseSeperator.liquidPort, liquidPort) annotation (Line(
      points={{0,11},{0,-20}},
      color={0,140,72},
      thickness=0.5));
  connect(phaseSeperator.vaporPort, vaporPort) annotation (Line(
      points={{0,28.8},{0,40}},
      color={0,140,72},
      thickness=0.5));
  connect(phaseSeperator.vaporPorts_comp2, vaporPorts_comp2) annotation (Line(
      points={{3.2,28.8},{3.2,32},{30,32},{30,40}},
      color={0,140,72},
      thickness=0.5));
  connect(phaseSeperator.vaporPorts_comp1, vaporPorts_comp1) annotation (Line(
      points={{-3,28.8},{-3,32},{-30,32},{-30,40}},
      color={0,140,72},
      thickness=0.5));


  //
  // Connection of heat ports
  //
  connect(phaseSeperator.heatPort, heatTransfer_TubeVLE.heatPortA[1])
    annotation (Line(
      points={{6,20},{10,20}},
      color={204,0,0},
      thickness=0.5));

  annotation (Icon(graphics={
        Ellipse(
          extent={{-48,38},{-60,26}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{66,24},{54,12}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,34},{2,22}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,20},{-40,8}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-20},{-68,-32}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-2},{-32,-14}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,-24},{-22,-36}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,-4},{10,-16}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{32,-24},{20,-36}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,0},{36,-12}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,-24},{56,-36}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid)}));
end VariableDisrectisation_BinaryFluid_GE;

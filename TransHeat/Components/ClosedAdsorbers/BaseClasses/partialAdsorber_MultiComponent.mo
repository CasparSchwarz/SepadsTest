within TransHeat.Components.ClosedAdsorbers.BaseClasses;
partial model partialAdsorber_MultiComponent
  "Base model for all closed adsorber models based on pure component adsorption"
  extends partialAdsorber;

  //
  // Definition of parameters
  //
  final parameter Integer no_components = 2
    "Number of components of coadsorption"
    annotation(Dialog(tab="General",group="Working Pair"));

  parameter Modelica.SIunits.Pressure[no_components] pInitial=
    fill(1000,no_components)
    "Initial value for equilibrium pressure"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation",
      enable = not type_initial));
  parameter Modelica.SIunits.Temperature TInitial = 298.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation"));
  parameter Real[no_components] xInitial(unit="kg/kg")=
    fill(0.2,no_components)
    "Initial value for equilibrium loading"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation"),
      enable = type_initial);

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType1 = sim.vleFluidType1
    "VLE type of component 1"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType2 = sim.vleFluidType2
    "VLE type of component 1"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));


  //
  // Definition of models
  //
  replaceable model WorkingPair_comp1 =
    Media.WorkingPair.WillBeRemovedSoon.H2O_Silicagel123_Henninger
    constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair
    "Working pair model of component 1"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);
  replaceable model WorkingPair_comp2 =
    Media.WorkingPair.WillBeRemovedSoon.EtOH_Silicagel_LambertEtAl
    constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair
    "Working pair model of component 2"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  Cells.WorkingPair.BinaryWorkingPairCell_Superposition[nCells_sorbent]
    workingPairCell(
      each final m_sorbent=m_sorbent/nCells_sorbent,
      each final type_initial=type_initial,
      each final pInitial=pInitial,
      each final TInitial=TInitial,
      each final xInitial=xInitial,
      each final use_state_pT=use_state_pT,
      each final use_stateLimiter=use_stateLimiter,
      each final steadyStateContinuity=steadyStateContinuity_WP,
      each final p_min=p_min,
      each final c_sorbent=c_sorbent,
      each final vleType1=vleType1,
      each final vleType2=vleType2,
      redeclare each final model WorkingPair_comp1 = WorkingPair_comp1,
      redeclare each final model WorkingPair_comp2 = WorkingPair_comp2)
    "Working pair cell" annotation (Placement(transformation(
        extent={{20,20},{-20,-20}},
        rotation=90,
        origin={0,0})));

protected
  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_comp1_A(
    final n=nCells_sorbent,
    final vleType=vleType1)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-6,-10},{6,10}},
        rotation=90,
        origin={-16,60})));
  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_comp2_A(final n=
        nCells_sorbent, final vleType=vleType2)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-6,-10},{6,10}},
        rotation=90,
        origin={16,60})));

  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_comp1_B(
    final n=nCells_sorbent,
    final vleType=vleType1)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-6,-10},{6,10}},
        rotation=270,
        origin={-16,-60})));
  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_comp2_B(final n=
        nCells_sorbent, final vleType=vleType2)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-6,-10},{6,10}},
        rotation=270,
        origin={16,-60})));

  Connectors.Converter.BinaryVLEToVLEPorts convertPorts_portA(final
      no_components=no_components, final vleTypes={vleType1,vleType2})
    "Convert binary VLE ports to VLE ports" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,80})));
  Connectors.Converter.BinaryVLEToVLEPorts convertPorts_portB(
    final no_components=no_components,
    final vleTypes={vleType1,vleType2})
    "Convert binary VLE ports to VLE ports" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-80})));


  //
  // Definition of connectors
  //
public
  Components.Connectors.BinaryVLEPort[no_components] vlePortA(
    each final no_components=1)
    "VLE port A"
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));
  Components.Connectors.BinaryVLEPort[no_components] vlePortB(
    each final no_components=1)
    "VLE port B"
    annotation (Placement(transformation(extent={{-10,-90},{10,-110}})));


equation
  //
  // Connections
  //
  connect(workingPairCell.heatPortB, heatTransfer.heatPortA) annotation (Line(
      points={{12,0},{30,0}},
      color={204,0,0},
      thickness=0.5));

  connect(vlePortB, convertPorts_portB.binaryVLEPorts) annotation (Line(
      points={{0,-100},{0,-95},{-5.55112e-16,-95},{-5.55112e-16,-90},{0,-90}},
      color={0,140,72},
      thickness=0.5));
  connect(vlePortA, convertPorts_portA.binaryVLEPorts) annotation (Line(
      points={{0,100},{0,90}},
      color={0,140,72},
      thickness=0.5));

  connect(vLeSplitterJunction_comp1_A.vLeFluidPortA, convertPorts_portA.VLEPorts[
    1]) annotation (Line(
      points={{-16,66},{-16,68},{0,68},{0,70},{-1.77636e-15,70}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp2_A.vLeFluidPortA, convertPorts_portA.VLEPorts[
    2]) annotation (Line(
      points={{16,66},{16,68},{0,68},{0,70}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp1_B.vLeFluidPortA, convertPorts_portB.VLEPorts[
    1]) annotation (Line(
      points={{-16,-66},{-16,-68},{0,-68},{0,-70}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp2_B.vLeFluidPortA, convertPorts_portB.VLEPorts[
    2]) annotation (Line(
      points={{16,-66},{16,-68},{0,-68},{0,-70}},
      color={153,204,0},
      thickness=0.5));

  annotation (Icon(graphics={
        Ellipse(
          extent={{-68,42},{-74,48}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-58,28},{-64,34}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,42},{-38,48}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,20},{-34,26}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,32},{-8,38}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,42},{10,48}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,32},{28,38}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,42},{58,48}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{82,32},{76,38}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,12},{-2,18}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,10},{38,16}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,-4},{62,2}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-16},{38,-10}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,-18},{-2,-12}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,-34},{-32,-28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-58,-34},{-64,-28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-48},{-62,-42}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,32},{-32,38}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-48},{-26,-42}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-38},{4,-32}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-48},{22,-42}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,-38},{40,-32}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,-48},{58,-42}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{82,-38},{76,-32}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,8},{14,14}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-78,-38},{-84,-32}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,32},{-80,38}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid)}));
end partialAdsorber_MultiComponent;

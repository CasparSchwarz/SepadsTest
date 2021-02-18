within TransHeat.Components.ClosedAdsorbers.BaseClasses;
partial model partialAdsorber_N2
  "Base model for all closed adsorber models based on binary component adsorption"
  extends partialAdsorber(
    no_components_VLE = 2);

  parameter Boolean is_activelyCloseable = false
    "= true, if valve is actively closeable; otherwise, valve cannot be closed
     actively"
    annotation (Dialog(tab="General",group="Valve Setup"),
                Evaluate = true,
                HideResult=true);
  parameter Boolean is_flapValve = false
    "= true, if valve is flap valve; otherwise, valve is not a flap valve"
    annotation (Dialog(tab="General",group="Valve Setup"),
                Evaluate = true,
                HideResult=true);
  parameter Boolean is_individualFlapValve = false
    "= false, if valve is not a flap valve for each component individually. Thus, one
    component could flow from A to B, while the other component could flow from
    B to A. Still, total pressure difference determines status of opening!"
    annotation (Dialog(tab="General",group="Valve Setup",
                enable = is_flapValve),
                Evaluate = true);

  //
  // Definition of parameters describing transport phenomena
  //
  replaceable model MassTransfer_evaporator_comp1 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for adsorption phase of component 1"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfer"),
                choices(choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_evaporator_comp2 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for adsorption phase of component 2"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfer"),
                choices(choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_condenser_comp1 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for desorption phase of component 1"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfer"),
                choices(choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_condenser_comp2 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for desorption phase of component 2"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfer"),
                choices(choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);


  //
  // Definition of parameters describing the initialisation
  //
  parameter Real[no_components_VLE] xInitial_Wpair(unit="kg/kg")=
    fill(0.2, no_components_VLE)
    "Initial value for equilibrium loading of adsorbate"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);

  parameter Modelica.SIunits.MassFlowRate[no_components_VLE] m_flowInitial_VLE=
    fill(1e-4, no_components_VLE)
    "Start value for mass flow rate of adsorbate"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);
  parameter Modelica.SIunits.Pressure[no_components_VLE] pStart_WPair=
    fill(100, no_components_VLE)
    "Start value for equilibrium pressure of adsorbate"
    annotation (Dialog(group = "Start Values", tab = "Initialisation"),
                HideResult=true);

  //
  // Definition of models
  //
protected
  replaceable Fittings.SplitterJunctions.BaseClasses.partialSplitterJunction[no_components_VLE]
    splitterJunction_evaporator(
      each final no_ports_b=no_cells_sorbent,
      each final no_components=1)
    "Splitter / Junction model for evaporator port"
    annotation (Placement(transformation(extent={{-6,-10},{6,10}},
                rotation=270,origin={0,-78})));
  replaceable Fittings.SplitterJunctions.BaseClasses.partialSplitterJunction[no_components_VLE]
    splitterJunction_condenser(
      each final no_ports_b=no_cells_sorbent,
      each final no_components=1)
    "Splitter / Junction model for condenser port"
    annotation (Placement(transformation(extent={{6,-10},{-6,10}},
                rotation=270, origin={0,78})));

public
  replaceable MassTransfers.BaseClasses.partialBinaryMassTransfer[no_cells_sorbent]
    massTransfer_evap_to_WPair(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_flowAB=true,
      each final is_individualFlapValve=is_individualFlapValve,
      each final no_components=no_components_VLE,
      each final avoid_events=avoid_events,
      each final pInitial=pStart_WPair,
      each final m_flowInitial=m_flowInitial_VLE)
    "Mass transfer model to calculate mass transfer between evaporator and adsorber model"
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={0,-50})));
  replaceable MassTransfers.BaseClasses.partialBinaryMassTransfer[no_cells_sorbent]
    massTransfer_cond_to_WPair(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_flowAB=false,
      each final is_individualFlapValve=is_individualFlapValve,
      each final no_components=no_components_VLE,
      each final avoid_events=avoid_events,
      each final pInitial=pStart_WPair,
      each final m_flowInitial=m_flowInitial_VLE)
    "Mass transfer model to calculate mass transfer between condenser and adsorber model"
    annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={0,50})));

  //
  // Definition of connectors
  //
  replaceable Connectors.BaseClasses.partialMediaConnector[no_components_VLE]
    VLE_evaporator(
      each final no_components=1,
      m_flow(start = m_flowInitial_VLE))
      "Inlet fluid from evaporator"
    annotation (Placement(transformation(extent={{-10,-110},{10,-90}}),
        iconTransformation(extent={{-10,-110},{10,-90}})));
  replaceable Connectors.BaseClasses.partialMediaConnector[no_components_VLE]
    VLE_condenser(
      each final no_components=1,
      m_flow(start = m_flowInitial_VLE))
      "Inlet fluid port from condenser"
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));

  Modelica.Blocks.Interfaces.RealInput statusValveCondenser if
    is_activelyCloseable
    "> 0, if valve is open; otherwise, valve is actively closed"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
                rotation=0,origin={-100,-20}),
                iconTransformation(extent={{-10,-10},{10,10}},
                origin={-100,-20})), HideResult=not is_activelyCloseable);
  Modelica.Blocks.Interfaces.RealInput statusValveEvaporator if
    is_activelyCloseable
    "> 0, if valve is open; otherwise, valve is actively closed"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
                rotation=0,origin={-100,-50}),
                iconTransformation(extent={{-10,-10},{10,10}},
                origin={-100,-50})), HideResult=not is_activelyCloseable);

equation
  //
  // Assertations
  //
  assert(no_components_VLE == 2, "Model of closed adsorber is only valid for two
    components (i.e., binary adsorption)!");

  //
  // Connection of fluid ports
  //
  connect(VLE_evaporator, splitterJunction_evaporator.port_a)
    annotation (Line(points={{0,-100},{0,-84}}, color={0,140,72},
      thickness=1));
  for i in 1:no_components_VLE loop
    connect(splitterJunction_evaporator[i].port_b, massTransfer_evap_to_WPair.port_a[i])
      annotation (Line(points={{0,-72},{0,-60}}, color={0,140,72},
        thickness=1));
  end for;
  connect(VLE_condenser, splitterJunction_condenser.port_a)
    annotation (Line(points={{0,100},{0,84}}, color={0,140,72},
      thickness=1));
  for i in 1:no_components_VLE loop
    connect(splitterJunction_condenser[i].port_b, massTransfer_cond_to_WPair.port_a[i])
      annotation (Line(points={{0,72},{0,60}}, color={0,140,72},
        thickness=1));
  end for;

  //
  // Conenction of signals
  //
  if is_activelyCloseable then
    for i in 1:no_cells_sorbent loop
      connect(statusValveCondenser, massTransfer_cond_to_WPair[i].open_input);
      connect(statusValveEvaporator, massTransfer_evap_to_WPair[i].open_input);
    end for;
  end if;

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{-68,44},{-74,50}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,20},{-32,26}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,42},{-38,48}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,8},{16,14}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,18},{8,24}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,10},{40,16}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{76,2},{70,8}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,-12},{54,-6}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,-24},{8,-18}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-12,-22},{-18,-16}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,-34},{-32,-28}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-30},{-50,-24}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,-48},{-74,-42}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,-48},{-14,-42}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,-38},{28,-32}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,-48},{58,-42}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,32},{16,38}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,42},{34,48}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{70,32},{64,38}},
          lineColor={217,67,180},
          lineThickness=1,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
<ul>
  <li>
  January 19, 2021, by Mirko Engelpracht:<br/>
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
end partialAdsorber_N2;

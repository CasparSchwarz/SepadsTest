within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialBinaryMassTransfer
  "Base model for all mass transfer models of binary mixtures"
  extends partialMassTransfer(
    no_components = 2);

  //
  // Definition of parameters describing the kind of valve
  //
  parameter Boolean is_individualFlapValve = false
    "= true, if valve is flap valve for each component individually. Thus, one
    component could flow from A to B, while the other component could flow from
    B to A. Still, total pressure difference determines status of opening!"
    annotation (Dialog(tab="General",group="Valve characteristics",
                enable = is_flapValve),
                Evaluate = true);

  //
  // Definition of parameters describing the mass transfer models
  //
  replaceable model MassTransfer_comp1 =
    TransportPhenomena.BaseClasses.partialMassTransfer
    constrainedby TransportPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 1"
    annotation (Dialog(tab="General",group="Mass Transfer"),
                choicesAllMatching = true,
                Evaluate=true,
                HideResult=true);

  replaceable model MassTransfer_comp2 =
    TransportPhenomena.BaseClasses.partialMassTransfer
    constrainedby TransportPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 2"
    annotation (Dialog(tab="General",group="Mass Transfer"),
                choicesAllMatching = true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of parameters describing the initialisation
  //
  parameter Modelica.SIunits.Pressure[no_components] pInitial=
    fill(1e3, no_components)
    "Initial values for pressures at ports"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);
  parameter Modelica.SIunits.MassFlowRate[no_components] m_flowInitial=
    fill(1e-4, no_components)
    "Initial values for mass flow rates"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);

  //
  // Instanziation of models
  //
  MassTransfer_comp1 massTransfer_comp1
    "Mass transfer model of component 1"
    annotation (Placement(transformation(extent={{-10,6},{10,26}})));

  MassTransfer_comp2 massTransfer_comp2
    "Mass transfer model of component 2"
    annotation (Placement(transformation(extent={{-10,-26},{10,-6}})));


  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure[no_components] dp_i
    "Partial pressure drops of each compoent";

  Real drivingForce[no_components]
    "Driving forces for mass transfer depending on kind of valve: dp or dx";
  Real drivingForce_status[no_components]
    "Statusrs of valves according to driving forces and flap valve behaivior: < 0,
     if valve is open; otherwise, valve is closed";

  Real open[no_components] = open_ .* drivingForce_status
    "Current statuses of valves accounting for driving force and external signal:
     < 0, if valve is open; otherwise, valve is closed";

protected
  Real[no_components] drivingForce_
    "Internal values of driving forces: Required to pass either pressure or
    loading differences in extended models"
    annotation (HideResult=true);

  //
  // Definition of connectors
  //
public
  replaceable Connectors.BaseClasses.partialMediaConnector[no_components] port_a(
    each final no_components=1,
    m_flow(start = m_flowInitial))
    "Inlet fluid port at design direction"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  replaceable Connectors.BaseClasses.partialMediaConnector[no_components] port_b(
    each final no_components=1,
    m_flow(start = -m_flowInitial))
    "Outlet fluid port at design direction"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  //
  // Assertations
  //
  assert(no_components == 2, "Mass transfer model is only valid for a binary
   mixture!");

  //
  // Momentum balances
  //
  dp = sum(port_a.p) - sum(port_b.p)
    "Total pressure drop: Required for flap valve";
  dp_i = port_a.p - port_b.p
    "Pressure drops that may be required for mass transfers";

  //
  // Energy balances
  //
  for i in 1:no_components loop
    port_a[i].h_outflow = inStream(port_b[i].h_outflow)
      "No change of energy";
    port_b[i].h_outflow = inStream(port_a[i].h_outflow)
      "No change of energy";
  end for;

  //
  // Mass balances
  //
  for i in 1:no_components loop
    0 = port_a[i].m_flow + port_b[i].m_flow
      "No change of mass";

    port_a[i].xi_outflow = inStream(port_b[i].xi_outflow)
      "No change of transported substances";
    port_b[i].xi_outflow = inStream(port_a[i].xi_outflow)
      "No change of transported substances";
  end for;

  //
  // Determine mass flows
  //
  if avoid_events then
    port_a[1].m_flow = if noEvent(open[1] > 0.5) then
      massTransfer_comp1.beta*drivingForce[1] else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";
    port_a[2].m_flow = if noEvent(open[2] > 0.5) then
      massTransfer_comp2.beta*drivingForce[2] else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";

  else
    port_a[1].m_flow = if open[1] > 0.5 then
      massTransfer_comp1.beta*drivingForce[1] else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";
    port_a[2].m_flow = if open[2] > 0.5 then
      massTransfer_comp2.beta*drivingForce[2] else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";

  end if;

  if is_flapValve then
    //
    // Flap valve: Driving force depends on flow direction
    //
    if is_individualFlapValve then
      for i in 1:no_components loop
        drivingForce[i] = if is_flowAB then max(drivingForce_[i], 0)
          else min(drivingForce_[i], 0)
          "A->B: Values at port A must be greater than at port B; B->A: vice versa";
      end for;

    else
      drivingForce = drivingForce_
        "Driving forces depend on kind of valve: Pressure- or loading-driven valve";

    end if;

    for i in 1:no_components loop
      if is_flowAB then
        if avoid_events then
          drivingForce_status[i] = if noEvent(dp > 0) then 1 else 0
            "A->B: Values at port A must be greater than at port B";

        else
          drivingForce_status[i] = if dp > 0 then 1 else 0
            "A->B: Values at port A must be greater than at port B";

        end if;

      else
        if avoid_events then
          drivingForce_status[i] = if noEvent(dp < 0) then 1 else 0
            "B->A: Values at port B must be greater than at port A";

        else
          drivingForce_status[i] = if dp < 0 then 1 else 0
            "B->A: Values at port B must be greater than at port A";

        end if;

      end if;

    end for;

  else
    //
    // No flap valve: Use driving force as given
    //
    drivingForce_status = fill(1, no_components)
      "No flap valve: Valve is always open w.r.t. driving force, i.e., valve is
       only closed when using a actively closeable valve";
    drivingForce = drivingForce_
      "Driving forces depend on kind of valve: Pressure- or loading-driven valve";

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  January 18, 2021, by Mirko Engelpracht:<br/>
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
end partialBinaryMassTransfer;

within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialSingleMassTransfer
  "Base model for all mass transfer models of pure fluids"
  extends partialMassTransfer;

  //
  // Definition of parameters describing the mass transfer model
  //
  replaceable model MassTransfer =
    TransportPhenomena.BaseClasses.partialMassTransfer
    constrainedby TransportPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation (Dialog(tab="General",group="Mass Transfer"),
                choicesAllMatching = true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of parameters describing the initialisation
  //
  parameter Modelica.SIunits.Pressure pInitial = 1e3
    "Initial value for pressures at ports"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);
  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Initial value for mass flow rate"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);

  //
  // Instanziation of models
  //
  MassTransfer massTransfer
    "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of variables
  //
  Real drivingForce
    "Driving force for mass transfer depending on kind of valve: dp or dx";
  Real drivingForce_status
    "Status of valve according to driving force and flap valve behaivior: < 0,
     if valve is open; otherwise, valve is closed";

  Real open = open_ * drivingForce_status
    "Current status of valve accounting for driving force and external signal:
     < 0, if valve is open; otherwise, valve is closed";

protected
  Real drivingForce_
    "Internal value of driving force: Required to pass either pressure or
    loading difference in extended models"
    annotation (HideResult=true);

  //
  // Definition of connectors
  //
public
  replaceable Connectors.BaseClasses.partialMediaConnector port_a(
    final no_components=no_components,
    m_flow(start = m_flowInitial))
    "Inlet fluid port at design direction"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  replaceable Connectors.BaseClasses.partialMediaConnector port_b(
    final no_components=no_components,
    m_flow(start = -m_flowInitial))
    "Outlet fluid port at design direction"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  //
  // Assertations
  //
  assert(no_components == 1, "Mass transfer model is only valid for pure
   component!");

  //
  // Momentum balance
  //
  dp = port_a.p - port_b.p
    "Pressure drop dp required for flap valve behaiviour and/or pressure driven
     mass transfer";

  //
  // Energy balance
  //
  port_a.h_outflow = inStream(port_b.h_outflow)
    "No change of energy";
  port_b.h_outflow = inStream(port_a.h_outflow)
    "No change of energy";

  //
  // Mass balance
  //
  0 = port_a.m_flow + port_b.m_flow
    "No change of mass";

  port_a.xi_outflow = inStream(port_b.xi_outflow)
    "No change of transported substances";
  port_b.xi_outflow = inStream(port_a.xi_outflow)
    "No change of transported substances";

  //
  // Determine mass flow
  //
  if avoid_events then
    port_a.m_flow = if noEvent(open > 0.5) then
      massTransfer.beta*drivingForce else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";

  else
    port_a.m_flow = if open > 0.5 then
      massTransfer.beta*drivingForce else 0
      "Mass flow depends on status of driving force (i.e., open or closed)";

  end if;

  if is_flapValve then
    //
    // Flap valve: Driving force depends on flow direction
    //
    drivingForce = if is_flowAB then max(drivingForce_, 0)
      else min(drivingForce_, 0)
      "A->B: Values at port A must be greater than at port B; B->A: vice versa";

    if is_flowAB then
      if avoid_events then
        drivingForce_status = if noEvent(dp > 0) then 1 else 0
          "A->B: Values at port A must be greater than at port B";

      else
        drivingForce_status = if dp > 0 then 1 else 0
          "A->B: Values at port A must be greater than at port B";

      end if;

    else
      if avoid_events then
        drivingForce_status = if noEvent(dp < 0) then 1 else 0
          "B->A: Values at port B must be greater than at port A";

      else
        drivingForce_status = if dp < 0 then 1 else 0
          "B->A: Values at port B must be greater than at port A";

      end if;

    end if;

  else
    //
    // No flap valve: Use driving force as given
    //
    drivingForce_status = 1
      "No flap valve: Valve is always open w.r.t. driving force, i.e., valve is
       only closed when using a actively closeable valve";
    drivingForce = drivingForce_
      "Driving force depends on kind of valve: Pressure- or loading-driven valve";

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialSingleMassTransfer;

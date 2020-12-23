within TransHeat.WillBeRemoved.C_old.MassTransfers.BaseClasses;
partial model partialSingleMassTransfer
  "Base model for all mass transfer models of pure fluids"
  extends partialMassTransfer;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Pressure pInitial = 1e3
    "Initial value for pressure at port A"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of models
  //
  replaceable model MassTransfer =
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    constrainedby
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

  //
  // Instantiation of models
  //
  MassTransfer massTransfer
    "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure dp
    "Total pressure drop";

  Real drivingForce
    "Driving force for mass transfer depending on kind of valve";
  Real drivingForce_status
    "Status of driving force for mass transfer required for current status of valve";
  Real open = open_internal * drivingForce_status
    "Current status of valve: True, if valve is open; otherwise, valve is closed";

protected
  Real drivingForce_internal
    "Internal value of driving force: Required to pass either pressure or
    loading difference in extendes models";

equation
  //
  // Determine mass flow
  //
  if is_flapValve then
    //
    // Flap valve: Driving force depends on flow direction
    //
    drivingForce = if is_flowAB then max(drivingForce_internal, 0)
      else min(drivingForce_internal, 0)
      "A->B: Values at port A must be greater than at port B; B->A: vice versa";

    drivingForce_status = if is_flowAB then
      (if is_pressureFlapValve then (if noEvent(dp >= 0) then 1 else 0) else
        (if is_temperature_AB then (if noEvent(dT >= 0) then 1 else 0) else
          (if noEvent(dT <= 0) then 1 else 0))) else
      (if is_pressureFlapValve then (if noEvent(dp <= 0) then 1 else 0) else
        (if is_temperature_AB then (if noEvent(dT >= 0) then 1 else 0) else
          (if noEvent(dT <= 0) then 1 else 0)))
      "A->B: Values at port A must be greater than at port B; B->A: vice versa.
       If temperature-dependent valve, status only depends on temperature.";

  else
    //
    // No flap valve: Use driving force as given
    //
    drivingForce_status = 1
      "No flap valve: Valve is always open w.r.t. driving force";
    drivingForce = drivingForce_internal
      "Driving force depends on kind of valve: Pressure- or loading-driven valve";

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialSingleMassTransfer;

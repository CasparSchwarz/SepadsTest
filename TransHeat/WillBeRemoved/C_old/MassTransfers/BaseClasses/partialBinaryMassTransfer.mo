within TransHeat.WillBeRemoved.C_old.MassTransfers.BaseClasses;
partial model partialBinaryMassTransfer
  "Base model for all mass transfer models of binary mixtures"
  extends partialMassTransfer;

  //
  // Definition of parameters
  //
  parameter Boolean is_individualFlapValve = false
    "= true, if valve is flap valve for each component individually. Still, total
    pressure difference determines status of opening!"
    annotation(Dialog(tab="General",group="Valve characteristics",
               enable = is_flapValve),
               Evaluate = true);

  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="SIM", group="SIM"));

  parameter Modelica.SIunits.Pressure[no_components] pInitial=
    fill(1e3, no_components)
    "Initial values for pressures at port A"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFlowRate[no_components] m_flowInitial=
    fill(1e-4, no_components)
    "Start values for mass flow rates"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of models
  //
  replaceable model MassTransfer_comp1 =
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    constrainedby
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of first component"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

  replaceable model MassTransfer_comp2 =
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    constrainedby
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of second component"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

  //
  // Instantiation of models
  //
  MassTransfer_comp1 massTransfer_comp1
    "Mass transfer model of component 1"
    annotation (Placement(transformation(extent={{-10,6},{10,26}})));

  MassTransfer_comp1 massTransfer_comp2
    "Mass transfer model of component 2"
    annotation (Placement(transformation(extent={{-10,-26},{10,-6}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure[no_components] dp
    "Total pressure drops of each compoent";
  Modelica.SIunits.Pressure dp_total
    "Total pressure drop: Required for flap valve";

  Real drivingForce[no_components]
    "Driving forces for mass transfer depending on kind of valve";
  Real drivingForce_status[no_components]
    "Statuses of driving forces for mass transfer required for current statuses of valve";
  Real open[no_components] = open_internal .* drivingForce_status
    "Current statuses of valves: True, if valves are open; otherwise, valves are closed";

protected
  Real[no_components] drivingForce_internal
    "Internal values of driving forces: Required to pass either pressure or
    loading difference in extendes models";

equation
  //
  // Determine mass flow
  //
  if is_flapValve then
    //
    // Flap valve: Driving force depends on flow direction
    //
    if is_individualFlapValve then
      for i in 1:no_components loop
        drivingForce[i] = if is_flowAB then max(drivingForce_internal[i], 0)
          else min(drivingForce_internal[i], 0)
          "A->B: Values at port A must be greater than at port B; B->A: vice versa";
      end for;
    else
      drivingForce = drivingForce_internal
        "Driving forces depend on kind of valve: Pressure- or loading-driven valve";
    end if;

    for i in 1:no_components loop
      drivingForce_status[i] = if is_flowAB then
        (if is_pressureFlapValve then (if noEvent(dp_total >= 0) then 1 else 0)
         else (if is_temperature_AB then (if noEvent(dT >= 0) then 1 else 0)
               else (if noEvent(dT <= 0) then 1 else 0))) else
        (if is_pressureFlapValve then (if noEvent(dp_total <= 0) then 1 else 0)
         else (if is_temperature_AB then (if noEvent(dT >= 0) then 1 else 0)
               else (if noEvent(dT <= 0) then 1 else 0)))
        "A->B: Values at port A must be greater than at port B; B->A: vice versa.
         If temperature-dependent valve, status only depends on temperature.";
    end for;

  else
    //
    // No flap valve: Use driving force as given
    //
    drivingForce_status = fill(1, no_components)
      "No flap valve: Valve is always open w.r.t. driving force";
    drivingForce = drivingForce_internal
      "Driving forces depend on kind of valve: Pressure- or loading-driven valve";

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialBinaryMassTransfer;

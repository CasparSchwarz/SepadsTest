within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialMassTransfer
  "Base model for all mass transfer models"

  //
  // Definition of parameters
  //
  parameter Boolean is_activelyCloseable = false
    "= true, if valve is actively closeable; otherwise, valve cannot be closed"
    annotation(Dialog(tab="General",group="Valve characteristics"),
               Evaluate = true);

  parameter Boolean is_flapValve = false
    "= true, if valve is flap valve; otherwise, valve is no flap valve"
    annotation(Dialog(tab="General",group="Valve characteristics"),
               Evaluate = true);

  parameter Boolean is_flowAB = true
    "= true, if flow direction is A->B; otherwise, flow direction is B->A"
    annotation(Dialog(tab="General",group="Valve characteristics",
               enable = is_flapValve),
               Evaluate = true);

  parameter Boolean is_pressureFlapValve = true
    "= true, if flap valve depends on pressure difference;
    otherwise, flap valve depends on temperature diference"
    annotation(Dialog(tab="General",group="Valve characteristics",
               enable = is_flapValve),
               Evaluate = true);

  parameter Boolean is_temperature_AB = false
    "= true, if temperature at port A must be greater than at port B for mass
    flow rate; otherwise, vice versa"
    annotation(Dialog(tab="General",group="Valve characteristics",
               enable = is_flapValve and not is_pressureFlapValve),
               Evaluate = true);

  parameter Boolean calculate_FluidProperties = false
    "= true, if actual fluid properties at port A and B are needed"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               Evaluate = true);

  parameter Boolean calc_temperaturesInternally = false
    "= true, if instreaming temperatures at ports are calculated internally"
    annotation(Dialog(tab="General",group="Inputs",
               enable = is_flapValve and not is_pressureFlapValve),
               Evaluate = true);

  parameter Boolean calc_temperaturesInternally_B = calc_temperaturesInternally
    "= true, if instreaming temperature at port B is calculated internally:
    Required for diffusion driven mass transfer model"
    annotation(Dialog(tab="General",group="Inputs",
               enable = is_flapValve and not is_pressureFlapValve),
               Evaluate = true);

  parameter Modelica.SIunits.Pressure pInitial = 1e3
    "Initial value for pressure at port A"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T_A_input if
    not is_pressureFlapValve and not calc_temperaturesInternally
    "Instreaming temperature at port A"
    annotation(Dialog(tab="General",group="Inputs",
               enable=not is_pressureFlapValve and not
                      calc_temperaturesInternally));
  input Modelica.SIunits.Temperature T_B_input if
    not is_pressureFlapValve and not calc_temperaturesInternally
    "Instreaming temperature at port B"
    annotation(Dialog(tab="General",group="Inputs",
               enable=not is_pressureFlapValve and not
                      calc_temperaturesInternally));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model MassTransfer =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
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
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput open_input if is_activelyCloseable
    "= true, if valve is open; otherwise, valve is actively closed"
    annotation(Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,origin={0,-100})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure dp
    "Total pressure drop";
  Modelica.SIunits.TemperatureDifference dT
    "Temperature difference"
    annotation(HideResult = is_pressureFlapValve);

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

  //
  // Definition of connectors for conditional removed models / variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput T_A_fixed(final unit="K") = 0 if
    is_pressureFlapValve
    "Fixed temperature at port A since temperature is not requuired";
  Modelica.Blocks.Interfaces.RealInput T_A_input_(final unit="K") = T_A_input if
    not is_pressureFlapValve and not calc_temperaturesInternally
    "Temperature at port A given by input";
  Modelica.Blocks.Interfaces.RealOutput T_A_internal(final unit="K")
    "Input temperature at port A";

  Modelica.Blocks.Interfaces.RealInput T_B_fixed(final unit="K") = 0 if
    is_pressureFlapValve
    "Fixed temperature at port B since temperature is not requuired";
  Modelica.Blocks.Interfaces.RealInput T_B_input_(final unit="K") = T_B_input if
    not is_pressureFlapValve and not calc_temperaturesInternally
    "Temperature at port B given by input";
  Modelica.Blocks.Interfaces.RealOutput T_B_internal(final unit="K")
    "Input temperature at port B";

  Modelica.Blocks.Interfaces.RealInput open_fixed = 1 if
    not is_activelyCloseable
    "If valve is not actively closeable, set its status to 'open'";
  Modelica.Blocks.Interfaces.RealOutput open_internal
    "Status of valve: = true, if valve is open; otherwise, valve is closed";

equation
  //
  // Calculate driving potential if using temperature-driven valve
  //
  dT = T_A_internal - T_B_internal
    "Temperature difference: Only required for temperature-driven valve";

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
  // Connections
  //
  connect(T_A_internal, T_A_fixed);
  connect(T_A_internal, T_A_input_);

  connect(T_B_internal, T_B_fixed);
  connect(T_B_internal, T_B_input_);

  connect(open_internal, open_fixed);
  connect(open_internal, open_input);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer;

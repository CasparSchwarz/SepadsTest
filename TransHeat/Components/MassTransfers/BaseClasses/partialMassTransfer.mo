within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialMassTransfer
  "Base model for all mass transfer models"

  //
  // Definition of parameters describing the kind of valve
  //
  parameter Boolean is_activelyCloseable = false
    "= true, if valve is actively closeable; otherwise, valve cannot be closed
     actively"
    annotation (Dialog(tab="General",group="Valve Characteristics"),
                Evaluate = true,
                HideResult=true);
  parameter Boolean is_flapValve = false
    "= true, if valve is flap valve; otherwise, valve is not a flap valve"
    annotation (Dialog(tab="General",group="Valve Characteristics"),
                Evaluate = true,
                HideResult=true);
  parameter Boolean is_flowAB = true
    "= true, if flow direction is A->B; otherwise, flow direction is B->A"
    annotation (Dialog(tab="General",group="Valve Characteristics",
                enable = is_flapValve),
                Evaluate = true,
                HideResult=true);

  //
  // Definition of parameters describing the mass transfer model
  //
  parameter Boolean calculate_FluidProperties = false
    "= true, if actual fluid properties at port A and B are needed"
    annotation (Dialog(tab="General",group="Mass Transfer"),
                Evaluate = true,
                HideResult=true);
  parameter Internals.Types.PositionProperties propertiesPosition=
    Internals.Types.PositionProperties.Average
    "Tye defining calculation approach of fluid properties if needed"
    annotation (Dialog(tab="General",group="Mass Transfer"),
                Evaluate = true,
                HideResult=true);

  //
  // Definition of parameters describing the medium
  //
  parameter Integer no_components = 1
    "Number of components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of parameters describing advanced options
  //
  parameter Boolean avoid_events = true
    "= true, if events are avoid by using noEvent()-operator"
    annotation (Dialog(tab = "Advanced", group = "Numerics"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of constants
  //
protected
  constant Internals.Types.MediaModel type_Media=
    Internals.Types.MediaModel.Modelica_VLE
    "Type required to check consistency of media models"
    annotation (HideResult=true);

  //
  // Definition of connectors
  //
public
  Modelica.Blocks.Interfaces.RealInput open_input if is_activelyCloseable
    "> 0, if valve is open; otherwise, valve is actively closed"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
                rotation=90,origin={0,-100})),
                HideResult=not is_activelyCloseable);

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure dp
    "Total pressure drop";

  //
  // Definition of connectors for conditional removed models / variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput open_fixed = 1 if not is_activelyCloseable
    "If valve is not actively closeable, set its status to 'open'"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealOutput open_
    "Status of valve: > 0, if valve is open; otherwise, valve is closed"
    annotation (HideResult=true);

equation
  //
  // Connections
  //
  connect(open_, open_fixed);
  connect(open_, open_input);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer;

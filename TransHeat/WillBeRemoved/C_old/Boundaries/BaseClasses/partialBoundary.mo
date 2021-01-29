within TransHeat.WillBeRemoved.C_old.Boundaries.BaseClasses;
partial model partialBoundary
  "Base model for all boundary models"

  //
  // Definition of parameters
  //
  parameter TransHeat.Internals.Types.BoundaryPotentialFlow boundaryType=
    TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure
    "Boundary type: pressure or mass flow"
    annotation (Dialog(tab="General", group="Boundary Type"));
  parameter Boolean use_h=true
    "= true, if specific enthalpy is used as input; =false, if temperature is
    used as input"
    annotation (Dialog(tab="General", group="Boundary Type"));

  parameter Boolean use_pInput = false
    "=true, if p is defined by input"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
      enable=(boundaryType == TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure)));
  parameter Modelica.SIunits.Pressure p = 1.01325e5
    "Pressure at boundary"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
      enable=(boundaryType == TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure) and not
          use_pInput));

  parameter Boolean use_mFlowInput = false
    "=true, if m_flow is defined by input"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
      enable=not (boundaryType == TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure)));
  parameter Modelica.SIunits.MassFlowRate m_flow = 0.001
    "Mass flow at boundary"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
      enable=not (boundaryType == TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure) and not
          use_mFlowInput));

  parameter Boolean use_hInput = false
    "=true, if h is defined by input"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature",
               enable=use_h));
  parameter Modelica.SIunits.SpecificEnthalpy h = 350e3
    "Specific enthalpy at boundary"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature",
      enable = use_h and not use_hInput));
  parameter Boolean use_TInput = false
    "=true, if T is defined by input"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature",
               enable = not use_h));
  parameter Modelica.SIunits.Temperature T = 303.15
    "Temperature at boundary"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature",
      enable = not use_h and not use_TInput));

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput p_input(final unit="Pa") if
    use_pInput
    "Input for pressure"
     annotation (Placement(transformation(extent={{-120,40},{-80,80}}),
       iconTransformation(extent={{-22,50},{-2,70}})));
  Modelica.Blocks.Interfaces.RealInput m_flow_input(final unit="kg/s") if
    use_mFlowInput
    "Input for mass flow"
    annotation (Placement(transformation(extent={{-120,10},{-80,50}}),
      iconTransformation(extent={{-22,20},{-2,40}})));
  Modelica.Blocks.Interfaces.RealInput T_input(final unit="K") if
    use_TInput
    "Input for temperature"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}}),
                iconTransformation(extent={{-22,-10},{-2,10}})));
  Modelica.Blocks.Interfaces.RealInput h_input(final unit="J/kg") if
    use_hInput "Input for specific enthalpy"
    annotation (Placement(transformation(extent={{-120,-50},{-80,-10}}),
      iconTransformation(extent={{-22,-40},{-2,-20}})));

protected
  Modelica.Blocks.Interfaces.RealInput p_fixed(final unit="Pa")=
    p if not use_pInput
    "Fixed pressure input";
  Modelica.Blocks.Interfaces.RealInput m_flow_fixed(final unit="kg/s")=
    m_flow if not use_mFlowInput
    "Fixed mass flow input";
  Modelica.Blocks.Interfaces.RealInput h_fixed_h(final unit="J/kg")=
    h if use_h and not use_hInput
    "Fixed specific enthalpy input";
  Modelica.Blocks.Interfaces.RealInput T_fixed(final unit="K")=
    T if not use_TInput
    "Fixed temperature input";

  Modelica.Blocks.Interfaces.RealOutput p_internal(final unit="Pa")
    "Pressure at boundary";
  Modelica.Blocks.Interfaces.RealOutput m_flow_internal(final unit="kg/s")
    "Mass flow at boundary";
  Modelica.Blocks.Interfaces.RealOutput h_internal(final unit="J/kg")
    "Specific enthalpy at boundary";
  Modelica.Blocks.Interfaces.RealOutput T_internal(final unit="K")
    "Temperature at boundary";

equation
  //
  // Definition of connectors
  //
  connect(p_fixed,p_internal);
  connect(p_input,p_internal);
  connect(m_flow_fixed,m_flow_internal);
  connect(m_flow_input,m_flow_internal);
  connect(h_fixed_h,h_internal);
  connect(h_input,h_internal);
  connect(T_fixed,T_internal);
  connect(T_input,T_internal);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)),
            Diagram(coordinateSystem(preserveAspectRatio=false)));
end partialBoundary;

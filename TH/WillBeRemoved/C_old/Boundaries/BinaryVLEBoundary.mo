within TransHeat.WillBeRemoved.C_old.Boundaries;
model BinaryVLEBoundary "Model for binary VLE boundary"

  //
  // Definition of mixture
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));

  //
  // Definition of parameters
  //
  parameter Boolean use_hInput = true
    "=true, if h is defined by input"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature"));
  parameter Modelica.SIunits.SpecificEnthalpy h = 350e3
    "Specific enthalpy at boundary"
    annotation(Dialog(tab="General",group="Specific enthalpy and temperature",
               enable = not use_hInput));

  parameter Boolean is_pBoundary = false
    "= true, if pressure ois pescribed; otherwise, mass flow is pescribed"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow"));

  parameter Boolean use_pInput = false
    "=true, if p is defined by input"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
               enable = is_pBoundary));
  parameter Modelica.SIunits.Pressure p = 5000
    "Pressure at boundary"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
               enable = is_pBoundary and not use_pInput));

  parameter Boolean use_mFlowInput = true
    "=true, if m_flow is defined by input"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
               enable = not is_pBoundary));
  parameter Modelica.SIunits.MassFlowRate m_flow = 0.0001
    "Mass flow at boundary"
    annotation(Dialog(tab="General",group="Pressure and Mass Flow",
               enable = not is_pBoundary and not use_mFlowInput));

  parameter Boolean use_xiInput = true
    "=true, if xi is defined by input"
    annotation(Dialog(tab="General",group="Mass fraction"));
  parameter Modelica.SIunits.MassFraction xi[no_components-1]=
    fill(1/(no_components-1), no_components-1)
    "Mass fraction at boundary"
    annotation(Dialog(tab="General",group="Mass fraction",
      enable = not use_xiInput));

  //
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput h_input(final unit="J/kg") if
    use_hInput "Input for specific enthalpy"
    annotation (Placement(transformation(extent={{-120,-50},{-80,-10}}),
      iconTransformation(extent={{-22,-40},{-2,-20}})));
  Modelica.Blocks.Interfaces.RealInput p_input(final unit="Pa") if
    (use_pInput and is_pBoundary)
    "Input for pressure"
     annotation (Placement(transformation(extent={{-120,40},{-80,80}}),
       iconTransformation(extent={{-22,50},{-2,70}})));
  Modelica.Blocks.Interfaces.RealInput m_flow_input(final unit="kg/s") if
    (use_mFlowInput and not is_pBoundary)
    "Input for mass flow"
    annotation (Placement(transformation(extent={{-120,10},{-80,50}}),
      iconTransformation(extent={{-22,20},{-2,40}})));
  Modelica.Blocks.Interfaces.RealInput[no_components-1]
    xi_input(final unit="kg/kg") if use_xiInput
    "Input for mass fraction"
    annotation (Placement(transformation(extent={{-120,-90},{-80,-50}}),
      iconTransformation(extent={{-22,-70},{-2,-50}})));

protected
  Modelica.Blocks.Interfaces.RealInput h_fixed_h(final unit="J/kg")=
    h if not use_hInput
    "Fixed specific enthalpy input";
  Modelica.Blocks.Interfaces.RealInput p_fixed(final unit="Pa")=
    p if not use_pInput
    "Fixed pressure input";
  Modelica.Blocks.Interfaces.RealInput m_flow_fixed(final unit="kg/s")=
    m_flow if not use_mFlowInput
    "Fixed mass flow input";
  Modelica.Blocks.Interfaces.RealInput xi_fixed[no_components-1](final unit="kg/kg")=
    xi if not use_xiInput
    "Fixed mass fraction input";

  Modelica.Blocks.Interfaces.RealOutput h_internal(final unit="J/kg")
    "Specific enthalpy at boundary";
  Modelica.Blocks.Interfaces.RealOutput p_internal(final unit="Pa")
    "Pressure at boundary";
  Modelica.Blocks.Interfaces.RealOutput m_flow_internal(final unit="kg/s")
    "Mass flow at boundary";
  Modelica.Blocks.Interfaces.RealOutput[no_components-1]
    xi_internal(final unit="kg/kg")
    "Mass fraction at boundary";

public
  TransHeat.WillBeRemoved.C_old.Connectors.BinaryVLEPort port(final
      no_components=no_components) "Port at boundary"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

equation
  //
  // Definition of connectors
  //
  connect(h_fixed_h,h_internal);
  connect(h_input,h_internal);
  connect(p_fixed,p_internal);
  connect(p_input,p_internal);
  connect(m_flow_fixed,m_flow_internal);
  connect(m_flow_input,m_flow_internal);
  connect(xi_fixed,xi_internal);
  connect(xi_input,xi_internal);

  //
  // Definition of fluid properties at port
  //
  if is_pBoundary then
    port.p = p_internal
      "Potential variable: pressure";
  else
    port.m_flow = m_flow_internal
      "Flow variable: mass flow";
  end if;

  port.h_outflow = h_internal
    "Stream variable: no limiter used for specific enthalpy";
  port.xi_outflow = xi_internal
    "Stream variable: n-1 mass fractions";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end BinaryVLEBoundary;

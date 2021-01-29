within TransHeat.WillBeRemoved.C_old.Boundaries;
model VLEBoundary
  "VLE boundary"
  extends BaseClasses.partialBoundary;

  //
  // Definition of parameters
  //
  parameter Boolean use_xiInput = false
    "=true, if xi is defined by input"
    annotation(Dialog(tab="General",group="Mass fraction"));
  parameter Modelica.SIunits.MassFraction xi[vleType.nc]=
    vleType.defaultMixingRatio
    "Mass fraction at boundary"
    annotation(Dialog(tab="General",group="Mass fraction",
      enable = not use_xiInput));

  parameter Boolean removeSingularities = true
    "=true, if singularities (e.g. caused by zero mass flow rates) are removed"
    annotation(Dialog(tab="Advanced", group="Numerics"));
  parameter Modelica.SIunits.SpecificEnthalpy h_limit = -1e6
    "Limiter for specific enthalpy"
    annotation(Dialog(tab="Advanced", group="Numerics",
      enable = removeSingularities));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of media models
  //
  TILMedia.VLEFluid_pT vleFluid_pT(
    final vleFluidType=vleType,
    final stateSelectPreferForInputs=false,
    final computeTransportProperties=false,
    final interpolateTransportProperties=true,
    final computeSurfaceTension=false,
    final computeVLEAdditionalProperties=false,
    final computeVLETransportProperties=false,
    final deactivateTwoPhaseRegion=false,
    final p=port.p,
    final T=T_internal) if not use_h
    "For calculation of specific enthalpy if temperature is used as input"
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.VLEFluidPort port(
    final vleFluidType=vleType)
    "VLE port"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Interfaces.RealInput xi_input[vleType.nc](final unit="kg/kg") if
    use_xiInput "Input for mass fraction"
    annotation (Placement(transformation(extent={{-120,-90},{-80,-50}}),
      iconTransformation(extent={{-22,-70},{-2,-50}})));

protected
  Modelica.Blocks.Interfaces.RealInput h_fixed_T(final unit="J/kg")=
    vleFluid_pT.h if not use_h and not use_hInput
    "Fixed specific enthalpy input";
  Modelica.Blocks.Interfaces.RealInput xi_fixed[vleType.nc](final unit="kg/kg")=
    xi if not use_xiInput
    "Fixed mass fraction input";

  Modelica.Blocks.Interfaces.RealOutput xi_internal[vleType.nc](final unit="kg/kg")
    "Mass fraction at boundary";

equation
  //
  // Definition of fluid properties at port
  //
  if boundaryType == Internals.Types.BoundaryPotentialFlow.Pressure then
    port.p = p_internal
      "Potential variable: pressure";
  else
    port.m_flow = m_flow_internal
      "Flow variable: mass flow";
  end if;

  if removeSingularities then
    port.h_outflow - h_internal =
      noEvent(max(0,inStream(port.h_limit)-h_internal))
      "Stream variable: limiter h_limit used for specific enthalpy";
  else
    port.h_outflow = h_internal
      "Stream variable: no limiter used for specific enthalpy";
  end if;

  port.h_limit= h_limit
    "Stream variable: limiter";
  port.xi_outflow = xi_internal[1:end-1]/sum(xi_internal)
    "Stream variable: n-1 mass fractions";

  //
  // Definition of connectors
  //
  connect(h_fixed_T,h_internal);
  connect(xi_fixed,xi_internal);
  connect(xi_input,xi_internal);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={153,204,0},
          fillColor={153,204,0},
          fillPattern=FillPattern.Solid),
          Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={153,204,0},
          fillColor={153,204,0},
          fillPattern=FillPattern.Solid)}),
            Diagram(coordinateSystem(preserveAspectRatio=false)));
end VLEBoundary;

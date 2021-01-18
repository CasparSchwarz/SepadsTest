within TransHeat.WillBeRemoved;
model GasBoundary_DO_NOT_USE "Gas boundary"
  extends Components.Boundaries.BaseClasses.partialBoundary;

  //
  // Definition of parameters
  //
  parameter Boolean use_phi = false
    "= true, if relative humidity is used as input; =false, if only mass 
    fractions are used as inputs"
    annotation (Dialog(tab="General", group="Boundary Type"));

  parameter Boolean use_phiInput = false
    "=true, if phi is defined by input"
    annotation(Dialog(tab="General",group="Mass fraction",
               enable = use_phi));
  parameter Real phi(unit="1")= 55
    "Relative humidty at boundary"
    annotation(Dialog(tab="General",group="Mass fraction",
      enable = use_phi and not use_phiInput));
  parameter Boolean use_xiInput = false
    "=true, if xi is defined by input"
    annotation(Dialog(tab="General",group="Mass fraction"));
  parameter Modelica.SIunits.MassFraction xi[gasType.nc]=
    gasType.defaultMixingRatio
    "Mass fraction at boundary"
    annotation(Dialog(tab="General",group="Mass fraction",
      enable = not use_xiInput));

  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1
    "Gas type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of media models
  //
  TILMedia.Gas_ph gas_ph(
    final gasType=gasType,
    final p=port.p,
    final h=h_internal,
    final xi = xi_mediaObject_internal,
    final phi(start=0.2),
    final computeTransportProperties=false)
    "For calculation of specific enthalpy if temperature is used as input"
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));

  TILMedia.Gas_pT gas_pT(
    final gasType=gasType,
    final p=port.p,
    final T=T_mediaObject_internal,
    final xi = xi_mediaObject_internal,
    final phi(start=0.2),
    final computeTransportProperties=false)
    "For calculation of mass fractions"
    annotation (Placement(transformation(extent={{-10,-40},{10,-20}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.GasPort port(
    final gasType=gasType)
    "VLE port"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Interfaces.RealInput xi_input[vleType.nc](final unit="kg/kg") if
    use_xiInput
    "Input for mass fraction"
    annotation(Placement(transformation(extent={{-120,-80},{-80,-40}}),
               iconTransformation(extent={{-22,-70},{-2,-50}})));
  Modelica.Blocks.Interfaces.RealInput phi_input(final unit="1") if
    use_phiInput
    "Input for relative humidity"
    annotation(Placement(transformation(extent={{-120,-110},{-80,-70}}),
              iconTransformation(extent={{-22,-70},{-2,-50}})));

protected
  Modelica.Blocks.Interfaces.RealInput h_fixed_T(final unit="J/kg")=
    gas_pT.h if not use_h and not use_hInput
    "Fixed specific enthalpy input";
  Modelica.Blocks.Interfaces.RealInput xi_fixed[gasType.nc](final unit="kg/kg")=
    xi if not use_xiInput
    "Fixed mass fractions input";
  Modelica.Blocks.Interfaces.RealInput phi_fixed(final unit="1")=
    phi if not use_phiInput
    "Fixed relative humidity input";

  Modelica.Blocks.Interfaces.RealOutput xi_internal[gasType.nc](final unit="kg/kg")
    "Mass fractions at boundary";
  Modelica.Blocks.Interfaces.RealOutput phi_internal(final unit="1")
    "Relative humidity at boundary";

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T_mediaObject_internal=
    if use_h then gas_ph.T else T_internal
    "Temperature of media objects";
  Real xi_mediaObject_internal[gasType.nc-1](final unit="kg/kg")
    "Mass fractions of media objects";
  Real fractionSum(final unit="kg/kg")
    "Fraction sum";

equation
  //
  // Definition of fluid properties at port
  //
  if boundaryType == Internals.Types.Boundary.Pressure then
    port.p = p_internal
      "Potential variable: pressure";
  else
    port.m_flow = m_flow_internal
      "Flow variable: mass flow";
  end if;

  port.h_outflow = h_internal
    "Stream variable: specific enthalpy";
  port.xi_outflow = xi_mediaObject_internal
    "Stream variable: specific enthalpy";

  if use_phi and (gasType.nc>1) then
    //
    // Use phi and xi as inputs
    //
    assert(gasType.condensingIndex>0,
      "To set phi, vapour-gas mixture is required (i.e. one condensing component)");

    //
    // Use phi and xi_dryGass
    //
    gas_pT.phi = phi_internal
      "Set relative humidity of media object";
    fractionSum = sum(xi_internal) -
      xi_internal[max(gasType.condensingIndex,1)]
      "Dry gas fraction sum";

    for i in 1:(gasType.nc-2) loop
      if i<gasType.condensingIndex then
        gas_pT.xi_dryGas[i] = xi_internal[i]/fractionSum
          "Component index befor condensing index";
      else
        gas_pT.xi_dryGas[i] = xi_internal[i+1]/fractionSum
          "Component index after condensing index";
      end if;
    end for;

  else
    //
    // Use only xi as input
    //
    xi_mediaObject_internal = xi_internal[1:end-1]/fractionSum
      "Set mass fractions of media object";
    fractionSum = sum(xi_internal)
      "Dummy value";

  end if;

  //
  // Definition of connectors
  //
  connect(h_fixed_T,h_internal);
  connect(xi_fixed,xi_internal);
  connect(xi_input,xi_internal);
  connect(phi_fixed,phi_internal);
  connect(phi_input,phi_internal);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid)}),
            Diagram(coordinateSystem(preserveAspectRatio=false)));
end GasBoundary_DO_NOT_USE;

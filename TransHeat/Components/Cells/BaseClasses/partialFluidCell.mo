within TransHeat.Components.Cells.BaseClasses;
partial model partialFluidCell "Base model for all fluid cell models"

  //
  // Definition of general parameters
  //
  parameter Geometry.LiquidCellGeometry2
    cellGeometry
    "Cell geometry"
    annotation (Dialog(tab="General", group="Geometry"));

  //
  // Definition of parameters describing the medium
  //
  parameter Integer no_components = 1
    "Number of components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate=true,
                HideResult = true);
  parameter Boolean state_phxi = true
    "= true, if independent states are p, h, and xi; otherwise, independent states
     are p, T, and xi"
    annotation (Dialog(tab="Media", group="General"),
                choices(choice=true "p, h, and xi", choice=false "p, T, and xi"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of parameters describing the initialisation
  //
  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.Pressure pInitial= 1e5
    "Initial value for pressure"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.Temperature TInitial= 293.15
    "Initial value for temperature"
    annotation (Dialog(tab="Initialisation", group="Initial Values",
                       enable=not state_phxi),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.SpecificEnthalpy hInitial= 250e3
    "Initial value for temperature"
    annotation (Dialog(tab="Initialisation", group="Initial Values",
                       enable=state_phxi),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.MassFraction[no_components-1] xiInitial=
    fill(1/no_components, no_components-1)
    "Initial values for independent mass fractions"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of parameters describing advanced options
  //
  parameter Boolean steadyStateContinuity = false
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Conservation Equations"));
  parameter Boolean steadyStateEnergy = false
    "Handling of the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Conservation Equations"));
  parameter Boolean neglectVdpdt = false
    "Neglect term V*der(p) in the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Conservation Equations"));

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
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure p(
    start = pInitial,
    fixed = fixed_startValues)
    "Pressure of fluid in cell";
  Modelica.SIunits.Temperature T(
    start = TInitial,
    fixed = not state_phxi and fixed_startValues)
    "Temperature of fluid in cell";

  Modelica.SIunits.Density rho
    "Density of fluid in cell";
  Real drho_dtau(unit="kg/(m3.s)")
    "Derivative of density of fluid in cell with respect to time";

  Modelica.SIunits.SpecificEnthalpy h(
    start = hInitial,
    fixed = state_phxi and fixed_startValues)
    "Temperature of fluid in cell";

  Modelica.SIunits.Mass mass
    "Mass of fluid in cell";
  Modelica.SIunits.MassFraction[no_components-1] xi(
    start = xiInitial,
    fixed = fixed_startValues)
    "Mass fractions of fluid in cell";

  //
  // Definition of connectors
  //
  Connectors.Thermal.Port_a heatPort
    "Heat port of cell"
    annotation (Placement(transformation(extent={{-10,50},{10,70}}),
                iconTransformation(extent={{-10,50},{10,70}})));

  replaceable Connectors.BaseClasses.partialMediaConnector port_a(
    final no_components=no_components)
    "Inlet fluid port at design direction"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  replaceable Connectors.BaseClasses.partialMediaConnector port_b(
    final no_components=no_components)
    "Outlet fluid port at design direction"
    annotation (Placement(transformation(extent={{42,-10},{62,10}})));

equation
  //
  // Momentum balance
  //
  p = port_a.p
    "No pressure drop within cell (i.e., homogenous volume)";
  p = port_b.p
    "No pressure drop within cell (i.e., homogenous volume)";

  //
  // Mass balance
  //
  mass = rho*cellGeometry.volume
    "Fluid mass in cell";

  if steadyStateContinuity then
    drho_dtau = 0
      "No change of density wrt. time";
    port_a.m_flow + port_b.m_flow = 0
      "Steady state mass balance";
  else
    // Im finalen Medienmodell, dass von hier erbt?!
//     drho_dtau = VLE.drhodh_pxi*der(h) + VLE.drhodp_hxi*der(p) + VLE.drhodxi_ph*der(xi)
//       "Change of density wrt. time";
    port_a.m_flow + port_b.m_flow = drho_dtau*cellGeometry.volume
      "Non-steady state mass balance";
  end if;

  if avoid_events then
    der(xi) = 1/mass*(
      port_a.m_flow*(noEvent(actualStream(port_a.xi_outflow))-xi) +
      port_b.m_flow*(noEvent(actualStream(port_b.xi_outflow))-xi))
      "Mass balances of independent components";

  else
    der(xi) = 1/mass*(
      port_a.m_flow*(actualStream(port_a.xi_outflow)-xi) +
      port_b.m_flow*(actualStream(port_b.xi_outflow)-xi))
      "Mass balances of independent components";

  end if;

  port_a.xi_outflow = xi
    "Mass fraction leaving port A (i.e., homogenous volume)";
  port_b.xi_outflow = xi
    "Mass fraction leaving port B (i.e., homogenous volume)";

  //
  // Energy balance
  //
  if steadyStateEnergy then
    //
    // Energy balance explicitly written for both flow direction
    //
    0 = port_a.m_flow*inStream(port_a.h_outflow) +
      port_b.m_flow*port_b.h_outflow + heatPort.Q_flow
      "Design flow direction A-->B";
    0 = port_b.m_flow*inStream(port_b.h_outflow) +
      port_a.m_flow*port_a.h_outflow + heatPort.Q_flow
      "Reverse design flow direction B-->A";

    if avoid_events then
      h = if port_a.m_flow > 0 then port_b.h_outflow else port_a.h_outflow
        "Specific enthalpy depends on flow direction";

    else
      h = noEvent(if port_a.m_flow > 0 then
        port_b.h_outflow else port_a.h_outflow)
        "Specific enthalpy depends on flow direction";

    end if;

  else
    //
    // Energy balance is not explicitly written for both flow direction
    //
    if state_phxi then
      //
      // Independent states are p, h, and xi
      //
      if not neglectVdpdt then
        //
        // Full energy balance
        //
        if avoid_events then
          der(h) = 1/mass*(
            port_a.m_flow*(noEvent(actualStream(port_a.h_outflow)) - h) +
            port_b.m_flow*(noEvent(actualStream(port_b.h_outflow)) - h) +
            cellGeometry.volume*der(p) +
            heatPort.Q_flow)
            "Energy balance";

        else
          der(h) = 1/mass*(
            port_a.m_flow*(actualStream(port_a.h_outflow) - h) +
            port_b.m_flow*(actualStream(port_b.h_outflow) - h) +
            cellGeometry.volume*der(p) +
            heatPort.Q_flow)
            "Energy balance";

        end if;

      else
        //
        // Simplified energy balance
        //
        if avoid_events then
          der(h) = 1/mass*(
            port_a.m_flow*(noEvent(actualStream(port_a.h_outflow)) - h) +
            port_b.m_flow*(noEvent(actualStream(port_b.h_outflow)) - h) +
            heatPort.Q_flow)
            "Simplified energy balance: dpdt*volume neglected.";

        else
          der(h) = 1/mass*(
            port_a.m_flow*(actualStream(port_a.h_outflow) - h) +
            port_b.m_flow*(actualStream(port_b.h_outflow) - h) +
            heatPort.Q_flow)
            "Simplified energy balance: dpdt*volume neglected.";

        end if;
      end if;

      port_a.h_outflow = h
        "Specific enthalpy leaving port A (i.e., homogenous volume)";
      port_b.h_outflow = h
        "Specific enthalpy leaving port B (i.e., homogenous volume)";

    end if;
  end if;

  //
  // Thermal boundary
  //
  T = heatPort.T
    "Temperature of fluid in cell";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-100,100},{-80,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,-20},{-80,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-80},{-20,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,-80},{100,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,100},{40,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,40},{-20,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,-20},{40,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,40},{100,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-90,90},{30,90},{90,30},{90,-90},{30,-30},{-90,-30},{-90,90},
              {-30,30},{-30,-90},{90,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-30,30},{92,30}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-90,-30},{-30,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{30,90},{30,-30}},
          color={0,0,0},
          thickness=0.5)}), Diagram(coordinateSystem(preserveAspectRatio=false)));
end partialFluidCell;

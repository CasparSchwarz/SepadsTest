within TransHeat.WillBeRemoved;
package Liquid "Package containing liquid cells"
  extends Internals.ClassTypes.ComponentPackage;
  model LiquidCell "Model for liquid cell"

    //
    // Definition of parameters
    //
    parameter Boolean fixed_startValues = true
      "= true, if fixed start values are assumed for state variables"
      annotation(Dialog(group = "General", tab = "Initialisation"));

    parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
      "Start value for mass flow rate"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Modelica.SIunits.Temperature TInitial = 283.15
      "Initial value for fluid temperature"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Modelica.SIunits.MassFraction[liquidType.nc-1] xiInitial=
      liquidType.xi_default
      "Initial value for mass fraction"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

    parameter Boolean steadyStateContinuity = true
      "Handling of the continuity equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));
    parameter Boolean steadyStateEnergy = false
      "Handling of the energy equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));

    //
    // Definition of inner parameters
    //
    inner parameter TILMedia.LiquidTypes.BaseLiquid
      liquidType = sim.liquidType1
      "Liquid type"
      annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                 choice = sim.liquidType1 "Liquid 1 as defined in SIM",
                 choice = sim.liquidType2 "Liquid 2 as defined in SIM",
                 choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

    inner parameter LiquidCellGeometry cellGeometry "Cell geometry"
      annotation (Dialog(tab="General", group="Geometry"));

    //
    // Definition of final parameters and constants
    //
    final parameter Boolean computeTransportProperties=
      heatTransfer.computeTransportProperties or
      pressureDrop.computeTransportProperties
      "Compute transport propertiers of heat transfer fluid";

    //
    // Definition of system information manager
    //
  protected
    outer TIL.SystemInformationManager sim
      "System information manager"
       annotation(Placement(transformation(extent={{80,80},{100,100}},rotation=0)));

    //
    // Definition of models
    //
  public
    replaceable model HeatTransferModel =
      TransHeat.WillBeRemoved.Liquid.Liquid.ConstantAlphaA
      constrainedby
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialLiquidHeatTransfer
      "Liquid heat transfer model"
      annotation(Dialog(tab = "General",
                        group = "Heat transfer and pressure drop"),
                 choices(choice(redeclare model HeatTransferModel =
              TransHeat.WillBeRemoved.Liquid.Liquid.ConstantAlpha
                           "Liquid Cell | Constant alpha for one fluid cell"),
                         choice(redeclare model HeatTransferModel =
              TransHeat.WillBeRemoved.Liquid.Liquid.ConstantAlphaA
                           "Liquid Cell | Constant alphaA for one fluid cell")));

    replaceable model PressureDropModel =
      TransHeat.WillBeRemoved.PressureDrop.Liquid.ZeroPressureDrop
      constrainedby
      TransHeat.WillBeRemoved.PressureDrop.BaseClasses.PartialLiquidPressureDrop
      "Liquid pressure drop model"
      annotation(Dialog(tab = "General",
                        group = "Heat transfer and pressure drop"),
                 choices(choice(redeclare model PressureDropModel =
              TransHeat.WillBeRemoved.PressureDrop.Liquid.ZeroPressureDrop
                           "Liquid Cell | Zero pressure drop (e.g. 0 Pa)")));

    //
    // Instantiation of models
    //
     HeatTransferModel heatTransfer
       "Heat transfer model for heat transfer between wall and heat transfer fluid"
       annotation(Placement(transformation(extent={{-10,20},{10,40}}, rotation=0)));

    PressureDropModel pressureDrop
       "Pressure drop model for heat transfer fluid"
       annotation(Placement(transformation(extent={{-10,-40},{10,-20}}, rotation=0)));

    //
    // Definition of media models
    //
    TILMedia.Liquid_pT liquid(
      final p = (portA.p + portB.p)/2,
      final T = T,
      final xi = xi,
      final liquidType = liquidType,
      final computeTransportProperties = computeTransportProperties)
      "Liquid fluid properties in center of cell"
       annotation(Placement(transformation(extent={{-10,-10},{10,10}}, rotation=0)));

    //
    // Definition of connectors
    //
    TIL.Connectors.LiquidPort portA(
      final liquidType = liquidType,
      m_flow(final start = m_flowInitial))
      "Fluid port A"
      annotation(Placement(transformation(extent={{-80,-10},{-60,10}}, rotation=0),
          iconTransformation(extent={{-80,-10},{-60,10}})));

    TIL.Connectors.LiquidPort portB(
      final liquidType = liquidType,
      m_flow(final start = -m_flowInitial))
      "Fluid port B"
      annotation(Placement(transformation(extent={{40,-10},{60,10}},  rotation=0),
          iconTransformation(extent={{40,-10},{60,10}})));

    TIL.Connectors.HeatPort heatPort
      "Heat port"
      annotation(Placement(transformation(extent={{-10,50},{10,70}},  rotation=0),
          iconTransformation(extent={{-10,50},{10,70}})));

    //
    // Definition of variables
    //
    Modelica.SIunits.Temperature T(
      start = TInitial,
      fixed = fixed_startValues)
      "Mean Temperature of liquid in cell";

    Modelica.SIunits.MassFraction[liquidType.nc-1] xi(
      start = xiInitial,
      fixed = fixed_startValues)
      "Mass fraction of liquid in cell";

    Modelica.SIunits.Mass mass
      "Mass of liquid in cell";

    //
    // Definition of inner variables
    //
    inner Modelica.SIunits.MassFlowRate mdotHydraulic(
      start = m_flowInitial/cellGeometry.nParallelHydraulicFlows)
      "Hydraulic mass flow rate";

    inner Modelica.SIunits.HeatFlowRate QdotHydraulic
      "Hydraulic heat flow rate";

    inner Modelica.SIunits.Temperature wallTemperature
      "Wall temperature";

    inner TILMedia.Internals.PropertyRecord properties(
      final d = liquid.d,
      final h = liquid.h,
      final p = liquid.p,
      final s = 0.0,
      final T = liquid.T,
      final cp = liquid.cp,
      final transp = liquid.transp)
      "Fluid property record for calculation of transport phenomena"
      annotation(Placement(transformation(extent={{80,-100},{100,-80}},rotation=0)));

  equation
    //
    // Momentum balance
    //
    portA.p - portB.p = pressureDrop.pressureDrop
      "Momentum balance";

    //
    // Energy balance
    //
    if steadyStateEnergy then
      //
      // Energy balance depends on flow direction
      //
      0 = -inStream(portA.h_outflow) +
        portB.h_outflow + heatPort.Q_flow/portB.m_flow
        "Flow direction A-->B";
      0 = -inStream(portB.h_outflow) +
        portA.h_outflow + heatPort.Q_flow/portA.m_flow
        "Flow direction B-->A";

      liquid.h = if noEvent(portA.m_flow > 0) then portA.h_outflow else
        portB.h_outflow
        "Specific enthalpy depends on flow direction";

    else
      //
      // Energy balance does not depend on flow direction
      //
      liquid.cp*der(T) = 1/mass*
        (portA.m_flow*(noEvent(actualStream(portA.h_outflow)) - liquid.h) +
         portB.m_flow*(noEvent(actualStream(portB.h_outflow)) - liquid.h) +
         heatPort.Q_flow)
        "Energy balance: dpdt*volume neglected.";

        portA.h_outflow = liquid.h
          "Specific enthalpy at port A";
        portB.h_outflow = liquid.h
          "Specific enthalpy at port B";
    end if;

    //
    // Mass balance
    //
    if steadyStateContinuity then
      portA.m_flow + portB.m_flow = 0
        "Steady state balance";
    else
      portA.m_flow + portB.m_flow =
        -liquid.beta * liquid.d * der(T) * cellGeometry.volume
        "Non-steady state balance";
    end if;

    der(xi) = 1/mass*(
      portA.m_flow*(noEvent(actualStream(portA.xi_outflow))-xi) +
      portB.m_flow*(noEvent(actualStream(portB.xi_outflow))-xi))
      "Component mass balance";

    portA.xi_outflow = xi
      "Mass fraction at port A: No distinction of flow direction";
    portB.xi_outflow = xi
      "Mass fraction at port A: No distinction of flow direction";

    mdotHydraulic = (portA.m_flow/cellGeometry.nParallelHydraulicFlows -
      portB.m_flow/cellGeometry.nParallelHydraulicFlows)/2
      "Hydraulic mass flow rate: for arithemtic value we use -";
    mass = liquid.d*cellGeometry.volume
      "Liquid mass in cell";

    //
    // Calculation of heat flow
    //
    wallTemperature = heatPort.T
      "Wall temperature";

    heatPort.Q_flow = heatTransfer.alphaA*(heatPort.T - T)
      "Heat flow rate between fluid and heat port";
    QdotHydraulic = heatPort.Q_flow/cellGeometry.nParallelHydraulicFlows
      "Hydraulic heat flow rate";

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
            thickness=0.5)}),
      Protection(access=Access.packageDuplicate),
      Diagram(graphics={Line(
            points={{-70,-80},{70,-80}},
            color={0,0,0},
            arrow={Arrow.None,Arrow.Filled},
            thickness=1), Text(
            extent={{-60,-60},{60,-80}},
            lineColor={0,0,0},
            lineThickness=1,
            fillColor={255,255,255},
            fillPattern=FillPattern.Solid,
            textString="Design direction")}));
  end LiquidCell;

  package Liquid "Package containing heat transfer models for liquid cells"
    extends Internals.ClassTypes.ModelPackage;
    model ConstantAlpha
      "Liquid Cell | Constant alpha for one fluid cell"
      extends
        Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialLiquidHeatTransfer(
          final computeTransportProperties=false, final useAlphaAState=false);

      //
      // Definition of parameters
      //
      parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
        "Constant value for alpha for one liquid cell"
        annotation (Dialog(tab="General",group="Heat Transfer"));

    equation
      alphaA = constantAlpha*cellGeometry.heatTransferArea
        "Calculation of heat transfer";

    end ConstantAlpha;

    model ConstantAlphaA
      "Liquid Cell | Constant alphaA for one fluid cell"
      extends
        Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialLiquidHeatTransfer(
          final computeTransportProperties=false, final useAlphaAState=false);

      //
      // Definition of parameters
      //
      parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
        "Constant value for alphaA"
        annotation (Dialog(tab="General",group="Heat Transfer"));

    equation
      alphaA = constantAlphaA
        "Calculation of heat transfer";

    end ConstantAlphaA;
  end Liquid;
end Liquid;

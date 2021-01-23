within TransHeat.WillBeRemoved;
package VLE "Package containing VLE cells"
  extends Internals.ClassTypes.ComponentPackage;
  model VLECell "Model for VLE cell"

    //
    // Definition of parameters
    //
    parameter String m_flow_hydraulic_position = "Center"
      "Position of hydraulic mass flow of VLE cell"
      annotation(Dialog(tab = "General",
                        group = "Heat transfer and pressure drop"), choices(
                 choice="Center" "Average hydraulic mass flow",
                 choice="VLE port A" "Hydraulic mass flow at VLE port A",
                 choice="VLE port B" "Hydraulic mass flow at VLE port B"));

    parameter Boolean computeVLEAdditionalProperties=false
      "Compute detailed vapor liquid equilibrium properties"
      annotation (Dialog(tab="SIM", group="SIM"));

    parameter Boolean fixed_startValues = true
      "= true, if fixed start values are assumed for state variables"
      annotation(Dialog(group = "General", tab = "Initialisation"));

    parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
      "Start value for mass flow rate"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Modelica.SIunits.Pressure pInitial = 0.5e5
      "Initial value for fluid pressure"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Modelica.SIunits.SpecificEnthalpy hInitial=
      TILMedia.VLEFluidFunctions.vapourSpecificEnthalpy_phxi(p=pInitial, h=3e6,
      vleFluidType=vleType)+250
      "Initial value for fluid specific enthalpy: Start slightly overheated!"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Modelica.SIunits.MassFraction[vleType.nc-1] xiInitial=
      vleType.xi_default
      "Initial value for mass fraction"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

    parameter Boolean steadyStateContinuity = false
      "Handling of the continuity equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));
    parameter Boolean steadyStateEnergy = false
      "Handling of the energy equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));
    parameter Boolean neglectVdpdt = false
      "Neglect term V*der(p) in the energy equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));

    //
    // Definition of inner parameters
    //
    inner parameter TILMedia.VLEFluidTypes.BaseVLEFluid
      vleType = sim.vleFluidType1
      "Liquid type"
      annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                 choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
                 choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
                 choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

    inner parameter VLECellGeometry cellGeometry "Cell geometry"
      annotation (Dialog(tab="General", group="Geometry"));

    //
    // Definition of final parameters and constants
    //
    final parameter Boolean computeTransportProperties=
      heatTransfer.computeTransportProperties or
      pressureDrop.computeTransportProperties
      "Compute transport propertiers of heat transfer fluid";
    final parameter Boolean computeVLETransportProperties=computeTransportProperties
      "Compute detailed vapor liquid equilibrium transport properties";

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
      TransHeat.WillBeRemoved.VLE.VLE.ConstantAlphaA
      constrainedby
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialVLEHeatTransfer
      "VLE heat transfer model"
      annotation(Dialog(tab = "General",
                        group = "Heat transfer and pressure drop"),
                 choices(choice(redeclare model HeatTransferModel =
              TransHeat.WillBeRemoved.VLE.VLE.ConstantAlpha
                           "VLE Cell | Constant alpha for one fluid cell"),
                         choice(redeclare model HeatTransferModel =
              TransHeat.WillBeRemoved.VLE.VLE.ConstantAlphaA
                           "VLE Cell | Constant alphaA for one fluid cell")));

    replaceable model PressureDropModel =
      TransHeat.WillBeRemoved.PressureDrop.VLE.ZeroPressureDrop
      constrainedby
      TransHeat.WillBeRemoved.PressureDrop.BaseClasses.PartialVLEPressureDrop
      "VLE pressure drop model"
      annotation(Dialog(tab = "General",
                        group = "Heat transfer and pressure drop"),
                 choices(choice(redeclare model PressureDropModel =
              TransHeat.WillBeRemoved.PressureDrop.VLE.ZeroPressureDrop
                           "VLE Cell | Zero pressure drop (e.g. 0 Pa)")));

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
    TILMedia.VLEFluid_ph VLE(
      final vleFluidType=vleType,
      final computeTransportProperties=computeTransportProperties,
      final computeVLEAdditionalProperties=computeVLEAdditionalProperties,
      final computeVLETransportProperties=computeVLETransportProperties,
      final deactivateTwoPhaseRegion=false,
      final p=p,
      final h=h,
      final xi=xi)
      "VLE fluid properties in center of cell"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}}, rotation=0)));

    //
    // Definition of connectors
    //
    TIL.Connectors.VLEFluidPort portA(
      final vleFluidType=vleType,
      final h_limit=-1e6,
      m_flow(final start = m_flowInitial))
      "Fluid port A"
      annotation(Placement(transformation(extent={{-80,-10},{-60,10}}, rotation=0),
          iconTransformation(extent={{-80,-10},{-60,10}})));

    TIL.Connectors.VLEFluidPort portB(
      final vleFluidType=vleType,
      final h_limit=-1e6,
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
    Modelica.SIunits.Pressure p(
      start = pInitial,
      fixed = fixed_startValues)
      "Pressure of fluid in cell";
    Modelica.SIunits.SpecificEnthalpy h(
      start = hInitial,
      fixed = fixed_startValues)
      "Temperature of fluid in cell";
    Modelica.SIunits.MassFraction[vleType.nc-1] xi(
      start = xiInitial,
      fixed = fixed_startValues)
      "Mass fractions of fluid in cell";

    Real drhodt(unit="kg/(m3.s)")
      "Derivative of density by time";
    Modelica.SIunits.Mass mass
      "Mass of fluid in cell";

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
      final d=VLE.d,
      final h=VLE.h,
      final p=VLE.p,
      final s=VLE.s,
      final T=VLE.T,
      final cp=VLE.cp,
      final q=VLE.q,
      final transp=VLE.transp,
      final VLE=TILMedia.Internals.VLERecordSimple(
        p_l=VLE.VLE.p_l,
        p_v=VLE.VLE.p_v,
        T_l=VLE.VLE.T_l,
        T_v=VLE.VLE.T_v,
        d_l=VLE.VLE.d_l,
        d_v=VLE.VLE.d_v,
        h_l=VLE.VLE.h_l,
        h_v=VLE.VLE.h_v,
        s_l=VLE.VLE.s_l,
        s_v=VLE.VLE.s_v),
      final VLETransp=VLE.VLETransp,
      final crit=VLE.crit)
      "Fluid property record for calculation of transport phenomena"
      annotation (Placement(transformation(extent={{80,-100},{100,-80}}, rotation=0)));

  equation
    //
    // Momentum balance
    //
    p = (portA.p+portB.p)/2
      "VLE pressure: Average value";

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

      VLE.h = if noEvent(portA.m_flow > 0) then portA.h_outflow else portB.h_outflow
        "Specific enthalpy depends on flow direction";

    else
      //
      // Energy balance does not depend on flow direction
      //
      if not neglectVdpdt then
        der(h) = 1/mass*(
          portA.m_flow*(noEvent(actualStream(portA.h_outflow)) - VLE.h) +
          portB.m_flow*(noEvent(actualStream(portB.h_outflow)) - VLE.h) +
          cellGeometry.volume*der(p) +
          heatPort.Q_flow)
          "Energy balance";

      else
        der(h) = 1/mass*(
          portA.m_flow*(noEvent(actualStream(portA.h_outflow)) - VLE.h) +
          portB.m_flow*(noEvent(actualStream(portB.h_outflow)) - VLE.h) +
          heatPort.Q_flow)
          "Energy balance: dpdt*volume neglected.";

      end if;

      portA.h_outflow =VLE.h
        "Specific enthalpy at port A";
      portB.h_outflow =VLE.h
        "Specific enthalpy at port B";
    end if;

    //
    // Mass balance
    //
    if steadyStateContinuity then
      drhodt = 0
        "No change of density wrt. time";
      portA.m_flow + portB.m_flow = 0
        "Steady state balance";
    else
      drhodt = VLE.drhodh_pxi*der(h) + VLE.drhodp_hxi*der(p) + VLE.drhodxi_ph*der(xi)
        "Change of density wrt. time";
      portA.m_flow + portB.m_flow = drhodt*cellGeometry.volume
        "Non-steady state balance";
    end if;

    der(xi) = 1/mass*(
      portA.m_flow*(noEvent(actualStream(portA.xi_outflow))-xi) +
      portB.m_flow*(noEvent(actualStream(portB.xi_outflow))-xi))
      "Component mass balance";

    portA.xi_outflow = xi
      "Mass fraction leaving port A: No distinction of flow direction";
    portB.xi_outflow = xi
      "Mass fraction leaving port B: No distinction of flow direction";

    if m_flow_hydraulic_position=="VLE port A" then
      mdotHydraulic = portA.m_flow
        "Calculate pressure drop with mass flow at VLE port A";
    elseif m_flow_hydraulic_position=="VLE port B" then
      mdotHydraulic = portB.m_flow
        "Calculate pressure drop with mass flow at VLE port B";
    else
      mdotHydraulic = (portA.m_flow/cellGeometry.nParallelHydraulicFlows -
        portB.m_flow/cellGeometry.nParallelHydraulicFlows)/2
        "Hydraulic mass flow rate: for arithemtic value we use -";
    end if;

    mass =VLE.d*cellGeometry.volume
      "Fluid mass in cell";

    //
    // Calculation of heat flow
    //
    wallTemperature = heatPort.T
      "Wall temperature";

    heatPort.Q_flow = heatTransfer.alphaA*(heatPort.T - VLE.T)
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
  end VLECell;

  package VLE "Package containing heat transfer models for VLE cells"
    extends Internals.ClassTypes.ModelPackage;
    model ConstantAlpha "VLE Cell | Constant alpha for one fluid cell"
      extends
        Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialVLEHeatTransfer(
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

    model ConstantAlphaA "VLE Cell | Constant alphaA for one fluid cell"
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
  end VLE;
end VLE;

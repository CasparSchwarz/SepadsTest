within TransHeat.WillBeRemoved;
package WorkingPair "Package containing workin pair cells"
  extends Internals.ClassTypes.ComponentPackage;
  model BinaryWorkingPairCell_Superposition
    "Model for multicomponent working pair cell using superposition approach"

    //
    // Definition of parameters
    //
    final parameter Integer n_components = 2
      "Number of components of coadsorption"
      annotation(Dialog(tab="General",group="General"));

    parameter Modelica.SIunits.Mass m_sorbent = 2.5
      "Mass of dry sorbent"
      annotation(Dialog(tab="General",group="Working Pair"));
    parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
      "Constant heat capacity of sorbent"
      annotation(Dialog(tab="General",group="Working Pair"));

    parameter Boolean type_initial = true
      "= true, if xInitial is used otherwise pInitial is used"
      annotation(Dialog(group = "General", tab = "Initialisation"),
        choices(choice=true "Use loading (x) as initilization parameter",
        choice=false "Use pressure (p) as initilization parameter"));

    parameter Modelica.SIunits.Pressure[n_components] pInitial=
      fill(100,n_components)
      "Initial value for equilibrium pressure"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation",
        enable = not type_initial));
    parameter Modelica.SIunits.Temperature TInitial = 298.15
      "Initial value for equilibrium temperature"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
    parameter Real[n_components] xInitial(unit="kg/kg")=
      fill(0.2,n_components)
      "Initial value for equilibrium loading"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"),
        enable = type_initial);

    parameter Boolean use_state_pT = false
      "= true, if sorptive is calculated by p and T (may be numerically difficult)"
      annotation(Dialog(tab="Advanced",group="Fluid properties"));

    parameter Boolean use_stateLimiter = true
      "= true, if limiter is used for pressure of media object *_pT"
      annotation(Dialog(group = "Numerics", tab = "Advanced",
        enable = use_state_pT));

    parameter Modelica.SIunits.Pressure p_min = 10
      "Minimal pressure used as state variable for *_pT media models"
      annotation(Dialog(tab = "Advanced", group = "Limits",
        enable = use_state_pT and use_stateLimiter));

    parameter Boolean steadyStateContinuity = false
      "Handling of the continuity equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));

    parameter TILMedia.VLEFluidTypes.BaseVLEFluid
      vleType1 = sim.vleFluidType1
      "VLE type of component 1"
      annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                 choice = sim.liquidType1 "Liquid 1 as defined in SIM",
                 choice = sim.liquidType2 "Liquid 2 as defined in SIM",
                 choice = sim.liquidType3 "Liquid 3 as defined in SIM"));
    parameter TILMedia.VLEFluidTypes.BaseVLEFluid
      vleType2 = sim.vleFluidType2
      "VLE type of component 2"
      annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                 choice = sim.liquidType1 "Liquid 1 as defined in SIM",
                 choice = sim.liquidType2 "Liquid 2 as defined in SIM",
                 choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  protected
    final parameter TILMedia.VLEFluidTypes.BaseVLEFluid[n_components]
      vleTypes = {vleType1, vleType2}
      "VLE types of components";

    //
    // Definition of system information manager
    //
    outer TIL.SystemInformationManager sim
      "System information manager"
       annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                    rotation=0)));

    //
    // Definition of models
    //
  public
    replaceable model WorkingPair_comp1 =
      WillBeRemoved.Media_RS.H2O_Silicagel123_Henninger
      constrainedby WillBeRemoved.Media_RS.partialWorkingPair(
      final x_adsorpt=x[1],
      final T_adsorpt=T,
      final c_sorbent=c_sorbent,
      final use_pInitial=not type_initial,
      final pInitial=pInitial[1],
      final vleType=vleType1,
      final use_state_pT=use_state_pT,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min)
      "Working pair model of first component"
      annotation(Dialog(tab="General",group="Working Pair"),
        choicesAllMatching = true);

    replaceable model WorkingPair_comp2 =
      WillBeRemoved.Media_RS.EtOH_Silicagel_LambertEtAl
      constrainedby WillBeRemoved.Media_RS.partialWorkingPair(
      final x_adsorpt=x[2],
      final T_adsorpt=T,
      final c_sorbent=c_sorbent,
      final use_pInitial=not type_initial,
      final pInitial=pInitial[2],
      final vleType=vleType2,
      final use_state_pT=use_state_pT,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min)
      "Working pair model of second component"
      annotation(Dialog(tab="General",group="Working Pair"),
        choicesAllMatching = true);

    //
    // Instantiation of models
    //
    WorkingPair_comp1 workingPair_comp1 "Working pair model of first component"
      annotation (Placement(transformation(extent={{-50,-30},{-30,-10}})));
    WorkingPair_comp2 workingPair_comp2 "Working pair model of second component"
      annotation (Placement(transformation(extent={{10,-30},{30,-10}})));

    //
    // Definition of media models
    //
    TILMedia.VLEFluid_dT sorptive_comp1_dvT(
      final vleFluidType=vleType1,
      final d=sorptive_comp1_dvT.VLE.d_v,
      final T=T,
      final interpolateTransportProperties=true,
      final computeSurfaceTension=true) if not use_state_pT
      "Sorptive 1 at gaseous phase"
      annotation (Placement(transformation(extent={{-50,28},{-30,48}})));
    TILMedia.VLEFluid_dT sorptive_comp2_dvT(
      final vleFluidType=vleType2,
      final d=sorptive_comp2_dvT.VLE.d_v,
      final T=T,
      final interpolateTransportProperties=true,
      final computeSurfaceTension=true) if not use_state_pT
      "Sorptive 2 at gaseous phase"
      annotation (Placement(transformation(extent={{10,28},{30,48}})));

    //
    // Definition of connectors
    //
    TIL.Connectors.VLEFluidPort[n_components] vlePortA(
      final vleFluidType=vleTypes,
      each final h_limit=-1e6)
      "VLE port A"
      annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
    TIL.Connectors.VLEFluidPort[n_components] vlePortB(
      final vleFluidType=vleTypes,
      each final h_limit=-1e6)
      "VLE port B"
      annotation (Placement(transformation(extent={{40,-10},{60,10}})));

    TIL.Connectors.HeatPort heatPortA
      "Heat port A"
      annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));
    TIL.Connectors.HeatPort heatPortB
      "Heat port B"
      annotation (Placement(transformation(extent={{-10,50},{10,70}})));

  protected
    Modelica.Blocks.Interfaces.RealInput h_sorptive_dvT_comp1(final unit="J/kg")=
      sorptive_comp1_dvT.h if not use_state_pT
      "Specific enthalpy of sorptive  calculated by state dvT";
    Modelica.Blocks.Interfaces.RealInput h_sorptive_pT_comp1(final unit="J/kg")=
      workingPair_comp1.h_sorptive if use_state_pT
      "Specific enthalpy of sorptive  calculated by state pT";
    Modelica.Blocks.Interfaces.RealOutput h_sorptive_comp1(final unit="J/kg")
      "Specific enthalpy of sorptive depending of state-approach";

    Modelica.Blocks.Interfaces.RealInput h_sorptive_dvT_comp2(final unit="J/kg")=
      sorptive_comp2_dvT.h if not use_state_pT
      "Specific enthalpy of sorptive  calculated by state dvT";
    Modelica.Blocks.Interfaces.RealInput h_sorptive_pT_comp2(final unit="J/kg")=
      workingPair_comp2.h_sorptive if use_state_pT
      "Specific enthalpy of sorptive  calculated by state pT";
    Modelica.Blocks.Interfaces.RealOutput h_sorptive_comp2(final unit="J/kg")
      "Specific enthalpy of sorptive depending of state-approach";

    //
    // Definition of outputs
    //
  public
    output Modelica.SIunits.Pressure[n_components] p
      "Equilibrium pressure of adsorbate"
      annotation(Dialog(tab="General",group="Outputs",enable=false));
    output Modelica.SIunits.Temperature T
      "Equilibrium temperature of adsorbate"
      annotation(Dialog(tab="General",group="Outputs",enable=false));
    output Real[n_components] x(unit="kg/kg")
      "Equilibrium loading of adsorbate"
      annotation(Dialog(tab="General",group="Outputs",enable=false));

  initial equation
    //
    // Check for initialisation type
    //
    if type_initial then
      x = xInitial;

    else
      p = pInitial;

    end if;

    T = TInitial;

  equation
    //
    // Momentum balance
    //
    p = {workingPair_comp1.p_adsorpt, workingPair_comp2.p_adsorpt}
      "Equilibrium pressure derived from isotherm";

    vlePortA[1].p = p[1]
      "No pressure loss";
    vlePortB[1].p = p[1]
      "No pressure loss";

    vlePortA[2].p = p[2]
      "No pressure loss";
    vlePortB[2].p = p[2]
      "No pressure loss";

    //
    // Energy balance
    //
    der(T) =1/(m_sorbent * (workingPair_comp1.dudT_x + workingPair_comp2.dudT_x -
      (n_components-1)*c_sorbent))*
      (vlePortA[1].m_flow*noEvent(actualStream(vlePortA[1].h_outflow)) -
       vlePortA[1].m_flow*workingPair_comp1.u_adsorpt +
       vlePortB[1].m_flow*noEvent(actualStream(vlePortB[1].h_outflow)) -
       vlePortB[1].m_flow*workingPair_comp1.u_adsorpt +
       vlePortA[2].m_flow*noEvent(actualStream(vlePortA[2].h_outflow)) -
       vlePortA[2].m_flow*workingPair_comp2.u_adsorpt +
       vlePortB[2].m_flow*noEvent(actualStream(vlePortB[2].h_outflow)) -
       vlePortB[2].m_flow*workingPair_comp2.u_adsorpt +
       heatPortA.Q_flow + heatPortB.Q_flow)
      "Energy balance assuming adsorbate = sorbens + adsorpt";

    vlePortA[1].h_outflow = h_sorptive_comp1
      "Assuming homogeneous working pair properties";
    vlePortB[1].h_outflow = h_sorptive_comp1
      "Assuming homogeneous working pair properties";

    vlePortA[2].h_outflow = h_sorptive_comp2
      "Assuming homogeneous working pair properties";
    vlePortB[2].h_outflow = h_sorptive_comp2
      "Assuming homogeneous working pair properties";

    //
    // Mass balance
    //
    if steadyStateContinuity then
      der(x) = fill(0, n_components)
        "Steady state balance";
    else
      der(x[1]) =1/m_sorbent*(vlePortA[1].m_flow + vlePortB[1].m_flow)
        "Mass balance of component 1 with loading as differential state";
      der(x[2]) =1/m_sorbent*(vlePortA[2].m_flow + vlePortB[2].m_flow)
        "Mass balance of component 2 with loading as differential state";
    end if;

    //
    // Heat ports
    //
    heatPortA.T = T
      "Trivial equation";
    heatPortB.T = T
      "Trivial equation";

    //
    // Connections
    //
    connect(h_sorptive_comp1, h_sorptive_dvT_comp1);
    connect(h_sorptive_comp1, h_sorptive_pT_comp1);
    connect(h_sorptive_comp2, h_sorptive_dvT_comp2);
    connect(h_sorptive_comp2, h_sorptive_pT_comp2);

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
            points={{-92,-30}},
            color={0,0,0},
            thickness=0.5),
          Line(
            points={{-90,-30},{-30,-90}},
            color={0,0,0},
            thickness=0.5),
          Line(
            points={{30,90},{30,-30}},
            color={0,0,0},
            thickness=0.5),
          Ellipse(
            extent={{-60,-40},{-48,-52}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-48,-32},{-36,-44}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-42,-48},{-30,-60}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-30,-36},{-18,-48}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-16,-32},{-4,-44}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{14,-38},{26,-50}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{32,-48},{44,-60}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{48,-64},{60,-76}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-22,-54},{-10,-66}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-74,-32},{-62,-44}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-44,-62},{-32,-74}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-28,-68},{-16,-80}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-14,-76},{-2,-88}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-2,-68},{10,-80}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{14,-76},{26,-88}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{12,-60},{24,-72}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{28,-74},{40,-86}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{26,-60},{38,-72}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{0,-36},{12,-48}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{44,-76},{56,-88}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{62,-74},{74,-86}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-78,88},{-66,76}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-52,88},{-40,76}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-62,80},{-50,68}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-46,72},{-34,60}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-46,58},{-34,46}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-32,52},{-20,40}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-26,66},{-14,54}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-32,84},{-20,72}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-18,88},{-6,76}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-4,84},{8,72}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{10,82},{22,70}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{28,72},{40,60}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{22,60},{34,48}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{8,60},{20,48}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-6,52},{6,40}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{-16,44},{-4,32}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{10,44},{22,32}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{24,46},{36,34}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{40,44},{52,32}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{44,56},{56,44}},
            lineColor={244,125,35},
            fillColor={244,125,35},
            fillPattern=FillPattern.Solid),
          Ellipse(
            extent={{58,46},{70,34}},
            lineColor={153,204,0},
            fillColor={153,204,0},
            fillPattern=FillPattern.Solid)}),                      Diagram(
          coordinateSystem(preserveAspectRatio=false), graphics={Line(
            points={{0,20},{0,-20}},
            color={0,0,0},
            arrow={Arrow.Open,Arrow.Open}), Text(
            extent={{-20,10},{20,-10}},
            lineColor={0,0,0},
            textString="Equilibrium",
            origin={-10,0},
            rotation=90)}));
  end BinaryWorkingPairCell_Superposition;
end WorkingPair;

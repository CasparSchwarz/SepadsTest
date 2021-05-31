within TransHeat.Components.MassTransfers.TILMediaLibrary;
model MassTransfer_Superposition_VLE_dx
  "Model of loading-driven mass transfer for binary adsorption using superposition approach"
  extends BaseClasses.PartialBinaryMassTransfer_dx(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final Connectors.TILMediaLibrary.VLEPort_a port_a(
      final vleFluidType=vleTypes),
    redeclare final Connectors.TILMediaLibrary.VLEPort_b port_b(
      final vleFluidType=vleTypes),
    redeclare replaceable model WorkingPair =
      Media.WorkingPair.MultiComponent.TIL_VLE.H2O_EtOH_Silicagel_LambertEtAl_MultiSips);

  //
  // Definition of parameters describing the medoum
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType_comp1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media of component 1"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType_comp2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media of component 2"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

protected
  final parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components]
    vleTypes = {vleFluidType_comp1, vleFluidType_comp2}
    "VLE types of components"
    annotation (HideResult=true);

  //
  // Definition of media models
  //
public
  TILMedia.VLEFluid_ph stateProperties_act_portA_comp1(
    final vleFluidType=vleFluidType_comp1,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_a[1].p,
    final h = if avoid_events then noEvent(actualStream(port_a[1].h_outflow)) else
      actualStream(port_a[1].h_outflow),
    final xi = if avoid_events then noEvent(actualStream(port_a[1].xi_outflow)) else
      actualStream(port_a[1].xi_outflow)) if
    calculate_FluidProperties
    "Current state properties of component 1 at port A";

  TILMedia.VLEFluid_ph stateProperties_act_portA_comp2(
    final vleFluidType=vleFluidType_comp2,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_a[2].p,
    final h = if avoid_events then noEvent(actualStream(port_a[2].h_outflow)) else
      actualStream(port_a[2].h_outflow),
    final xi = if avoid_events then noEvent(actualStream(port_a[2].xi_outflow)) else
      actualStream(port_a[2].xi_outflow)) if
    calculate_FluidProperties
    "Current state properties of component 2 at port A";

  TILMedia.VLEFluid_ph stateProperties_act_portB_comp1(
    final vleFluidType=vleFluidType_comp1,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_b[1].p,
    final h = if avoid_events then noEvent(actualStream(port_b[1].h_outflow)) else
      actualStream(port_b[1].h_outflow),
    final xi = if avoid_events then noEvent(actualStream(port_b[1].xi_outflow)) else
      actualStream(port_b[1].xi_outflow)) if
    calculate_FluidProperties
    "Current state properties of component 1 at port B";

  TILMedia.VLEFluid_ph stateProperties_act_portB_comp2(
    final vleFluidType=vleFluidType_comp2,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_b[2].p,
    final h = if avoid_events then noEvent(actualStream(port_b[2].h_outflow)) else
      actualStream(port_b[2].h_outflow),
    final xi = if avoid_events then noEvent(actualStream(port_b[2].xi_outflow)) else
      actualStream(port_b[2].xi_outflow)) if
    calculate_FluidProperties
    "Current state properties of component 2 at port B";

  TILMedia.VLEFluid_ph stateProperties_in_portA_comp1(
    final vleFluidType=vleFluidType_comp1,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_a[1].p,
    final h = inStream(port_a[1].h_outflow),
    final xi = inStream(port_a[1].xi_outflow)) if
    massTransfer_comp1.calculate_FluidProperties
    "Inlet state properties of component 1 at port A";

  TILMedia.VLEFluid_ph stateProperties_in_portA_comp2(
    final vleFluidType=vleFluidType_comp2,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_a[2].p,
    final h = inStream(port_a[2].h_outflow),
    final xi = inStream(port_a[2].xi_outflow)) if
    massTransfer_comp2.calculate_FluidProperties
    "Inlet state properties of component 2 at port A";

  TILMedia.VLEFluid_ph stateProperties_in_portB_comp1(
    final vleFluidType=vleFluidType_comp1,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_b[1].p,
    final h = inStream(port_b[1].h_outflow),
    final xi = inStream(port_b[1].xi_outflow)) if
    calculate_equilibriumPropertiesInternally or
    massTransfer_comp1.calculate_FluidProperties
    "Inlet state properties of component 1 at port B";

  TILMedia.VLEFluid_ph stateProperties_in_portB_comp2(
    final vleFluidType=vleFluidType_comp2,
    final computeTransportProperties = true,
    final computeSurfaceTension=false,
    final p = port_b[2].p,
    final h = inStream(port_b[2].h_outflow),
    final xi = inStream(port_b[2].xi_outflow)) if
    massTransfer_comp2.calculate_FluidProperties
    "Inlet state properties of component 2 at port B";

  //
  // Definition of variables
  //
protected
  Real[no_components] x_A_theEqu(unit="kg/kg")
    "Theoretical equilibrium loadings of adsorbate at port A"
    annotation (HideResult=true);

  //
  // Definition of connectors for conditional removed models / variables
  //
  Modelica.Blocks.Interfaces.RealInput T_B_theoEqu_calc(final unit="K")=
    stateProperties_in_portB_comp1.T if
    calculate_equilibriumPropertiesInternally
    "Equilibrium temperature of adsorbate at port B";

  Modelica.Blocks.Interfaces.RealInput T_adsorptive1_A_cal(final unit="K")=
    stateProperties_in_portA_comp1.T if massTransfer_comp1.calculate_FluidProperties
    "Temperature of adsorptive 1 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput T_adsorptive1_B_cal(final unit="K")=
    stateProperties_in_portB_comp1.T if massTransfer_comp1.calculate_FluidProperties
    "Temperature of adsorptive 1 at port B"
    annotation (HideResult=true);

  Modelica.Blocks.Interfaces.RealInput d_adsorptive1_A_cal(final unit="kg/m3")=
    stateProperties_in_portA_comp1.d if massTransfer_comp1.calculate_FluidProperties
    "Density of adsorptive 1 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput d_adsorptive1_B_cal(final unit="kg/m3")=
    stateProperties_in_portB_comp1.d if massTransfer_comp1.calculate_FluidProperties
    "Density of adsorptive 1 at port B"
    annotation (HideResult=true);

  Modelica.Blocks.Interfaces.RealInput eta_adsorptive1_A_cal(final unit="Pa.s")=
    stateProperties_in_portA_comp1.transp.eta if massTransfer_comp1.calculate_FluidProperties
    "Dynamic viscosity of adsorptive 1 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput eta_adsorptive1_B_cal(final unit="Pa.s")=
    stateProperties_in_portB_comp1.transp.eta if massTransfer_comp1.calculate_FluidProperties
    "Dynamic viscosity of adsorptive 1 at port B"
    annotation (HideResult=true);

  Modelica.Blocks.Interfaces.RealInput T_adsorptive2_A_cal(final unit="K")=
    stateProperties_in_portA_comp2.T if massTransfer_comp2.calculate_FluidProperties
    "Temperature of adsorptive 2 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput T_adsorptive2_B_cal(final unit="K")=
    stateProperties_in_portB_comp2.T if massTransfer_comp2.calculate_FluidProperties
    "Temperature of adsorptive 2 at port B"
    annotation (HideResult=true);

  Modelica.Blocks.Interfaces.RealInput d_adsorptive2_A_cal(final unit="kg/m3")=
    stateProperties_in_portA_comp2.d if massTransfer_comp2.calculate_FluidProperties
    "Density of adsorptive 2 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput d_adsorptive2_B_cal(final unit="kg/m3")=
    stateProperties_in_portB_comp2.d if massTransfer_comp2.calculate_FluidProperties
    "Density of adsorptive 2 at port B"
    annotation (HideResult=true);

  Modelica.Blocks.Interfaces.RealInput eta_adsorptive2_A_cal(final unit="Pa.s")=
    stateProperties_in_portA_comp2.transp.eta if massTransfer_comp2.calculate_FluidProperties
    "Dynamic viscosity of adsorptive 2 at port A"
    annotation (HideResult=true);
  Modelica.Blocks.Interfaces.RealInput eta_adsorptive2_B_cal(final unit="Pa.s")=
    stateProperties_in_portB_comp2.transp.eta if massTransfer_comp2.calculate_FluidProperties
    "Dynamic viscosity of adsorptive 2 at port B"
    annotation (HideResult=true);

equation
  //
  // Connections
  //
  connect(T_act_internal, T_B_theoEqu_calc);

  connect(x_B_act_internal, x_B_act_input);
  connect(x_B_act_internal, x_B_act_calc);

  connect(T_adsorptive1_A_internal, T_adsorptive1_A_cal);
  connect(T_adsorptive1_B_internal, T_adsorptive1_B_cal);

  connect(d_adsorptive1_A_internal, d_adsorptive1_A_cal);
  connect(d_adsorptive1_B_internal, d_adsorptive1_B_cal);

  connect(eta_adsorptive1_A_internal, eta_adsorptive1_A_cal);
  connect(eta_adsorptive1_B_internal, eta_adsorptive1_B_cal);

  connect(T_adsorptive2_A_internal, T_adsorptive2_A_cal);
  connect(T_adsorptive2_B_internal, T_adsorptive2_B_cal);

  connect(d_adsorptive2_A_internal, d_adsorptive2_A_cal);
  connect(d_adsorptive2_B_internal, d_adsorptive2_B_cal);

  connect(eta_adsorptive2_A_internal, eta_adsorptive2_A_cal);
  connect(eta_adsorptive2_B_internal, eta_adsorptive2_B_cal);

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{80,62},{-40,-58}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-12,56},{-8,48},{-8,40},{-6,34},{-2,28},{6,18},{20,16},{52,16},
              {50,10},{40,10},{18,12},{16,8},{24,4},{40,2},{46,-2},{48,-8},{46,-18},
              {42,-24},{38,-32},{28,-36},{18,-38},{12,-38},{2,-34},{4,-30},{10,-34},
              {18,-34},{26,-32},{32,-26},{38,-20},{40,-12},{38,-6},{32,-4},{26,-2},
              {22,0},{16,2},{12,6},{14,0},{20,-6},{26,-14},{20,-14},{16,-6},{10,
              0},{8,4},{10,10},{6,14},{0,18},{-4,20},{-4,16},{-6,12},{-4,10},{-4,
              4},{-4,2},{-4,0},{-2,-2},{0,-4},{4,-10},{-4,-4},{-4,-8},{-4,-10},{
              -4,-18},{-10,-24},{-8,-8},{-6,-2},{-10,0},{-24,2},{-30,6},{-28,8},
              {-16,4},{-8,2},{-8,8},{-10,12},{-14,14},{-22,22},{-28,32},{-22,28},
              {-10,16},{-8,22},{-10,28},{-14,34},{-10,42},{-12,56}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          smooth=Smooth.Bezier),
        Text(
          extent={{-40,80},{-20,60}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          textString="D",
          textStyle={TextStyle.Italic}),
        Line(
          points={{-24,66},{-18,62},{-12,54}},
          color={0,140,72},
          smooth=Smooth.Bezier,
          arrow={Arrow.None,Arrow.Filled},
          thickness=0.5),
        Line(
          points={{-10,52},{-10,44},{-6,30},{4,18},{14,10},{20,2},{34,-2},{44,-10},
              {40,-22},{28,-34},{12,-36},{4,-32}},
          color={0,140,72},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.None,Arrow.Filled}),
        Ellipse(
          extent={{-12,54},{-10,52}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,-30},{6,-32}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,52},{-60,60}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,40},{-52,48}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,32},{-66,40}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,20},{-52,28}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-72,12},{-64,20}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,2},{-52,10}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-84,20},{-76,28}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-84,44},{-76,52}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,62},{-48,70}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-80,64},{-72,72}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,74},{-58,82}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-82,0},{-74,8}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-70,-6},{-62,2}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-18},{-48,-10}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-22},{-66,-14}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-88,-14},{-80,-6}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-86,-34},{-78,-26}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,-34},{-56,-26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,-40},{-40,-32}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-76,-50},{-68,-42}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,-52},{-52,-44}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-86,-64},{-78,-56}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,-34},{8,-36}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid)}), Diagram(graphics={Line(
          points={{-80,-70},{80,-70}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.None,Arrow.Filled}), Text(
          extent={{-80,-50},{80,-70}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid,
          textString="From gas to sorbent")}),
    Documentation(revisions="<html>
<ul>
  <li>
  January 18, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end MassTransfer_Superposition_VLE_dx;

within TransHeat.Components.PhaseSeperators.BaseClasses;
partial model partialBinaryFluid_GE
  "Base model for all phase seperator models of binary mixtures using GE-models"

  //
  // Definition of parameters required internally by Modelica
  //
  parameter Integer nPorts_vaporPort_comp1=0
    "Number of VLE ports for vapor of component 1"
    annotation (Dialog(connectorSizing=true));
  parameter Integer nPorts_vaporPort_comp2=0
    "Number of VLE ports for vapor of component 2"
    annotation (Dialog(connectorSizing=true));


  //
  // Definition of mixture
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid of component 1"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid of component 2"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));

  replaceable model ActivityModel =
    Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol
    constrainedby
    Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    "Activity model"
    annotation (Dialog(tab="General", group="Mixture"),
                __Dymola_choicesAllMatching=true);
  replaceable model FlashCalculation =
    Media.VLE.GibbsExcess.FlashCalculation.Flashes.Flash_uvz
    constrainedby
    Media.VLE.GibbsExcess.FlashCalculation.BaseClasses.partialBinaryFlash
    "Flash model (i.e., idenpendent states)"
    annotation (Dialog(tab="General", group="Mixture"),
                __Dymola_choicesAllMatching=true);


  //
  // Definition of geometric parameters
  //
  parameter Modelica.SIunits.Volume V_total = 10/1000
    "Total volume of phase seperator that can be filled with liquid theoretically"
    annotation(Dialog(tab="General", group="Geometry"));


  //
  // Definition of advanced parameters
  //
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_i_start=
    {0.90901}
    "Start values for overall molar composition of independent components"
    annotation(Dialog(tab="Advanced", group="Start values"));

  parameter Real K_start[no_components]=fill(1, no_components)
    "Guess values for K-values"
    annotation (Dialog(tab="Advanced", group="Guess values"));
  parameter Real q_start=0.5
    "Start value for vaporized fraction"
    annotation (Dialog(tab="Advanced", group="Guess values"));

  parameter Boolean debug_assertations = false
  "For debugging: Throw assertions"
    annotation (Dialog(tab="Advanced", group="Debug"));


  //
  // Definition of variables
  //
  Modelica.SIunits.MoleFraction[no_components-1] z_i(start=z_i_start,
    fixed=true, stateSelect=StateSelect.prefer)
    "Overall molar composition of independent components";

protected
  Modelica.SIunits.MoleFraction[no_components] z_m
    "Overall molar composition";

public
  Modelica.SIunits.Mass m_total
    "Total mass";
  Modelica.SIunits.Mass[no_components] m_comp
    "Total masses of all components";

  Modelica.SIunits.AmountOfSubstance n_total
    "Total amount of substances";
  Modelica.SIunits.AmountOfSubstance[no_components]
    n_comp(nominal=0.1*ones(no_components))
    "Total amounts of substances of all components";

  Modelica.SIunits.AmountOfSubstance n_liq=
    (1-flash_calculation.q) * n_total
    "Total amount of substances in liquid phase";
  Modelica.SIunits.AmountOfSubstance n_vap=
    flash_calculation.q * n_total
    "Total amount of substances in vapor phase";

  Modelica.SIunits.Pressure p
    "Equilibrium pressure";
  Modelica.SIunits.Temperature T
    "Equilibrium temperature";
  Modelica.SIunits.MolarVolume v_m
    "Molar volume";

  Modelica.SIunits.MolarInternalEnergy u_m
    "Molar internal energy";

  Modelica.SIunits.MolarEnthalpy h_vap_m = flash_calculation.h_vap_avg_m -
    flash_calculation.h_liq_avg_m
    "Molar enthalpy of evaporaization";

protected
  Modelica.SIunits.Volume V_liq=
    n_liq * flash_calculation.v_liq_avg_m
    "Liquid volume";
  Modelica.SIunits.Volume V_vap=
    n_vap * flash_calculation.v_vap_avg_m
    "Liquid volume";

public
  Modelica.SIunits.InternalEnergy U
    "Internal energy";

  Real fillingLevel(min=0, max=1) = V_liq / V_total
    "Relative filling level";


  //
  // Auxillary variables used for reasons of clearity
  //
protected
  Real der_n_total(unit="mol/s")
    "Derivative of total amount of substances";
  Real der_U(unit="W")
    "Derivative of internal energy";


  //
  // Definition of ports
  //
public
  Connectors.BinaryVLEPort liquidPort(
    final no_components=no_components)
    "Liquid port"
    annotation (Placement(transformation(extent={{-10,-98},{10,-78}}),
        iconTransformation(extent={{-10,-98},{10,-78}})));
  Connectors.BinaryVLEPort vaporPort(
    final no_components=no_components)
    "Vapor port"
    annotation (Placement(transformation(extent={{-10,80},{10,100}}),
        iconTransformation(extent={{-10,80},{10,100}})));

  Connectors.BinaryVLEPort[nPorts_vaporPort_comp1] vaporPorts_comp1(
    each final no_components=1)
    "Vapor ports of component 1"
    annotation (Placement(transformation(extent={{-40,80},{-20,100}}),
        iconTransformation(extent={{-40,80},{-20,100}})));
  Connectors.BinaryVLEPort[nPorts_vaporPort_comp2] vaporPorts_comp2(
    each final no_components=1)
    "Vapor ports of component 2"
    annotation (Placement(transformation(extent={{20,80},{40,100}}),
        iconTransformation(extent={{20,80},{40,100}})));

  TIL.Connectors.HeatPort heatPort
    "Heat port"
    annotation (Placement(transformation(extent={{50,-10},{70,10}}),
        iconTransformation(extent={{50,-10},{70,10}})));

  //
  // Instanziation of models
  //
  FlashCalculation flash_calculation(
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final debug_assertations=debug_assertations,
    final z_m=z_m,
    final K_start=K_start,
    final q_start=q_start)
    "Model to perform flash calculation"
    annotation (Placement(transformation(extent={{-16,-16},{16,16}})));

equation
  //
  // Thermal properties
  //
  v_m = V_total /n_total
    "Molar volume";

  //
  // Momentum balance
  //
  liquidPort.p = p
    "Set pressure at liquid port";
  vaporPort.p = p
    "Set pressure at vapor port";

  for i in 1:nPorts_vaporPort_comp1 loop
    vaporPorts_comp1[i].p = flash_calculation.y_m[1]*p
    "Set pressure of component 1";
  end for;
  for i in 1:nPorts_vaporPort_comp2 loop
    vaporPorts_comp2[i].p = flash_calculation.y_m[2]*p
    "Set pressure of component 2";
  end for;


  //
  // Balance equation for amounts of substances
  //
  der(v_m) = -v_m^2 /V_total * der_n_total
    "Overall change of amount of substances";

  der(z_i[1]) = 1/n_total*(
    vaporPort.m_flow*noEvent(actualStream(vaporPort.xi_outflow[1]))/M[1] +
    liquidPort.m_flow*noEvent(actualStream(liquidPort.xi_outflow[1]))/M[1] +
    sum(vaporPorts_comp1.m_flow./M[1]) - z_i[1]*der_n_total)
    "Overall change of independent amounts of substances";

  der_n_total = vaporPort.m_flow*(
    noEvent(actualStream(vaporPort.xi_outflow[1]))/M[1] +
    (1 - noEvent(actualStream(vaporPort.xi_outflow[1])))/M[2]) +
    liquidPort.m_flow*(noEvent(actualStream(liquidPort.xi_outflow[1]))/M[1] +
    (1 - noEvent(actualStream(liquidPort.xi_outflow[1])))/M[2]) +
    sum(vaporPorts_comp1.m_flow./M[1]) + sum(vaporPorts_comp2.m_flow./M[2])
    "Derivative of total amount of substances";

  z_i[1] = z_m[1]
    "Define independent overall molar compositions";

  z_m = n_comp./ n_total
    "Overall molar composition";

  n_total = sum(n_comp)
    "Total amount of substances";

  m_total = sum(m_comp)
    "Total mass";

  m_comp = n_comp .* M
    "Total mass of all components";

  liquidPort.xi_outflow = {(flash_calculation.x_m[i] * M[i] /
    sum(flash_calculation.x_m .* M)) for i in 1:no_components-1}
    "Set outflowing mass fractions of independent components at vapor port:
     Convert from molar to specific";
  vaporPort.xi_outflow = {(flash_calculation.y_m[i] * M[i] /
    sum(flash_calculation.y_m .* M)) for i in 1:no_components-1}
    "Set outflowing mass fractions of independent components at vapor port:
     Convert from molar to specific";

  //
  // Belance equations for energy
  //
  der_U = vaporPort.m_flow*noEvent(actualStream(vaporPort.h_outflow)) +
    liquidPort.m_flow*noEvent(actualStream(liquidPort.h_outflow)) +
    sum(vaporPorts_comp1.m_flow.*noEvent(actualStream(vaporPorts_comp1.h_outflow))) +
    sum(vaporPorts_comp2.m_flow.*noEvent(actualStream(vaporPorts_comp2.h_outflow))) +
    heatPort.Q_flow
    "Overall energy balance";

  der_U = n_total * der(u_m) + u_m * der_n_total
    "Derivative of internal energy";

  u_m = U / n_total
    "Molar internal energy";

  liquidPort.h_outflow = flash_calculation.h_liq_avg_m /
    sum(flash_calculation.x_m .* M)
    "Set outflowing enthalpy at liquid port: Convert from molar to specific";
  vaporPort.h_outflow = flash_calculation.h_vap_avg_m /
    sum(flash_calculation.y_m .* M)
    "Set outflowing enthalpy at vapor port: Convert from molar to specific";

  for i in 1:nPorts_vaporPort_comp1 loop
    vaporPorts_comp1[i].h_outflow = flash_calculation.h_vap_m[1]/M[1]
      "Set outflowing enthalpy at vapor port of component 1:
       Convert from molar to specific";
  end for;
  for i in 1:nPorts_vaporPort_comp2 loop
    vaporPorts_comp2[i].h_outflow = flash_calculation.h_vap_m[2]/M[2]
      "Set outflowing enthalpy at vapor port of component 2:
       Convert from molar to specific";
  end for;

  heatPort.T = T
    "Set temperature (potential variable) at heat port";

  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Polygon(
          points={{-60,-12},{-60,8},{-40,-4},{-20,-4},{-6,2},{14,-8},{36,2},{50,
              0},{60,-8},{-60,-12}},
          lineColor={28,108,200},
          lineThickness=0.5,
          smooth=Smooth.Bezier,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-60,-4},{60,-90}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-60,90},{60,-90}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-36,84},{-48,72}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,64},{-38,52}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,82},{-22,70}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,62},{-14,50}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{18,84},{6,72}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,66},{14,54}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,88},{40,76}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,72},{30,60}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,66},{-56,54}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-40,-2},{-40,-2},{-52,12},{-28,12},{-40,-2}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-32,48},{-44,36}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,46},{-16,34}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,52},{8,40}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,52},{36,40}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-20},{-52,-32}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-34,-62},{-46,-74}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-42},{-52,-54}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,-14},{-20,-26}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,-30},{-30,-42}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,-54},{-30,-66}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,-76},{-22,-88}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,-76},{46,-88}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,-68},{28,-80}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{18,-68},{6,-80}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{2,-50},{-10,-62}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-28},{-2,-40}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,-8},{12,-20}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,-2},{36,-14}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,-22},{26,-34}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{32,-48},{20,-60}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{54,-42},{42,-54}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-46,-76},{-58,-88}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-2},{-56,-14}},
          lineColor={244,125,35},
          lineThickness=0.5,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-60,90},{60,0}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-60,0},{60,-88}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-52,-2},{-32,-2}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-50,-4},{-34,-4}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-48,-6},{-36,-6}},
          color={0,0,0},
          thickness=0.5),
        Polygon(
          points={{-42,0},{-42,0},{-32,10},{-52,10},{-42,0}},
          lineColor={0,0,0},
          lineThickness=0.5)}),
    experiment(StopTime=1000, __Dymola_NumberOfIntervals=100));
end partialBinaryFluid_GE;

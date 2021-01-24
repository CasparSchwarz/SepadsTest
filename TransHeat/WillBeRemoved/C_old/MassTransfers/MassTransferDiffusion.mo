within TransHeat.WillBeRemoved.C_old.MassTransfers;
model MassTransferDiffusion
  "Diffusion driven mass transfer"
  extends BaseClasses.partialSingleMassTransferVLE(
    redeclare final model MassTransfer = MassTransfer_dx,
    final calc_temperaturesInternally_B = calculate_equilibriumPropertiesInternally);

  //
  // Definition of inputs
  //
  input Real T_Bequ(unit="kg/kg") if
    not calculate_equilibriumPropertiesInternally
    "Actual equilibrium temperature of adsorbate"
    annotation(Dialog(tab="General",group="Inputs",
               enable=not calculate_equilibriumPropertiesInternally));
  input Real x_Bequ(unit="kg/kg") if
    not calculate_equilibriumPropertiesInternally
    "Actual equilibrium loading of adsorbate"
    annotation(Dialog(tab="General",group="Inputs",
               enable=not calculate_equilibriumPropertiesInternally));

  //
  // Definition of parameters
  //
  parameter Boolean calculate_equilibriumPropertiesInternally = false
    "= true, if equilibrium properties at port B are calculated internally"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of models
  //
  replaceable model MassTransfer_dx =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_dx =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_dx =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_dx =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_dx =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

  replaceable model WorkingPair =
    WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy constrainedby
    WillBeRemoved.Media_RS.partialWorkingPair(
    final use_pInitial=false,
    final pInitial=pInitial,
    final c_sorbent=1000,
    final vleType=vleType,
    final use_state_pT=false,
    final calculate_caloric_properties=false,
    final type_isotherm=Internals.Types.Isotherm.Classical)
    "Working pair model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choicesAllMatching = true);

  //
  // Instantiation of models
  //
  WorkingPair workingPair_AEqu(
    final p_adsorpt=vlePortA.p,
    final T_adsorpt=T_equ_internal,
    final x_adsorpt=x_Aequ)
    "Working pair model for equilibrium properties at port A"
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  WorkingPair workingPair_BEqu(
    final p_adsorpt=vlePortB.p,
    final T_adsorpt=T_equ_internal,
    final x_adsorpt=x_Bequ_internal) if
    calculate_equilibriumPropertiesInternally
    "Working pair model for equilibrium properties at port B"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));

  //
  // Definition of variables
  //
protected
  Real x_Aequ(unit="kg/kg")
    "Theoretical equilibrium loading of adsorbate at port A";

  //
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput T_B_equ_input(final unit="K")=
    T_Bequ if not calculate_equilibriumPropertiesInternally
    "Equilibrium temperature of adsorbate at port B";
  Modelica.Blocks.Interfaces.RealInput T_B_equ_calc(final unit="K")=
    vleFluidB_instream.T if calculate_equilibriumPropertiesInternally
    "Equilibrium temperature of adsorbate at port B";
  inner Modelica.Blocks.Interfaces.RealOutput T_equ_internal(final unit="K")
    "Equilibrium temperature of adsorbate at port B";

  Modelica.Blocks.Interfaces.RealInput x_Bequ_input(final unit="kg/kg")=
    x_Bequ if not calculate_equilibriumPropertiesInternally
    "Actual equilibrium loading of adsorbate at port B";
  Modelica.Blocks.Interfaces.RealOutput x_Bequ_internal(final unit="kg/kg")
    "Actual equilibrium loading of adsorbate at port B";

equation
  //
  // Set driving potential
  //
  drivingForce_internal = x_Aequ - x_Bequ_internal
    "Pressure driven mass flow rate: Pressure difference is p_A - p_B";

  //
  // Connections
  //
  connect(T_equ_internal, T_B_equ_input);
  connect(T_equ_internal, T_B_equ_calc);

  connect(x_Bequ_internal, x_Bequ_input);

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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-86,-64},{-78,-56}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}), Diagram(graphics={Line(
          points={{-80,-40},{80,-40}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.None,Arrow.Filled}), Text(
          extent={{-80,-20},{80,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid,
          textString="From gas to sorbent")}));
end MassTransferDiffusion;

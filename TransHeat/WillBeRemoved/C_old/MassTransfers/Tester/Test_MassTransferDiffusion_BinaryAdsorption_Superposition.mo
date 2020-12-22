within TransHeat.WillBeRemoved.C_old.MassTransfers.Tester;
model Test_MassTransferDiffusion_BinaryAdsorption_Superposition
  "Tester for mass transfer model with internal calculated equilibrium properties for binary mixture"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  TILMedia.VLEFluid_dT phaseSeperator_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=phaseSeperator_comp1.VLE.d_v,
    T=283.15) "Fluid properties of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{60,40},{80,60}})));
  TILMedia.VLEFluid_dT phaseSeperator_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=phaseSeperator_comp2.VLE.d_v,
    T=283.15) "Fluid properties of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{60,-60},{80,-40}})));

  //
  // Definition of boundaries
  //
  MassTransferDiffusion_BinaryAdsorption_Superposition massTransfer(
    is_activelyCloseable=true,
    is_flapValve=true,
    is_flowAB=true,
    is_pressureFlapValve=true,
    calculate_FluidProperties=false,
    calc_temperaturesInternally=true,
    is_individualFlapValve=false,
    vleType1=sim.vleFluidType1,
    vleType2=sim.vleFluidType2,
    calculate_equilibriumPropertiesInternally=true,
    redeclare model MassTransfer_comp1_dx = MassTransferPhenomena.dx_Glueckauf
        (r_sorbent=0.00045),
    redeclare model MassTransfer_comp2_dx = MassTransferPhenomena.dx_Glueckauf
        (r_sorbent=0.00045),
    redeclare model WorkingPair_comp1 =
        WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe,
    redeclare model WorkingPair_comp2 =
        WillBeRemoved.Media_RS.EtOH_Silicagel_LambertEtAl)
                                                      "Mass transfer model"
    annotation (Placement(transformation(extent={{20,20},{-20,-20}})));

protected
  Modelica.Blocks.Sources.RealExpression specificEnthalpyPhaseSeperator_comp1(y=
        phaseSeperator_comp1.h)
    "Specific enthalpy of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{80,10},{60,30}})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyPhaseSeperator_comp2(y=
        phaseSeperator_comp2.h)
    "Specific enthalpy of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{80,-10},{60,-30}})));

  Modelica.Blocks.Sources.RealExpression PressurePhaseSeperator_comp1(y=
        phaseSeperator_comp1.p)
    "Pressure of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{80,20},{60,0}})));
  Modelica.Blocks.Sources.RealExpression PressurePhaseSeperator_comp2(y=
        phaseSeperator_comp2.p)
    "Pressure of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{80,-20},{60,0}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryPhaseSeperator_comp1(
    vleFluidType=sim.vleFluidType1,
    boundaryType="p",
    use_pressureInput=true,
    pFixed(displayUnit="kPa") = 1900,
    use_specificEnthalpyInput=true,
    hFixed=2.8e6) "Conditions at phase seperator of component 1"
    annotation (Placement(transformation(extent={{44,20},{36,0}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryPhaseSeperator_comp2(
    vleFluidType=sim.vleFluidType2,
    boundaryType="p",
    use_pressureInput=true,
    pFixed(displayUnit="kPa") = 1900,
    use_specificEnthalpyInput=true,
    hFixed=2.8e6) "Conditions at phase seperator of component 2"
    annotation (Placement(transformation(extent={{44,-20},{36,0}})));

  Modelica.Blocks.Sources.Sine sine_comp1(
    offset=1300,
    amplitude=300,
    freqHz=1/100) "Inputsignal for pressure of component 1"
    annotation (Placement(transformation(extent={{-90,10},{-70,30}})));
  Modelica.Blocks.Sources.Sine sine_comp2(
    offset=3000,
    amplitude=500,
    freqHz=1/100) "Inputsignal for pressure of component 2"
    annotation (Placement(transformation(extent={{-90,0},{-70,-20}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryAdsorber_comp1(
    vleFluidType=sim.vleFluidType1,
    streamVariablesInputType="T",
    TFixed=303.15,
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    use_pressureInput=true) "Conditions at adsorber of component 1"
    annotation (Placement(transformation(extent={{-44,20},{-36,0}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryAdsorber_comp2(
    vleFluidType=sim.vleFluidType2,
    streamVariablesInputType="T",
    TFixed=303.15,
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    use_pressureInput=true) "Conditions at adsorber of component 2"
    annotation (Placement(transformation(extent={{-44,-20},{-36,0}})));

  Modelica.Blocks.Sources.Step step(startTime=250)
    "Indicator for status of mass transport"
    annotation (Placement(transformation(extent={{-40,40},{-20,60}})));
equation
  //
  // Connections
  //
  connect(sine_comp1.y, vleBoundaryAdsorber_comp1.p_in) annotation (Line(points=
         {{-69,20},{-60,20},{-60,4},{-44,4}}, color={0,0,127}));
  connect(sine_comp2.y, vleBoundaryAdsorber_comp2.p_in) annotation (Line(points=
         {{-69,-10},{-60,-10},{-60,-4},{-44,-4}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp2.h_in,
    specificEnthalpyPhaseSeperator_comp2.y) annotation (Line(points={{44,-12},{48,
          -12},{48,-20},{59,-20}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp2.p_in, PressurePhaseSeperator_comp2.y)
    annotation (Line(points={{44,-4},{52,-4},{52,-10},{59,-10}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp1.p_in, PressurePhaseSeperator_comp1.y)
    annotation (Line(points={{44,4},{52,4},{52,10},{59,10}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp1.h_in,
    specificEnthalpyPhaseSeperator_comp1.y) annotation (Line(points={{44,12},{48,
          12},{48,20},{59,20}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp1.port, massTransfer.vlePortA[1])
    annotation (Line(
      points={{40,10},{30,10},{30,0},{20,0}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryPhaseSeperator_comp2.port, massTransfer.vlePortA[2])
    annotation (Line(
      points={{40,-10},{30,-10},{30,0},{20,0}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryAdsorber_comp1.port, massTransfer.vlePortB[1]) annotation (
     Line(
      points={{-40,10},{-30,10},{-30,0},{-20,0}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryAdsorber_comp2.port, massTransfer.vlePortB[2]) annotation (
     Line(
      points={{-40,-10},{-30,-10},{-30,0},{-20,0}},
      color={153,204,0},
      thickness=0.5));
  connect(step.y, massTransfer.open_input)
    annotation (Line(points={{-19,50},{0,50},{0,20}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferDiffusion_BinaryAdsorption_Superposition;

within TransHeat.Applications.ModelDantas;
model Run1_CO2_N2_He_LDFApproach "Model for run 1 according to table 5 and 7"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters describing experimental conditions
  //
  parameter Integer nCells=6
    "Discretization number of  cells";

  parameter Modelica.SIunits.Pressure p_experiment=102000
    "Fixed value for pressure at end of column";
  parameter Modelica.SIunits.Temperature T_experiment(displayUnit="K")=301
    "Fixed value for temperature at inlet of experiment";
  parameter Modelica.SIunits.Temperature T_gas(displayUnit="K")=301
    "Fixed value for temperature at inlet of experiment";
  parameter Real molarMixingRatio_experiment[sim.gasType1.nc]={0.2,0.8,0}
    "Fixed array for mass fraction of gas components at inlet of column";
  parameter Real molarMixingRatio_experiment_column[sim.gasType1.nc]={0,0,1}
    "Fixed array for mass fraction of gas components during initialisation at gas phase";
  parameter Real xInitial_adsorbate_experiment[openAdsorber.n_components]=
    {1e-6,1e-6}
    "Initial value for equilibrium loading of open adsorber";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_experiment(displayUnit=
        "l/min")=-5e-07 "Fixed value for volume flow at inlet of column";

  //
  // Calculate initial mass fractions
  //
  final parameter Modelica.SIunits.MolarMass M_i[sim.gasType1.nc]=
    {TILMedia.GasFunctions.molarMass_n(sim.gasType1, i) for i in 0:sim.gasType1.nc-1}
    "Molar masses of gas mixtures at initialisation";
  final parameter Modelica.SIunits.MolarMass M=
    sum(molarMixingRatio_experiment .* M_i)
    "Average molar mass of gas mixture at initialisation";
  final parameter Modelica.SIunits.MassFraction xi[sim.gasType1.nc-1]=
    (molarMixingRatio_experiment_column[1:sim.gasType1.nc-1] .* M_i[1:sim.gasType1.nc-1]) ./ M
    "Mass fractions at initialisation";

  //
  // Definition of parameters describing geometry
  //
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent=880
    "Constant heat capacity of sorbent";
  parameter Modelica.SIunits.Diameter particleDiameter_sorbent=0.0038
    "Diameter of sorbent particle";
  parameter Modelica.SIunits.Density bulkDensity_sorbent=1138
    "Bulk density of packed bed (i.e. particle density)";
  parameter Real psi_bed=0.52
    "Void percentage of packed bed (1 = free channel)";
  parameter Modelica.SIunits.Diameter d_inner_adsorber=0.022
    "Inner diameter of adsorber (e.g. cylindric adsorber)";
  parameter Modelica.SIunits.Length length_adsorber=0.171 "Length of adsorber";
  parameter Modelica.SIunits.Diameter d_outer_adsorber=0.025
    "Outer diameter of adsorber (e.g. cylindric adsorber)";

  //
  // Definition of parameters for fitting
  //
  parameter Real correction_BedGas=1
    "Correction factor for alphaA between packed bed and gas";
  parameter Real correction_GasWall=1
    "Correction factor for alphaA betweem gas amd wall";
  parameter Real correctionGas=1
    "Correction factor for alphaA between gas cells";
  parameter Real constantCoefficient1=0.002*0.04401
    "Constant mass transfer coefficient for loading-driven mass transfer of component1";
  parameter Real constantCoefficient2=0.004*0.0280134
    "Constant mass transfer coefficient for loading-driven mass transfer of component 2";
  parameter Real diffusionCoefficient=1e-5
    "Constant mass transfer coefficient for diffusion through gas phase";
  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_CO2 gasType2,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_N2 gasType3,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_CO2_N2_He gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  OpenAdsorber.MultiOpenAdsorberDiffusion_Gas
                                     openAdsorber(
    final m_sorbent=openAdsorber.adsorberGeometry.mass_sorbent,
    final TInitial_wall(displayUnit="K") = T_experiment,
    final TInitial_adsorbate(displayUnit="K") = T_experiment,
    adsorberGeometry(
      final bulkDensity_sorbent=bulkDensity_sorbent,
      final particleDiameter_sorbent=particleDiameter_sorbent,
      final psi_bed=psi_bed,
      final d_inner_adsorber=d_inner_adsorber,
      final d_outer_adsorber=d_outer_adsorber,
      final length_adsorber=length_adsorber),
    final c_sorbent=c_sorbent,
    final xInitial_adsorbate=xInitial_adsorbate_experiment,
    final use_state_pT=true,
    final gasType=sim.gasType1,
    final gasType1=sim.gasType2,
    final gasType2=sim.gasType3,
    redeclare final model WorkingPair1 =
        Media.WorkingPair.SingleComponent.CO2_ActivatedCarbon_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPair2 =
        Media.WorkingPair.SingleComponent.N2_ActivatedCarbon_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WallMaterial =
        Media.TILMediaDefinitions.Solids.TILMedia_DantasSteel_1,
    redeclare model HeatTransferModel_Bed =
        TransportPhenomena.HeatTransfer.PackedBed_Dantas2011 (correction=
            correctionGas, nCells=openAdsorber.nCells),
    redeclare final model HeatTransferModel_BedGas =
        TransportPhenomena.HeatTransfer.PackedBedGas_Dantas2011 (correction=
            correction_BedGas, nCells=openAdsorber.nCells),
    redeclare final model HeatTransferModel_GasWall =
        TransportPhenomena.HeatTransfer.PackedGasWall_Dantas2011 (correction=
            correction_GasWall, nCells=openAdsorber.nCells),
    xiInitial_gas=xi,
    final enableHeatPort=true,
    final balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NoResistances,
    redeclare model MassTransfer_dx1 =
        TransportPhenomena.MassTransfer.dx_ConstantCoefficient (
         constantCoefficient=constantCoefficient1),
    redeclare model MassTransfer_dx2 =
        TransportPhenomena.MassTransfer.dx_ConstantCoefficient (
         constantCoefficient=constantCoefficient2),
    final nCells=nCells,
    final TInitial_gas(displayUnit="K") = T_gas,
    final pInitial_gas=p_experiment,
    steadyStateContinuity=false,
    final m_flow_hydraulic_position="Gas port B",
    redeclare final model PressureDropModel_Gas =
        Components.OpenAdsorbers.TransportPhenomena.PressureDrop.PackedBed_Kast1988)
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.TimeTable C_C0_N2_experimental(table=[0,0.00373333; 259.74,
        0.0242343; 422.078,0.0559475; 519.481,0.209002; 649.351,0.567386; 762.987,
        0.910838; 1006.49,1.21507; 1103.9,1.2692; 1331.17,1.2673; 1574.68,1.26727;
        1866.88,1.26537; 2142.86,1.2672; 2467.53,1.27089; 2759.74,1.27086; 3051.95,
        1.26709; 3360.39,1.26705; 4058.44,1.26323; 5422.08,1.26306; 5730.52,1.24622;
        6022.73,1.22378; 6266.23,1.21069; 6477.27,1.18079; 6720.78,1.16023; 6850.65,
        1.14155; 7386.36,1.13028; 7500,1.10227; 7597.4,1.08919; 8084.42,1.07233;
        8230.52,1.06858; 8409.09,1.06295; 8685.06,1.03305; 8831.17,1.02557; 10129.9,
        1.01047; 10389.6,1.01417; 10746.8,1.01226; 11006.5,1.0085; 11396.1,1.00098;
        11688.3,1.00281; 11931.8,1.00465; 12289,1.0046; 12613.6,1.00456; 12987,1.00638;
        13360.4,1.00634; 15000.4,1; 1e6, 1])
    "Experimental breakthrough curve of N2"
    annotation (Placement(transformation(extent={{-90,-60},{-70,-40}})));
  Modelica.Blocks.Sources.TimeTable C_C0_CO2_experimental(table=[0,0.000373333;
        340.909,0.00167071; 1574.68,0.00182424; 2142.86,0.00182424; 2743.51,0.00182424;
        3344.16,0.00182424; 4042.21,0.00509697; 5405.84,0.139327; 5681.82,0.187826;
        5860.39,0.266204; 5990.26,0.312855; 6428.57,0.439733; 6996.75,0.570329;
        7110.39,0.583382; 7288.96,0.643093; 7467.53,0.725204; 7581.17,0.755057;
        7694.81,0.755042; 8425.32,0.838952; 8522.73,0.887473; 8603.9,0.907996; 8766.23,
        0.907976; 9772.73,0.961984; 10405.8,0.980572; 11120.1,0.995416; 11347.4,
        0.995388; 11769.5,0.995335; 12029.2,0.995303; 12386.4,0.997125; 12922.1,
        0.997059; 13571.4,1.00071; 15000,1; 1e6, 1])
    "Experimental breakthrough curve of CO2"
    annotation (Placement(transformation(extent={{-90,-90},{-70,-70}})));

protected
  Components.HeatTransfers.HeatTransfer
                             heatTransfer1(
                               n_B=nCells, redeclare model HeatTransfer =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=10))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,24})));

  //
  // Definition of boundaries
  //
protected
  TIL.GasComponents.Boundaries.Boundary boundary_inlet1(
    use_massFlowRateInput=false,
    streamVariablesInputType="T",
    m_flowFixed=-2,
    TFixed(displayUnit="K") = T_experiment,
    V_flowFixed(displayUnit="l/min") = V_flow_experiment,
    streamVariablesInputTypeConcentration="x",
    molarMixingRatioFixed=molarMixingRatio_experiment,
    pFixed=p_experiment,
    boundaryType="V_flow")
    "Boundary at inlet of open adsorber"
    annotation (Placement(transformation(extent={{-34,-10},{-26,10}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet1(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    pFixed=p_experiment,
    V_flowFixed=-V_flow_experiment,
    boundaryType="p",
    streamVariablesInputTypeConcentration="x",
    TFixed=T_experiment,
    molarMixingRatioFixed=molarMixingRatio_experiment_column)
    "Boundary at outlet of open adsorber"
    annotation (Placement(transformation(extent={{34,-10},{26,10}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=T_experiment)
    "Heat boundary for open adsorber"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Concentration C_CO2_feed=
    openAdsorber.gasA.x[1]*openAdsorber.gasA.p /
    (Modelica.Constants.R*openAdsorber.gasA.T)
    "Concentration of CO2 at column inlet";
  Modelica.SIunits.Concentration C_N2_feed=
    (openAdsorber.gasA.x[2])*openAdsorber.gasA.p /
    (Modelica.Constants.R*openAdsorber.gasA.T)
    "Concentration of N2 at column inlet";

  Modelica.SIunits.Concentration C_CO2_out=
    openAdsorber.gasB.x[1]*openAdsorber.gasB.p /
    (Modelica.Constants.R*openAdsorber.gasB.T)
    "Concentration of CO2 at column outlet";
  Modelica.SIunits.Concentration C_N2_out=
    (openAdsorber.gasB.x[2])*openAdsorber.gasB.p /
    (Modelica.Constants.R*openAdsorber.gasB.T)
    "Concentration of N2 at column outlet";

  Real C_N2_out_to_feed = C_N2_out/max(C_N2_feed,1e-8)
    "Breakthrough of N2";
  Real C_CO2_out_to_feed = C_CO2_out/max(C_CO2_feed,1e-8)
    "Breakthrough of CO2";

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port, openAdsorber.gasPortA) annotation (Line(
      points={{-30,0},{-8,0}},
      color={255,153,0},
      thickness=0.5));
  connect(openAdsorber.gasPortB, boundary_outlet1.port) annotation (Line(
      points={{8,0},{30,0}},
      color={255,153,0},
      thickness=0.5));

  //
  // Annotations
  //
  connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
      points={{0,40},{0,34}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB, openAdsorber.heatPort) annotation (Line(
      points={{0,14},{0,10}},
      color={204,0,0},
      thickness=0.5));
  annotation (experiment(StopTime=15000, __Dymola_NumberOfIntervals=15000),
      __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false));
end Run1_CO2_N2_He_LDFApproach;

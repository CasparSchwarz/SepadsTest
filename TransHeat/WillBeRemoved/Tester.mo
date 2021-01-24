within TransHeat.WillBeRemoved;
package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;
  model Test_LiquidCell_TIL_SteadySteady
    "Model to test liquid cells: Steady-state balances"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //

    TIL.Cells.LiquidCell TILCell(
      liquidType=sim.liquidType1,
      cellGeometry(
        each final finHeatTransferAreaRatio=0,
        final length=tubeGeometry.length,
        final volume=tubeGeometry.innerVolume,
        final heatTransferArea=tubeGeometry.innerHeatTransferArea,
        each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
        each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
      m_flowStart=1e-4,
      TStart=283.15,
      redeclare model HeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
      redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      steadyStateContinuity=true,
      steadyStateEnergyBalance=true)
      annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

    //
    // Definition of boundaries
    //

  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibCell.T - TILCell.T
      "Difference of calculated liquid temperature";
    Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
      "Difference of calculated wall temperature";

    Real diff_m = SorpLibCell.mass - TILCell.mass
      "Difference of calculated mass";
    Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
      "Difference of calculated mass flow at port A";
    Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
      "Difference of calculated mass flow at port B";
    Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
      "Difference of calculated hydraulic mass flow";

    Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
      "Difference of calculated hydraulic heat flow";

    Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
      TILCell.heatTransfer.alphaA
      "Difference of calculated heat transfer";
    Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
      TILCell.pressureDrop.pressureDrop
      "Difference of calculated pressure drop";

  equation
    //
    // Connections
    //

    connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
        points={{-40,-40},{-10,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
        points={{10,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
        points={{0,-60},{0,-49.8}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_TIL_SteadySteady;

  model Test_LiquidCell_TIL_NotSteadySteady
    "Model to test liquid cells: Steady-state energy balance"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell SorpLibCell(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlpha (                         constantAlpha=5),
      steadyStateEnergy=true,
      steadyStateContinuity=false)
      "Model of a liquid cell using finite volume approach for balancing"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    TIL.Cells.LiquidCell TILCell(
      liquidType=sim.liquidType1,
      cellGeometry(
        each final finHeatTransferAreaRatio=0,
        final length=tubeGeometry.length,
        final volume=tubeGeometry.innerVolume,
        final heatTransferArea=tubeGeometry.innerHeatTransferArea,
        each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
        each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
      m_flowStart=1e-4,
      TStart=283.15,
      redeclare model HeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
      redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      steadyStateContinuity=false,
      steadyStateEnergyBalance=true)
      annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibCell.T - TILCell.T
      "Difference of calculated liquid temperature";
    Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
      "Difference of calculated wall temperature";

    Real diff_m = SorpLibCell.mass - TILCell.mass
      "Difference of calculated mass";
    Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
      "Difference of calculated mass flow at port A";
    Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
      "Difference of calculated mass flow at port B";
    Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
      "Difference of calculated hydraulic mass flow";

    Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
      "Difference of calculated hydraulic heat flow";

    Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
      TILCell.heatTransfer.alphaA
      "Difference of calculated heat transfer";
    Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
      TILCell.pressureDrop.pressureDrop
      "Difference of calculated pressure drop";

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port,SorpLibCell. portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(SorpLibCell.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort,SorpLibCell. heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));

    connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
        points={{-40,-40},{-10,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
        points={{10,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
        points={{0,-60},{0,-49.8}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_TIL_NotSteadySteady;

  model Test_LiquidCell_TIL_SteadyNotSteady
    "Model to test liquid cells: Steady-state mass balance"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell SorpLibCell(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlpha (                         constantAlpha=5),
      steadyStateEnergy=false,
      steadyStateContinuity=true)
      "Model of a liquid cell using finite volume approach for balancing"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    TIL.Cells.LiquidCell TILCell(
      liquidType=sim.liquidType1,
      cellGeometry(
        each final finHeatTransferAreaRatio=0,
        final length=tubeGeometry.length,
        final volume=tubeGeometry.innerVolume,
        final heatTransferArea=tubeGeometry.innerHeatTransferArea,
        each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
        each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
      m_flowStart=1e-4,
      TStart=283.15,
      redeclare model HeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
      redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      steadyStateContinuity=true,
      steadyStateEnergyBalance=false)
      annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      Q_flowFixed=-100, boundaryType="Q_flow")
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      Q_flowFixed=-100, boundaryType="Q_flow")
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibCell.T - TILCell.T
      "Difference of calculated liquid temperature";
    Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
      "Difference of calculated wall temperature";

    Real diff_m = SorpLibCell.mass - TILCell.mass
      "Difference of calculated mass";
    Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
      "Difference of calculated mass flow at port A";
    Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
      "Difference of calculated mass flow at port B";
    Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
      "Difference of calculated hydraulic mass flow";

    Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
      "Difference of calculated hydraulic heat flow";

    Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
      TILCell.heatTransfer.alphaA
      "Difference of calculated heat transfer";
    Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
      TILCell.pressureDrop.pressureDrop
      "Difference of calculated pressure drop";

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port,SorpLibCell. portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(SorpLibCell.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort,SorpLibCell. heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));

    connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
        points={{-40,-40},{-10,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
        points={{10,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
        points={{0,-60},{0,-49.8}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_TIL_SteadyNotSteady;

  model Test_LiquidCell_TIL_NotSteadyNotSteady
    "Model to test liquid cells: Non-steady-state balances"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell SorpLibCell(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlpha (                         constantAlpha=5),
      steadyStateEnergy=false,
      steadyStateContinuity=false)
      "Model of a liquid cell using finite volume approach for balancing"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    TIL.Cells.LiquidCell TILCell(
      liquidType=sim.liquidType1,
      cellGeometry(
        each final finHeatTransferAreaRatio=0,
        final length=tubeGeometry.length,
        final volume=tubeGeometry.innerVolume,
        final heatTransferArea=tubeGeometry.innerHeatTransferArea,
        each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
        each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
      m_flowStart=1e-4,
      TStart=283.15,
      redeclare model HeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
      redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      steadyStateContinuity=false,
      steadyStateEnergyBalance=false)
      annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibCell.T - TILCell.T
      "Difference of calculated liquid temperature";
    Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
      "Difference of calculated wall temperature";

    Real diff_m = SorpLibCell.mass - TILCell.mass
      "Difference of calculated mass";
    Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
      "Difference of calculated mass flow at port A";
    Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
      "Difference of calculated mass flow at port B";
    Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
      "Difference of calculated hydraulic mass flow";

    Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
      "Difference of calculated hydraulic heat flow";

    Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
      TILCell.heatTransfer.alphaA
      "Difference of calculated heat transfer";
    Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
      TILCell.pressureDrop.pressureDrop
      "Difference of calculated pressure drop";

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port,SorpLibCell. portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(SorpLibCell.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort,SorpLibCell. heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));

    connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
        points={{-40,-40},{-10,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
        points={{10,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
        points={{0,-60},{0,-49.8}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_TIL_NotSteadyNotSteady;

  model Test_LiquidCell_TIL_NotSteadyNotSteady_VariableMFlow
    "Model to test liquid cells: Non-steady-state balances"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell SorpLibCell(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlpha (                         constantAlpha=5),
      steadyStateEnergy=false,
      steadyStateContinuity=false)
      "Model of a liquid cell using finite volume approach for balancing"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    TIL.Cells.LiquidCell TILCell(
      liquidType=sim.liquidType1,
      cellGeometry(
        each final finHeatTransferAreaRatio=0,
        final length=tubeGeometry.length,
        final volume=tubeGeometry.innerVolume,
        final heatTransferArea=tubeGeometry.innerHeatTransferArea,
        each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
        each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
      m_flowStart=1e-4,
      TStart=283.15,
      redeclare model HeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
      redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
      steadyStateContinuity=false,
      steadyStateEnergyBalance=false)
      annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

    //
    // Definition of boundaries
    //
  protected
    Modelica.Blocks.Sources.Sine m_flow_input(
      amplitude=0.001,
      freqHz=1/500)
      "Input signal for mass flow"
      annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=0.001,
      use_massFlowRateInput=true)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001,
      use_massFlowRateInput=true)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibCell.T - TILCell.T
      "Difference of calculated liquid temperature";
    Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
      "Difference of calculated wall temperature";

    Real diff_m = SorpLibCell.mass - TILCell.mass
      "Difference of calculated mass";
    Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
      "Difference of calculated mass flow at port A";
    Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
      "Difference of calculated mass flow at port B";
    Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
      "Difference of calculated hydraulic mass flow";

    Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
      "Difference of calculated hydraulic heat flow";

    Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
      TILCell.heatTransfer.alphaA
      "Difference of calculated heat transfer";
    Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
      TILCell.pressureDrop.pressureDrop
      "Difference of calculated pressure drop";

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port,SorpLibCell. portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(SorpLibCell.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort,SorpLibCell. heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));

    connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
        points={{-40,-40},{-10,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
        points={{10,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
        points={{0,-60},{0,-49.8}},
        color={204,0,0},
        thickness=0.5));

    connect(m_flow_input.y, boundary_inlet1.m_flow_in) annotation (Line(points={{-69,
            0},{-60,0},{-60,42},{-44,42}}, color={0,0,127}));
    connect(m_flow_input.y, boundary_inlet2.m_flow_in) annotation (Line(points={{-69,
            0},{-60,0},{-60,-38},{-44,-38}}, color={0,0,127}));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_TIL_NotSteadyNotSteady_VariableMFlow;

  model Test_LiquidCell_AB
    "Model to test liquid cells"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell liquidCell1(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=false,
      steadyStateContinuity=false)
      "Model of a liquid cell using finite volume approach for balancing: No steady-state balances"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    WillBeRemoved.Liquid.LiquidCell liquidCell2(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=false,
      steadyStateContinuity=true)
      "Model of a liquid cell using finite volume approach for balancing: Steady-state mass balance"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    WillBeRemoved.Liquid.LiquidCell liquidCell3(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=true,
      steadyStateContinuity=true)
      "Model of a liquid cell using finite volume approach for balancing: Steady-state balances"
      annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=-0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=-0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-10},{44,10}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet3(
      boundaryType="m_flow",
      m_flowFixed=-0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet3(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary3(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port, liquidCell1.portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell1.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort, liquidCell1.heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));
    connect(boundary_inlet2.port, liquidCell2.portA) annotation (Line(
        points={{-40,0},{-7,0}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell2.portB, boundary_outlet2.port) annotation (Line(
        points={{5,0},{40,0}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, liquidCell2.heatPort) annotation (Line(
        points={{0,20},{0,6}},
        color={204,0,0},
        thickness=0.5));
    connect(boundary_inlet3.port, liquidCell3.portA) annotation (Line(
        points={{-40,-40},{-7,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell3.portB, boundary_outlet3.port) annotation (Line(
        points={{5,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary3.heatPort, liquidCell3.heatPort) annotation (Line(
        points={{0,-20},{0,-34}},
        color={204,0,0},
        thickness=0.5));

    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_AB;

  model Test_LiquidCell_BA
    "Model to test liquid cells"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WillBeRemoved.Liquid.LiquidCell liquidCell1(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=false,
      steadyStateContinuity=false)
      "Model of a liquid cell using finite volume approach for balancing: No steady-state balances"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    WillBeRemoved.Liquid.LiquidCell liquidCell2(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=false,
      steadyStateContinuity=true)
      "Model of a liquid cell using finite volume approach for balancing: Steady-state mass balance"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    WillBeRemoved.Liquid.LiquidCell liquidCell3(
      redeclare model HeatTransferModel =
          Liquid.Liquid.ConstantAlphaA (                         constantAlphaA=5),
      steadyStateEnergy=true,
      steadyStateContinuity=true)
      "Model of a liquid cell using finite volume approach for balancing: Steady-state balances"
      annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
      boundaryType="m_flow",
       m_flowFixed=0.001)
       "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-10},{44,10}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));

    TIL.LiquidComponents.Boundaries.Boundary boundary_inlet3(
      boundaryType="m_flow",
      m_flowFixed=0.001)
      "Boundary at inlet of fluid cell"
      annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
    TIL.LiquidComponents.Boundaries.Boundary boundary_outlet3(
      boundaryType="p")
      "Boundary at outlet of fluid cell"
      annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary3(
      boundaryType="Q_flow",
      Q_flowFixed=-100)
      "Heat source boundary of fluid cell"
      annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

  equation
    //
    // Connections
    //
    connect(boundary_inlet1.port, liquidCell1.portA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell1.portB, boundary_outlet1.port) annotation (Line(
        points={{5,40},{40,40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary1.heatPort, liquidCell1.heatPort) annotation (Line(
        points={{0,60},{0,46}},
        color={204,0,0},
        thickness=0.5));
    connect(boundary_inlet2.port, liquidCell2.portA) annotation (Line(
        points={{-40,0},{-7,0}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell2.portB, boundary_outlet2.port) annotation (Line(
        points={{5,0},{40,0}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary2.heatPort, liquidCell2.heatPort) annotation (Line(
        points={{0,20},{0,6}},
        color={204,0,0},
        thickness=0.5));
    connect(boundary_inlet3.port, liquidCell3.portA) annotation (Line(
        points={{-40,-40},{-7,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(liquidCell3.portB, boundary_outlet3.port) annotation (Line(
        points={{5,-40},{40,-40}},
        color={0,170,238},
        thickness=0.5));
    connect(heatBoundary3.heatPort, liquidCell3.heatPort) annotation (Line(
        points={{0,-20},{0,-34}},
        color={204,0,0},
        thickness=0.5));

    annotation (experiment(StopTime=1000));
  end Test_LiquidCell_BA;

  model Test_WallCell_TIL
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    Wall.WallCell SorpLibWall(
      cellGeometry(volume=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)),
      redeclare model HeatTransferModel_NS =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=10),
      redeclare model HeatTransferModel_WE =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=1e12),
      balancingWallElement=Internals.Types.BalancingWallElement.NSandWE)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,40},{10,60}})));

    TIL.Cells.WallCell TILWall(
      cellGeometry(
           final length=tubeGeometry.length,
           final volume=(tubeGeometry.outerCrossSectionalArea - tubeGeometry.innerCrossSectionalArea)*tubeGeometry.length),
      redeclare model HeatTransferModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (constantR=10),
      TInitialWall=283.15)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-60},{10,-40}})));

    //
    // Definition of geometry model for TIL cell
    //
  protected
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibWall.T - TILWall.wallStateTemperature
      "Difference of wall temperature";
    Real diff_derT = der(SorpLibWall.T) - der(TILWall.wallStateTemperature)
      "Difference of derivative of wall temperature";

    Real diff_Q_flow_N = SorpLibWall.heatPort_N.Q_flow - TILWall.portN.Q_flow
      "Difference of heat flow north";
    Real diff_Q_flow_E = SorpLibWall.heatPort_E.Q_flow - TILWall.portE.Q_flow
      "Difference of heat flow east";
    Real diff_Q_flow_S = SorpLibWall.heatPort_S.Q_flow - TILWall.portS.Q_flow
      "Difference of heat flow south";
    Real diff_Q_flow_W = SorpLibWall.heatPort_W.Q_flow - TILWall.portW.Q_flow
      "Difference of heat flow west";

  equation

    annotation (experiment(StopTime=100000));
  end Test_WallCell_TIL;

  model Test_WallCell_TIL_NS
    "Model to test wall cell: North-south heat flows"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    Wall.WallCell SorpLibWall(
      cellGeometry(volume=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)),
      redeclare model HeatTransferModel_NS =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=10),
      redeclare model HeatTransferModel_WE =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=1e12),
      balancingWallElement=Internals.Types.BalancingWallElement.NSandWE)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,40},{10,60}})));

    TIL.Cells.WallCell TILWall(
      cellGeometry(
           final length=tubeGeometry.length,
           final volume=(tubeGeometry.outerCrossSectionalArea - tubeGeometry.innerCrossSectionalArea)*tubeGeometry.length),
      redeclare model HeatTransferModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (constantR=10),
      TInitialWall=283.15)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-60},{10,-40}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N1(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S1(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-80})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibWall.T - TILWall.wallStateTemperature
      "Difference of wall temperature";
    Real diff_derT = der(SorpLibWall.T) - der(TILWall.wallStateTemperature)
      "Difference of derivative of wall temperature";

    Real diff_Q_flow_N = SorpLibWall.heatPort_N.Q_flow - TILWall.portN.Q_flow
      "Difference of heat flow north";
    Real diff_Q_flow_E = SorpLibWall.heatPort_E.Q_flow - TILWall.portE.Q_flow
      "Difference of heat flow east";
    Real diff_Q_flow_S = SorpLibWall.heatPort_S.Q_flow - TILWall.portS.Q_flow
      "Difference of heat flow south";
    Real diff_Q_flow_W = SorpLibWall.heatPort_W.Q_flow - TILWall.portW.Q_flow
      "Difference of heat flow west";

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, SorpLibWall.heatPort_N) annotation (Line(
        points={{0,80},{0,60}},
        color={204,0,0},
        thickness=0.5));
    connect(SorpLibWall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,40},{0,20}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_N1.heatPort, TILWall.portN) annotation (Line(
        points={{0,-20},{0,-40}},
        color={204,0,0},
        thickness=0.5));
    connect(TILWall.portS, heatBoundary_S1.heatPort) annotation (Line(
        points={{0,-60},{0,-80}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=100000));
  end Test_WallCell_TIL_NS;

  model Test_WallCell_TIL_NESW
    "Model to test wall cell: North-east-south-west heat flows"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    Wall.WallCell SorpLibWall(
      cellGeometry(volume=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)),
      redeclare model HeatTransferModel_NS =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=10),
      redeclare model HeatTransferModel_WE =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
            constantR=1e12),
      balancingWallElement=Internals.Types.BalancingWallElement.NSandWE)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,40},{10,60}})));

    TIL.Cells.WallCell TILWall(
      cellGeometry(
           final length=tubeGeometry.length,
           final volume=(tubeGeometry.outerCrossSectionalArea - tubeGeometry.innerCrossSectionalArea)*tubeGeometry.length),
      redeclare model HeatTransferModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (constantR=10),
      TInitialWall=283.15)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-60},{10,-40}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,50})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,50})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N1(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S1(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-80})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W1(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,-50})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E1(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,-50})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
  public
    Real diff_T = SorpLibWall.T - TILWall.wallStateTemperature
      "Difference of wall temperature";
    Real diff_derT = der(SorpLibWall.T) - der(TILWall.wallStateTemperature)
      "Difference of derivative of wall temperature";

    Real diff_Q_flow_N = SorpLibWall.heatPort_N.Q_flow - TILWall.portN.Q_flow
      "Difference of heat flow north";
    Real diff_Q_flow_E = SorpLibWall.heatPort_E.Q_flow - TILWall.portE.Q_flow
      "Difference of heat flow east";
    Real diff_Q_flow_S = SorpLibWall.heatPort_S.Q_flow - TILWall.portS.Q_flow
      "Difference of heat flow south";
    Real diff_Q_flow_W = SorpLibWall.heatPort_W.Q_flow - TILWall.portW.Q_flow
      "Difference of heat flow west";

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, SorpLibWall.heatPort_N) annotation (Line(
        points={{0,80},{0,60}},
        color={204,0,0},
        thickness=0.5));
    connect(SorpLibWall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,40},{0,20}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_W.heatPort, SorpLibWall.heatPort_W) annotation (Line(
        points={{-40,50},{-10,50}},
        color={204,0,0},
        thickness=0.5));
    connect(SorpLibWall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
        points={{10,50},{40,50}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_N1.heatPort, TILWall.portN) annotation (Line(
        points={{0,-20},{0,-40}},
        color={204,0,0},
        thickness=0.5));
    connect(TILWall.portS, heatBoundary_S1.heatPort) annotation (Line(
        points={{0,-60},{0,-80}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_W1.heatPort, TILWall.portW) annotation (Line(
        points={{-40,-50},{-10,-50}},
        color={204,0,0},
        thickness=0.5));
    connect(TILWall.portE, heatBoundary_E1.heatPort) annotation (Line(
        points={{10,-50},{40,-50}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=100000));
  end Test_WallCell_TIL_NESW;

  model Test_WallCell_TIL_NESW_GeometryBased
    "Model to test wall cell: North-east-south-west heat flows and geometric heat resistances"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    Wall.WallCell SorpLibWall(
      cellGeometry(volume=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)),
      balancingWallElement=Internals.Types.BalancingWallElement.NSandWE,
      redeclare model HeatTransferModel_NS =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
      redeclare model HeatTransferModel_WE =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
          (crossSectionalArea=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)))
      "Wall model"
      annotation (Placement(transformation(extent={{-10,40},{10,60}})));

    TIL.Cells.WallCell TILWall(
      cellGeometry(
           final length=tubeGeometry.length,
           final volume=(tubeGeometry.outerCrossSectionalArea - tubeGeometry.innerCrossSectionalArea)*tubeGeometry.length),
      redeclare model HeatTransferModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.GeometryBasedConduction,
      TInitialWall=283.15)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-60},{10,-40}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,20})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,50})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,50})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N1(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S1(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-80})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W1(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,-50})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E1(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,-50})));

    //
    // Definition of geometry model for TIL cell
    //
    inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
      wallThickness=0.001,
      length=1)
      "Tube geometry for TIL cell"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    //
    // Definition of variables
    //
    //
    // Reason for differences: Heat resistance for north-south direction
    // calculated with TIL is wrong. Within TIL, it is assumed that heat heat
    // resistances of portS-center and center-portN are equal. However, position
    // of state variable in SorpLib is located at average diameter
    // (d_inner + d_outer) / 2.
    //
  public
    Real diff_T = SorpLibWall.T - TILWall.wallStateTemperature
      "Difference of wall temperature";
    Real diff_derT = der(SorpLibWall.T) - der(TILWall.wallStateTemperature)
      "Difference of derivative of wall temperature";

    Real diff_Q_flow_N = SorpLibWall.heatPort_N.Q_flow - TILWall.portN.Q_flow
      "Difference of heat flow north";
    Real diff_Q_flow_E = SorpLibWall.heatPort_E.Q_flow - TILWall.portE.Q_flow
      "Difference of heat flow east";
    Real diff_Q_flow_S = SorpLibWall.heatPort_S.Q_flow - TILWall.portS.Q_flow
      "Difference of heat flow south";
    Real diff_Q_flow_W = SorpLibWall.heatPort_W.Q_flow - TILWall.portW.Q_flow
      "Difference of heat flow west";

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, SorpLibWall.heatPort_N) annotation (Line(
        points={{0,80},{0,60}},
        color={204,0,0},
        thickness=0.5));
    connect(SorpLibWall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,40},{0,20}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_W.heatPort, SorpLibWall.heatPort_W) annotation (Line(
        points={{-40,50},{-10,50}},
        color={204,0,0},
        thickness=0.5));
    connect(SorpLibWall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
        points={{10,50},{40,50}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_N1.heatPort, TILWall.portN) annotation (Line(
        points={{0,-20},{0,-40}},
        color={204,0,0},
        thickness=0.5));
    connect(TILWall.portS, heatBoundary_S1.heatPort) annotation (Line(
        points={{0,-60},{0,-80}},
        color={204,0,0},
        thickness=0.5));
    connect(heatBoundary_W1.heatPort, TILWall.portW) annotation (Line(
        points={{-40,-50},{-10,-50}},
        color={204,0,0},
        thickness=0.5));
    connect(TILWall.portE, heatBoundary_E1.heatPort) annotation (Line(
        points={{10,-50},{40,-50}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=100000));
  end Test_WallCell_TIL_NESW_GeometryBased;

  model Test_WallCell
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    Wall.WallCell wall(balancingWallElement=Internals.Types.BalancingWallElement.NoResistances)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  equation

    annotation (experiment(StopTime=100000));
  end Test_WallCell;

  model Test_WallCell_NS
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    Wall.WallCell wall "Wall model"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-40})));

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, wall.heatPort_N) annotation (Line(
        points={{0,40},{0,10}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,-10},{0,-40}},
        color={204,0,0},
        thickness=0.5));

    annotation (experiment(StopTime=100000));
  end Test_WallCell_NS;

  model Test_WallCell_WE
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    Wall.WallCell wall(balancingWallElement=Internals.Types.BalancingWallElement.WE)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,0})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,0})));

  equation
    //
    // Connections
    //
    connect(heatBoundary_W.heatPort, wall.heatPort_W) annotation (Line(
        points={{-40,0},{-10,0}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
        points={{10,0},{40,0}},
        color={204,0,0},
        thickness=0.5));

    annotation (experiment(StopTime=100000));
  end Test_WallCell_WE;

  model Test_WallCell_NESW
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    Wall.WallCell wall(balancingWallElement=Internals.Types.BalancingWallElement.NSandWE)
      "Wall model"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-40})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=333.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,0})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,0})));

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, wall.heatPort_N) annotation (Line(
        points={{0,40},{0,10}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,-10},{0,-40}},
        color={204,0,0},
        thickness=0.5));

    connect(heatBoundary_W.heatPort, wall.heatPort_W) annotation (Line(
        points={{-40,0},{-10,0}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
        points={{10,0},{40,0}},
        color={204,0,0},
        thickness=0.5));
    annotation (experiment(StopTime=100000));
  end Test_WallCell_NESW;

  model Test_WallCell_NESW_GeometryBasedResistances
    "Model to test wall cell"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    Wall.WallCell wall(
      balancingWallElement=Internals.Types.BalancingWallElement.NSandWE,
      redeclare model HeatTransferModel_WE =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased,
      redeclare model HeatTransferModel_NS =
          Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
          (d_inner=0.01, d_outer=1)) "Wall model"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=363.15)
      "Heat source boundary at N port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
      Q_flowFixed=100,
      boundaryType="T")
      "Heat source boundary at S port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-40})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
      Q_flowFixed=100,
      boundaryType="T",
      TFixed=333.15) "Heat source boundary at W port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,0})));

    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
      Q_flowFixed=100,
      boundaryType="T") "Heat source boundary at E port"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,0})));

  equation
    //
    // Connections
    //
    connect(heatBoundary_N.heatPort, wall.heatPort_N) annotation (Line(
        points={{0,40},{0,10}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
        points={{0,-10},{0,-40}},
        color={204,0,0},
        thickness=0.5));

    connect(heatBoundary_W.heatPort, wall.heatPort_W) annotation (Line(
        points={{-40,0},{-10,0}},
        color={204,0,0},
        thickness=0.5));
    connect(wall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
        points={{10,0},{40,0}},
        color={204,0,0},
        thickness=0.5));
    annotation (experiment(StopTime=100000));
  end Test_WallCell_NESW_GeometryBasedResistances;

  model Test_WorkingPairCell_SorpLib
    "Model to test working pair cells"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(
      redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WorkingPairCell workingPairCell(
      m_sorbent=5,
      xInitial=0.25,
      use_state_pT=false,
      redeclare model WorkingPair =
          WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy (
            type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.Bonding,
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
      nPorts_B=1) "Working pair cell"
      annotation (Placement(transformation(extent={{-10,40},{10,60}})));

    SorpLib.Components.Cells.Adsorbent.Adsorbent SorpLibWorkingPair(
      redeclare model AdsorbentAdsorbateModel =
          SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
      includeDefaultSummary=false,
      massAdsorbent=5,
      xInitial=0.25,
      abortion=SorpLib.Internals.Types.Abortion.Off,
      TInitial=298.15,
      characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Inverse)
      "Working pair cell"
      annotation (Placement(transformation(extent={{-8,-60},{12,-40}})));

  protected
    Modelica.Blocks.Sources.Step stepVLEBoundary1(
      height=-0.003,
      offset=0.003,
      startTime=200)
      "Step for input mass flow rate"
      annotation (Placement(transformation(extent={{-75,-5},{-65,5}})));

    SorpLib.Components.HeatTransfer.HeatTransfer heatTransfer2(
      redeclare model HeatTransfer =
          SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA
          ( constantAlphaA=100)) "Heat transfer model for working pair cell"
      annotation (Placement(transformation(extent={{-8,-4},{8,4}},rotation=270,origin={0,-26})));

    Components.HeatTransfers.HeatTransfer heatTransfer1(redeclare model
        HeatTransfer =
          Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
            constantAlphaA=100)) "Heat transfer model for working pair cell"
      annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={0,74})));

    //
    // Definition of boundaries
    //
  protected
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
      use_massFlowRateInput=true) "VLE boundary at working cell port A"
      annotation(Placement(transformation(extent={{-44,40},{-36,60}})));
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
      hFixed=2538000) "VLE boundary at working cell port B"
      annotation(Placement(transformation(extent={{36,40},{44,60}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,90})));

    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA2(
      use_massFlowRateInput=true) "VLE boundary at working cell port A"
      annotation(Placement(transformation(extent={{-44,-60},{-36,-40}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-10})));
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB2(
      hFixed=2538000)
      "VLE boundary at working cell port B"
      annotation(Placement(transformation(extent={{36,-60},{44,-40}})));

    //
    // Definition of variables
    //
  public
    Real diff_p = workingPairCell.p - SorpLibWorkingPair.p
      "Difference of equilibrium pressure";
    Real diff_T = workingPairCell.T - SorpLibWorkingPair.T
      "Difference of equilibrium temperature";
    Real diff_x = workingPairCell.x - SorpLibWorkingPair.x
      "Difference of equilibrium loading";

  equation
    //
    // Connections
    //
    connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
        points={{0,90},{0,84}},
        color={204,0,0},
        thickness=0.5));
    connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
        points={{-40,50},{-7,50}},
        color={153,204,0},
        thickness=0.5));
    connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
        points={{40,50},{5,50}},
        color={153,204,0},
        thickness=0.5));
    connect(boundaryA2.port, SorpLibWorkingPair.vlePortA) annotation (Line(
        points={{-40,-50},{-5.2,-50}},
        color={153,204,0},
        thickness=0.5));
    connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
        Line(
        points={{0,64},{0,56}},
        color={204,0,0},
        thickness=0.5));
    connect(boundaryB2.port, SorpLibWorkingPair.vlePortB) annotation (Line(
        points={{40,-50},{9.2,-50}},
        color={153,204,0},
        thickness=0.5));
    connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,
            0},{-60,0},{-60,52},{-44,52}}, color={0,0,127}));
    connect(stepVLEBoundary1.y, boundaryA2.m_flow_in) annotation (Line(points={{-64.5,
            0},{-60,0},{-60,-48},{-44,-48}}, color={0,0,127}));
    connect(heatBoundary2.heatPort, heatTransfer2.heatPortA) annotation (Line(
        points={{0,-10},{0,-18}},
        color={204,0,0},
        thickness=0.5));
    connect(heatTransfer2.heatPortB[1], SorpLibWorkingPair.heatPortB) annotation (
       Line(
        points={{0,-34},{2,-34},{2,-44}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_WorkingPairCell_SorpLib;

  model Test_WorkingPairCell_SteadyMass "Model to test working pair cells"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(
      redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WorkingPairCell workingPairCell(
      m_sorbent=5,
      xInitial=0.25,
      use_state_pT=false,
      redeclare model WorkingPair =
          WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy (type_isotherm=
              Internals.Types.Isotherm.Classical, type_AdsorptionEnthalpy=
              Internals.Types.AdsorptionEnthalpy.Bonding),
      steadyStateContinuity=true,
      nPorts_B=1) "Working pair cell"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  protected
    Components.HeatTransfers.HeatTransfer heatTransfer1(redeclare model
        HeatTransfer =
          Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
            constantAlphaA=100)) "Heat transfer model for working pair cell"
      annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={0,24})));

    Modelica.Blocks.Sources.Step stepVLEBoundary1(
      height=-0.003,
      offset=0.003,
      startTime=200)
      "Step for input mass flow rate"
      annotation (Placement(transformation(extent={{-75,-3},{-65,7}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
      use_massFlowRateInput=true)
      "VLE boundary at working cell port A"
      annotation(Placement(transformation(extent={{-44,-10},{-36,10}})));
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
      hFixed=2538000)
      "VLE boundary at working cell port B"
      annotation(Placement(transformation(extent={{36,-10},{44,10}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

  equation
    //
    // Connections
    //
    connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
        points={{0,40},{0,34}},
        color={204,0,0},
        thickness=0.5));
    connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
        points={{-40,0},{-7,0}},
        color={153,204,0},
        thickness=0.5));
    connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
        points={{40,0},{5,0}},
        color={153,204,0},
        thickness=0.5));
    connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
        Line(
        points={{0,14},{0,6}},
        color={204,0,0},
        thickness=0.5));
    connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,2},
            {-44,2}},                      color={0,0,127}));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_WorkingPairCell_SteadyMass;

  model Test_WorkingPairCell_Gas
    "Model to test working pair cells using gas media models"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(
      redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
        Media.TILMediaDefinition.Gas.TILMedia_H2O gasType1)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WorkingPairCell workingPairCell(
      m_sorbent=5,
      xInitial=0.25,
      steadyStateContinuity=false,
      use_state_pT=true,
      redeclare model WorkingPair = WillBeRemoved.Media_RS.H2O_Zeolite5A_Wang (
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
      nPorts_B=1) "Working pair cell"
      annotation (Placement(transformation(extent={{-10,30},{10,50}})));

    WorkingPair.WorkingPairCell_Gas workingPairCell1(
      m_sorbent=5,
      xInitial=0.25,
      steadyStateContinuity=false,
      redeclare model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Zeolite5A_Wang_Gas (type_isotherm=
              TransHeat.Internals.Types.Isotherm.Inverse)) "Working pair cell"
      annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));

  protected
    Components.HeatTransfers.HeatTransfer heatTransfer1(redeclare model
        HeatTransfer =
          Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
            constantAlphaA=100)) "Heat transfer model for working pair cell"
      annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={0,64})));

    Components.HeatTransfers.HeatTransfer heatTransfer2(redeclare model
        HeatTransfer =
          Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
            constantAlphaA=100)) "Heat transfer model for working pair cell"
      annotation (Placement(transformation(
          extent={{-10,-6},{10,6}},
          rotation=270,
          origin={0,-36})));

    Modelica.Blocks.Sources.Step stepVLEBoundary1(
      height=-0.003,
      offset=0.003,
      startTime=200)
      "Step for input mass flow rate"
      annotation (Placement(transformation(extent={{-75,37},{-65,47}})));

    Modelica.Blocks.Sources.Step stepVLEBoundary2(
      height=-0.003,
      offset=0.003,
      startTime=200)
      "Step for input mass flow rate"
      annotation (Placement(transformation(extent={{-75,-63},{-65,-53}})));

    //
    // Definition of boundaries
    //
  protected
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
      use_massFlowRateInput=true, streamVariablesInputType="T",
      TFixed=353.15)
      "VLE boundary at working cell port A"
      annotation(Placement(transformation(extent={{-44,30},{-36,50}})));
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
        streamVariablesInputType="h")
      "VLE boundary at working cell port B"
      annotation(Placement(transformation(extent={{36,30},{44,50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));

    TIL.GasComponents.Boundaries.Boundary boundaryA2(
      use_massFlowRateInput=true, streamVariablesInputType="T",
      TFixed=353.15)
      "VLE boundary at working cell port A"
      annotation(Placement(transformation(extent={{-44,-70},{-36,-50}})));
    TIL.GasComponents.Boundaries.Boundary boundaryB2(streamVariablesInputType=
         "h")
      "VLE boundary at working cell port B"
      annotation(Placement(transformation(extent={{36,-70},{44,-50}})));
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

  equation
    //
    // Connections
    //
    connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
        points={{0,80},{0,74}},
        color={204,0,0},
        thickness=0.5));
    connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
        points={{-40,40},{-7,40}},
        color={153,204,0},
        thickness=0.5));
    connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
        points={{40,40},{5,40}},
        color={153,204,0},
        thickness=0.5));
    connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
        Line(
        points={{0,54},{0,46}},
        color={204,0,0},
        thickness=0.5));
    connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,
            42},{-44,42}},                 color={0,0,127}));
    connect(heatBoundary2.heatPort,heatTransfer2. heatPortA[1]) annotation (Line(
        points={{0,-20},{0,-26}},
        color={204,0,0},
        thickness=0.5));
    connect(stepVLEBoundary2.y,boundaryA2. m_flow_in) annotation (Line(points={{-64.5,
            -58},{-44,-58}},               color={0,0,127}));
    connect(boundaryA2.port, workingPairCell1.gasPortA) annotation (Line(
        points={{-40,-60},{-7,-60}},
        color={255,153,0},
        thickness=0.5));
    connect(workingPairCell1.gasPortB, boundaryB2.port) annotation (Line(
        points={{5,-60},{40,-60}},
        color={255,153,0},
        thickness=0.5));
    connect(heatTransfer2.heatPortB[1], workingPairCell1.heatPortB)
      annotation (Line(
        points={{0,-46},{0,-54}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_WorkingPairCell_Gas;

  model Test_BinaryWorkingPairCell_Superposition
    "Tester for binary working pair cell based on superposition approach"
    extends Modelica.Icons.Example;

    //
    // Definition of system information manager
    //
    inner TIL.SystemInformationManager sim(
      redeclare replaceable TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
      redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2)
      "System Information Manager"
      annotation (Placement(transformation(extent={{80,80},{100,100}})));

    //
    // Definition of models
    //
    WorkingPair.BinaryWorkingPairCell_Superposition multiWorkingPairCell(
        redeclare model WorkingPair_comp1 =
          TransHeat.WillBeRemoved.Media_RS.H2O_Silicagel123_Henninger (
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
            type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding),
        redeclare model WorkingPair_comp2 =
          TransHeat.WillBeRemoved.Media_RS.EtOH_Silicagel_LambertEtAl (
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
            type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding))
      "Model for binary working pair cell"
      annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

    //
    // Annotations
    //
    annotation (experiment(StopTime=1000));
  end Test_BinaryWorkingPairCell_Superposition;

  model Test_BinaryWorkingPairCell_Superposition_Heatflow_in
    "Tester for binary working pair cell based on superposition approach: Heat port"
    extends Test_BinaryWorkingPairCell_Superposition;

    //
    // Definition of auxillary models
    //
  protected
    Components.HeatTransfers.HeatTransfer heatTransfer(
      redeclare model HeatTransfer =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
      "Heat transfer model for working pair cell"
      annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,44})));

    //
    // Definition of boundaries
    //
    TIL.OtherComponents.Thermal.HeatBoundary heatBoundary(
      Q_flowFixed=25,
      boundaryType="T",
      TFixed=433.15)
      "Heat boundary for working pair cell"
      annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

  equation
    //
    // Connections
    //
    connect(heatBoundary.heatPort,heatTransfer.heatPortA[1]) annotation (Line(
        points={{0,60},{0,54}},
        color={204,0,0},
        thickness=0.5));
    connect(heatTransfer.heatPortB[1], multiWorkingPairCell.heatPortB)
      annotation (Line(
        points={{0,34},{0,12}},
        color={204,0,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_Heatflow_in;

  model Test_BinaryWorkingPairCell_Superposition_Heatflow_out
    "Tester for binary working pair cell based on superposition approach: Heat port"
    extends Test_BinaryWorkingPairCell_Superposition_Heatflow_in(heatBoundary(
          TFixed=278.15));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_Heatflow_out;

  model Test_BinaryWorkingPairCell_Superposition_PortA_Comp1
    "Tester for binary working pair cell based on superposition approach: Port A"
    extends Test_BinaryWorkingPairCell_Superposition;

    //
    // Definition of auxillary models
    //
  protected
    Modelica.Blocks.Sources.Sine stepGasBoundary(
      offset=0,
      startTime=0,
      freqHz=1/200,
      amplitude=-0.00075)
      "Boundary for component 1"
      annotation (Placement(transformation(extent={{-85,-5},{-75,5}})));

    // Definition of boundaries
    //
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA(
      vleFluidType=sim.vleFluidType1,
      streamVariablesInputType="T",
      m_flowFixed=-0.001,
      TFixed=303.15,
      use_massFlowRateInput=true)
      "VLE boundary for port A of working pair cell"
      annotation(Placement(transformation(extent={{-64,10},{-56,-10}})));

  equation
    //
    // Connections
    //
    connect(stepGasBoundary.y, boundaryA.m_flow_in) annotation (Line(points={{-74.5,
            0},{-70,0},{-70,-2},{-64,-2}}, color={0,0,127}));
    connect(boundaryA.port, multiWorkingPairCell.vlePortA[1]) annotation (Line(
        points={{-60,0},{-14,0}},
        color={153,204,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_PortA_Comp1;

  model Test_BinaryWorkingPairCell_Superposition_PortA_Comp2
    "Tester for binary working pair cell based on superposition approach: Port A"
    extends Test_BinaryWorkingPairCell_Superposition;

    //
    // Definition of auxillary models
    //
  protected
    Modelica.Blocks.Sources.Sine stepGasBoundary(
      offset=0,
      startTime=0,
      freqHz=1/200,
      amplitude=-0.00075)
      "Boundary for component 1"
      annotation (Placement(transformation(extent={{-85,-5},{-75,5}})));

    // Definition of boundaries
    //
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryA(
      vleFluidType=sim.vleFluidType2,
      streamVariablesInputType="T",
      m_flowFixed=-0.001,
      TFixed=303.15,
      use_massFlowRateInput=true)
      "VLE boundary for port A of working pair cell"
      annotation(Placement(transformation(extent={{-64,10},{-56,-10}})));

  equation
    //
    // Connections
    //
    connect(stepGasBoundary.y, boundaryA.m_flow_in) annotation (Line(points={{-74.5,
            0},{-70,0},{-70,-2},{-64,-2}}, color={0,0,127}));
    connect(boundaryA.port, multiWorkingPairCell.vlePortA[2]) annotation (Line(
        points={{-60,0},{-14,0}},
        color={153,204,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_PortA_Comp2;

  model Test_BinaryWorkingPairCell_Superposition_PortB_Comp1
    "Tester for binary working pair cell based on superposition approach: Port B"
    extends Test_BinaryWorkingPairCell_Superposition;

    //
    // Definition of auxillary models
    //
  protected
    Modelica.Blocks.Sources.Sine stepGasBoundary(
      offset=0,
      startTime=0,
      freqHz=1/200,
      amplitude=+0.00075)
      "Boundary for component 1"
      annotation (Placement(transformation(extent={{85,-5},{75,5}})));

    // Definition of boundaries
    //
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB(
      vleFluidType=sim.vleFluidType1,
      streamVariablesInputType="T",
      m_flowFixed=-0.001,
      TFixed=303.15,
      use_massFlowRateInput=true) "VLE boundary for port B of working pair cell"
      annotation(Placement(transformation(extent={{64,10},{56,-10}})));

  equation
    //
    // Connections
    //
    connect(stepGasBoundary.y,boundaryB. m_flow_in) annotation (Line(points={{74.5,0},
            {69.5,0},{69.5,-2},{64,-2}},   color={0,0,127}));
    connect(multiWorkingPairCell.vlePortB[1], boundaryB.port) annotation (Line(
        points={{10,0},{60,0}},
        color={153,204,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_PortB_Comp1;

  model Test_BinaryWorkingPairCell_Superposition_PortB_Comp2
    "Tester for binary working pair cell based on superposition approach: Port B"
    extends Test_BinaryWorkingPairCell_Superposition;

    //
    // Definition of auxillary models
    //
  protected
    Modelica.Blocks.Sources.Sine stepGasBoundary(
      offset=0,
      startTime=0,
      freqHz=1/200,
      amplitude=+0.00075)
      "Boundary for component 1"
      annotation (Placement(transformation(extent={{85,-5},{75,5}})));

    // Definition of boundaries
    //
    TIL.VLEFluidComponents.Boundaries.Boundary boundaryB(
      vleFluidType=sim.vleFluidType2,
      streamVariablesInputType="T",
      m_flowFixed=-0.001,
      TFixed=303.15,
      use_massFlowRateInput=true) "VLE boundary for port B of working pair cell"
      annotation(Placement(transformation(extent={{64,10},{56,-10}})));

  equation
    //
    // Connections
    //
    connect(stepGasBoundary.y,boundaryB. m_flow_in) annotation (Line(points={{74.5,0},
            {69.5,0},{69.5,-2},{64,-2}},   color={0,0,127}));
    connect(multiWorkingPairCell.vlePortB[2], boundaryB.port) annotation (Line(
        points={{10,0},{60,0}},
        color={153,204,0},
        thickness=0.5));

    //
    // Annotations
    //
    annotation (experiment(StopTime=500));
  end Test_BinaryWorkingPairCell_Superposition_PortB_Comp2;

  package Tester "Package containing test models for valves"
  extends Internals.ClassTypes.ApplicationPackage;
    model Test_VLEValve_ConstantFillingLevel
      "Model to test VLE valve that ensured a constant filling level of one component"
      extends Modelica.Icons.Example;

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      WillBeRemoved.PureFluid condenser(
        volume=0.002,
        dInitial=200,
        nPorts_Vapour=1,
        nPorts_Liquid=1) "Dummy model for condenser"
        annotation (Placement(transformation(extent={{-10,40},{10,60}})));

      VLEValve_ConstantFillingLevel vLEValve_ConstantFillingLevel(
        setPoint_fillingLevel=0.1,
        restrictFlow_BA=true,
        fillingLevel=condenser.l_relative) "Ideal return valve" annotation (
          Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={0,0})));

      WillBeRemoved.PureFluid evaporator(
        dInitial=300,
        nPorts_Liquid=1,
        nPorts_Vapour=1) "Dummy model for evaporator"
        annotation (Placement(transformation(extent={{-10,-40},{10,-60}})));

    protected
      Components.HeatTransfers.HeatTransfer heatTransfer_condenser(redeclare
          model HeatTransfer =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              constantAlphaA=1000)) "Heat transfer model for condenser"
        annotation (Placement(transformation(extent={{40,46},{20,54}})));
      Components.HeatTransfers.HeatTransfer heatTransfer_evaporator(redeclare
          model HeatTransfer =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              constantAlphaA=1000)) "Heat transfer model for evaporator"
        annotation (Placement(transformation(extent={{40,-54},{20,-46}})));

      //
      // Definition of boundaries
      //
      TIL.VLEFluidComponents.Boundaries.Boundary boundaryCondenser(
        boundaryType="m_flow",
        pFixed=10000,
        use_massFlowRateInput=true,
        streamVariablesInputType="h",
        hFixed=2.5e6)
        "VLE boundary for condenser"
        annotation (Placement(transformation(extent={{-4,10},{4,-10}},
            rotation=270,origin={0,70})));
      TIL.VLEFluidComponents.Boundaries.Boundary boundaryEvaporator(
        boundaryType="m_flow",
        pFixed(displayUnit="kPa") = 3000,
        use_massFlowRateInput=true,
        streamVariablesInputType="T",
        TFixed=333.15)
        "VLE boundary for evaporator"
        annotation (Placement(transformation(extent={{-4,10},{4,-10}},
            rotation=90,origin={0,-70})));

      TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_condenser(
        Q_flowFixed=-2200,
        boundaryType="T",
        TFixed=308.15)
        "Heat boundary for condenser"
        annotation (Placement(transformation(extent={{-4,-6},{4,6}},
            rotation=0,origin={50,50})));
      TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_evaporator(
        Q_flowFixed=-2200,
        boundaryType="T",
        TFixed=288.15)
        "Heat boundary for evaporator"
        annotation (Placement(transformation(extent={{-4,-6},{4,6}},
            rotation=0,origin={50,-50})));

      Modelica.Blocks.Sources.Sine condenser_input(
        amplitude=-0.0005,
        offset=0,
        freqHz=1/1000)
         "Input for condenser"
        annotation (Placement(transformation(extent={{-40,70},{-20,90}})));
      Modelica.Blocks.Sources.Sine evaporator_input(
        amplitude=-0.001,
        offset=0.001,
        freqHz=1/1000)
        "Input for evaporator"
        annotation (Placement(transformation(extent={{-40,-70},{-20,-90}})));

    equation
      //
      // Connections
      //
      connect(condenser_input.y, boundaryCondenser.m_flow_in)
        annotation (Line(points={{-19,80},{-2,80},{-2,74}}, color={0,0,127}));
      connect(boundaryCondenser.port, condenser.vlePortVapour[1]) annotation (Line(
          points={{0,70},{0,59}},
          color={153,204,0},
          thickness=0.5));
      connect(condenser.vlePortLiquid[1], vLEValve_ConstantFillingLevel.vlePortB)
        annotation (Line(
          points={{0,41},{0,10}},
          color={153,204,0},
          thickness=0.5));
      connect(vLEValve_ConstantFillingLevel.vlePortA, evaporator.vlePortLiquid[1])
        annotation (Line(
          points={{0,-10},{0,-41}},
          color={153,204,0},
          thickness=0.5));
      connect(evaporator.vlePortVapour[1], boundaryEvaporator.port) annotation (Line(
          points={{0,-59},{0,-70}},
          color={153,204,0},
          thickness=0.5));
      connect(boundaryEvaporator.m_flow_in, evaporator_input.y)
        annotation (Line(points={{2,-74},{2,-80},{-19,-80}}, color={0,0,127}));
      connect(condenser.heatPort, heatTransfer_condenser.heatPortB[1]) annotation (
          Line(
          points={{6,50},{20,50}},
          color={204,0,0},
          thickness=0.5));
      connect(heatTransfer_condenser.heatPortA[1], heatBoundary_condenser.heatPort)
        annotation (Line(
          points={{40,50},{50,50}},
          color={204,0,0},
          thickness=0.5));
      connect(evaporator.heatPort, heatTransfer_evaporator.heatPortB[1]) annotation (
         Line(
          points={{6,-50},{20,-50}},
          color={204,0,0},
          thickness=0.5));
      connect(heatTransfer_evaporator.heatPortA[1], heatBoundary_evaporator.heatPort)
        annotation (Line(
          points={{40,-50},{50,-50}},
          color={204,0,0},
          thickness=0.5));

      //
      // Annotations
      //
      annotation (experiment(StopTime=1500));
    end Test_VLEValve_ConstantFillingLevel;
  end Tester;
end Tester;

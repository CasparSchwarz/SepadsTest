within TransHeat.WillBeRemoved.C_old.Cells.Tester;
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
        TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare model HeatTransferModel_WE =
        TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased (
          crossSectionalArea=Modelica.Constants.pi/4*(0.012^2 - 0.01^2)))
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

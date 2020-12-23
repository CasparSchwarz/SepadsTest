within TransHeat.WillBeRemoved.C_old.Cells.Tester;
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

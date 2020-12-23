within TransHeat.WillBeRemoved.C_old.SplitterJunctions.Tester;
model Test_VLESplitterJunction
  "Model to test splitter and junction model for VLE fluids"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  VLESplitterJunction vLESplitterJunction_AB(
    n=5)
    "Splitter and junction model for flow direction A->B"
    annotation (Placement(transformation(extent={{6,40},{-6,60}})));
  VLESplitterJunction vLESplitterJunction_BA(
    n=5)
    "Splitter and junction mode for flow direction B->A"
    annotation (Placement(transformation(extent={{-6,-20},{6,-40}})));

  //
  // Definition of boundaries
  //
protected
  Boundaries.VLEBoundary vLeBoundary_AB_A(
    p=1e5)
    "Boundar A for flow direction A->B"
    annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
  Boundaries.VLEBoundary vLeBoundary_AB_B[5](each boundaryType=Internals.Types.Boundary.MassFlow,
      each m_flow=0.001) "Boundar B for flow direction A->B"
    annotation (Placement(transformation(extent={{50,40},{30,60}})));
  Boundaries.VLEBoundary vLeBoundary_BA_B(
    p=1e5)
    "Boundar B for flow direction B->A"
    annotation (Placement(transformation(extent={{30,-40},{50,-20}})));
  Boundaries.VLEBoundary vLeBoundary_BA_A[5](
    each boundaryType=Internals.Types.Boundary.MassFlow,
    each m_flow=-0.001,
    h={100e3,200e3,300e3,400e3,500e3}) "Boundar A for flow direction B->A"
    annotation (Placement(transformation(extent={{-50,-40},{-30,-20}})));

equation
  //
  // Connections
  //
  connect(vLeBoundary_AB_A.port, vLESplitterJunction_AB.vLeFluidPortA)
    annotation (Line(
      points={{-40,50},{-6,50}},
      color={153,204,0},
      thickness=0.5));
  connect(vLESplitterJunction_AB.vLeFluidPortB, vLeBoundary_AB_B.port)
    annotation (Line(
      points={{6,50},{40,50}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeBoundary_BA_B.port, vLESplitterJunction_BA.vLeFluidPortA)
    annotation (Line(
      points={{40,-30},{6,-30}},
      color={153,204,0},
      thickness=0.5));
  connect(vLESplitterJunction_BA.vLeFluidPortB, vLeBoundary_BA_A.port)
    annotation (Line(
      points={{-6,-30},{-40,-30}},
      color={153,204,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_VLESplitterJunction;

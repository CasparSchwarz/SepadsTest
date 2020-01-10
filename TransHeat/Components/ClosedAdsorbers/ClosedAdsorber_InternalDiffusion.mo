within TransHeat.Components.ClosedAdsorbers;
model ClosedAdsorber_InternalDiffusion
  "Closed adsorber with internal diffusion resistances"
  extends BaseClasses.partialAdsorber;

  //
  // Definition of parameters
  //
  parameter Boolean calculate_FluidProperties = false
    "= true, if fluid properties at port A and B are needed"
    annotation(Dialog(tab="General", group="Mass Transfer"));
  parameter Boolean calculate_EquilibriumProperties_intern = false
    "= true, if equilibrium properties at port B are calculated internally"
    annotation(Dialog(tab="General",group="Mass Transfer"));

  //
  // Definition of models
  //
  replaceable model WorkingPair_diffusion =
    Media.WorkingPair.SingleComponent.H2O_AQSOAZ02_Goldsworthy
    constrainedby Media.WorkingPair.BaseClasses.partialWorkingPair
    "Working pair model for diffusion"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  replaceable model MassTransfer =
    MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

  MassTransfers.MassTransferDiffusion_Closable[nCells_sorbent]
    massTransferDiffusion_A(
      final T_equ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair = WorkingPair_diffusion,
      each final vleType=vleType,
      each final m_flowInitial=m_flowInitial,
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      redeclare each final model MassTransfer = MassTransfer,
      each final calculate_EquilibriumProperties_intern=
        calculate_EquilibriumProperties_intern)
    "Mass transfer due to diffusion at port A"
    annotation (Placement(transformation(extent={{20,20},{-20,-20}},
      rotation=90,origin={0,42})));
  MassTransfers.MassTransferDiffusion_Closable[nCells_sorbent]
    massTransferDiffusion_B(
      final T_equ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair = WorkingPair_diffusion,
      each final vleType=vleType,
      each final m_flowInitial=m_flowInitial,
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      redeclare each final model MassTransfer = MassTransfer,
      each final calculate_EquilibriumProperties_intern=
        calculate_EquilibriumProperties_intern)
    "Mass transfer due to diffusion at port B"
    annotation (Placement(transformation(extent={{-20,20},{20,-20}},
      rotation=90,origin={0,-42})));

  //
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput activateMassTransfer_A
    "Input defining state of mass transfer at port A"
    annotation (Placement(transformation(extent={{-110,70},{-90,90}})));
  Modelica.Blocks.Interfaces.RealInput activateMassTransfer_B
    "Input defining state of mass transfer at port B"
    annotation (Placement(transformation(extent={{-110,-70},{-90,-90}})));

equation
  //
  // Connections
  //
  connect(workingPairCell.heatPortA, heatPort)
    annotation (Line(points={{-12,0},{-100,0}},color={204,0,0},thickness=0.5));
  connect(vLeSplitterJunction_A.vLeFluidPortB, massTransferDiffusion_A.vlePortA)
    annotation (Line(points={{0,70},{0,62}},color={153,204,0},thickness=0.5));
  connect(massTransferDiffusion_A.vlePortB, workingPairCell.vlePortA)
    annotation (Line(points={{0,22},{0,14}},color={153,204,0},thickness=0.5));
  connect(workingPairCell.vlePortB, massTransferDiffusion_B.vlePortB)
    annotation (Line(points={{0,-10},{0,-22}},color={153,204,0},thickness=0.5));
  connect(massTransferDiffusion_B.vlePortA, vLeSplitterJunction_B.vLeFluidPortB)
    annotation (Line(points={{0,-62},{0,-70}},color={153,204,0},thickness=0.5));

  for i in 1:nCells_sorbent loop
    connect(activateMassTransfer_B, massTransferDiffusion_B[i].open)
      annotation (Line(points={{-100,-80},{-40,-80},{-40,-42},{-20,-42}},
      color={0,0,127}));
    connect(activateMassTransfer_A, massTransferDiffusion_A[i].open)
      annotation (Line(points={{-100,80},{-40,80},{-40,42},{-20,42}},
      color={0,0,127}));
  end for;

end ClosedAdsorber_InternalDiffusion;

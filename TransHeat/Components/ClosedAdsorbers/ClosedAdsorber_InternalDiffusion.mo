within TransHeat.Components.ClosedAdsorbers;
model ClosedAdsorber_InternalDiffusion
  "Closed adsorber with internal diffusion resistances"
  extends BaseClasses.partialAdsorber_SingleComponent;

  //
  // Definition of parameters
  //
  parameter Boolean is_activelyCloseable = true
    "= true, if valve is actively closeable; otherwise, valve cannot be closed"
    annotation(Dialog(tab="General",group="Mass Transfer"));

  parameter Boolean is_flapValve = false
    "= true, if valve is flap valve; otherwise, valve is no flap valve"
    annotation(Dialog(tab="General",group="Mass Transfer"));
  parameter Boolean is_flowAB_portA = false
    "= true, if flow direction is A->B; otherwise, flow direction is B->A"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve));
  parameter Boolean is_flowAB_portB= true
    "= true, if flow direction is A->B; otherwise, flow direction is B->A"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve));

  parameter Boolean is_pressureFlapValve = true
    "= true, if flap valve depends on pressure difference;
    otherwise, flap valve depends on temperature diference"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve));
  parameter Boolean is_temperature_AB_portA = false
    "= true, if temperature at port A must be greater than at port B for mass
    flow rate; otherwise, vice versa"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve and not is_pressureFlapValve));
  parameter Boolean is_temperature_AB_portB = false
    "= true, if temperature at port A must be greater than at port B for mass
    flow rate; otherwise, vice versa"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve and not is_pressureFlapValve));
  parameter Boolean calc_temperaturesInternally = true
    "= true, if instreaming temperatures at ports are calculated internally"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve and not is_pressureFlapValve));

  parameter Boolean calculate_FluidProperties = false
    "= true, if fluid properties at port A and B are needed"
    annotation(Dialog(tab="General", group="Mass Transfer"));
  parameter Boolean calculate_equilibriumPropertiesInternally = false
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

  replaceable model MassTransfer_portA =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_portA =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_portA =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_portA =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_portA =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_portB =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_portB =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_portB =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_portB =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_portB =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

  MassTransfers.MassTransferDiffusion[nCells_sorbent]
    massTransferDiffusion_A(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_pressureFlapValve=is_pressureFlapValve,
      each final calc_temperaturesInternally=calc_temperaturesInternally,
      final T_B_input = workingPairCell.T,
      final T_Bequ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair = WorkingPair_diffusion,
      each final vleType=vleType,
      each final m_flowInitial=m_flowInitial,
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      each final calculate_equilibriumPropertiesInternally=
        calculate_equilibriumPropertiesInternally,
    each final is_flowAB=is_flowAB_portA,
    each final is_temperature_AB=is_temperature_AB_portA,
    redeclare each final model MassTransfer_dx = MassTransfer_portA)
    "Mass transfer due to diffusion at port A"
    annotation (Placement(transformation(extent={{20,20},{-20,-20}},
      rotation=90,origin={0,42})));

  MassTransfers.MassTransferDiffusion[nCells_sorbent]
    massTransferDiffusion_B(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_pressureFlapValve=is_pressureFlapValve,
      each final calc_temperaturesInternally=calc_temperaturesInternally,
      final T_B_input = workingPairCell.T,
      final T_Bequ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair = WorkingPair_diffusion,
      each final vleType=vleType,
      each final m_flowInitial=m_flowInitial,
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      each final calculate_equilibriumPropertiesInternally=
        calculate_equilibriumPropertiesInternally,
    each final is_flowAB=is_flowAB_portB,
    each final is_temperature_AB=is_temperature_AB_portB,
    redeclare each final model MassTransfer_dx = MassTransfer_portB)
    "Mass transfer due to diffusion at port B"
    annotation (Placement(transformation(extent={{-20,20},{20,-20}},
      rotation=90,origin={0,-42})));

  //
  // Definition of connectors
  //
  Modelica.Blocks.Interfaces.RealInput activateMassTransfer_A if
    is_activelyCloseable "Input defining state of mass transfer at port A"
    annotation (Placement(transformation(extent={{-110,70},{-90,90}})));
  Modelica.Blocks.Interfaces.RealInput activateMassTransfer_B if
    is_activelyCloseable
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

  if is_activelyCloseable then
    for i in 1:nCells_sorbent loop
      connect(activateMassTransfer_B, massTransferDiffusion_B[i].open_input)
        annotation (Line(points={{-100,-80},{-40,-80},{-40,-42},{-20,-42}},
        color={0,0,127}));
      connect(activateMassTransfer_A, massTransferDiffusion_A[i].open_input)
        annotation (Line(points={{-100,80},{-40,80},{-40,42},{-20,42}},
        color={0,0,127}));
    end for;
  end if;

end ClosedAdsorber_InternalDiffusion;

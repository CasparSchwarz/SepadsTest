within TransHeat.WillBeRemoved.C_old.ClosedAdsorbers;
model ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition
  extends BaseClasses.partialAdsorber_MultiComponent;

  //
  // Definition of parameters
  //
  parameter Boolean is_activelyCloseable = false
    "= true, if valve is actively closeable; otherwise, valve cannot be closed"
    annotation(Dialog(tab="General",group="Mass Transfer"));

  parameter Boolean is_flapValve = true
    "= true, if valve is flap valve; otherwise, valve is no flap valve"
    annotation(Dialog(tab="General",group="Mass Transfer"));
  parameter Boolean is_individualFlapValve = false
    "= true, if valve is flap valve for each component individually. Still, total
    pressure difference determines status of opening!"
    annotation(Dialog(tab="General",group="Mass Transfer",
               enable = is_flapValve));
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
  replaceable model WorkingPair_diffusion_comp1 =
    WillBeRemoved.Media_RS.H2O_Silicagel123_Henninger constrainedby
    WillBeRemoved.Media_RS.partialWorkingPair
    "Working pair model for diffusion of component 1"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  replaceable model WorkingPair_diffusion_comp2 =
    WillBeRemoved.Media_RS.EtOH_Silicagel_LambertEtAl constrainedby
    WillBeRemoved.Media_RS.partialWorkingPair
    "Working pair model for diffusion of component 2"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  replaceable model MassTransfer_comp1_portA =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 1 at port A"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_comp1_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp1_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_comp2_portA =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 2 at port A"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_comp2_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp2_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portA =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

  replaceable model MassTransfer_comp1_portB =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 1 at port B"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_comp1_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp1_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_comp2_portB =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 2 at port B"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_comp2_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp2_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portB =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

  MassTransfers.MassTransferDiffusion_BinaryAdsorption_Superposition[nCells_sorbent]
    massTransferDiffusion_A(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_individualFlapValve=is_individualFlapValve,
      each final is_pressureFlapValve=is_pressureFlapValve,
      each final calc_temperaturesInternally=calc_temperaturesInternally,
      final T_B_input = workingPairCell.T,
      final T_Bequ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair_comp1 =
        WorkingPair_diffusion_comp1,
      redeclare each final model WorkingPair_comp2 =
        WorkingPair_diffusion_comp2,
      each final vleType1=vleType1,
      each final vleType2=vleType2,
      each final m_flowInitial=fill(m_flowInitial, no_components),
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      each final calculate_equilibriumPropertiesInternally=
        calculate_equilibriumPropertiesInternally,
    each final is_flowAB=is_flowAB_portA,
    each final is_temperature_AB=is_temperature_AB_portA,
    redeclare each final model MassTransfer_comp1_dx = MassTransfer_comp1_portA,
    redeclare each final model MassTransfer_comp2_dx = MassTransfer_comp2_portA)
    "Mass transfer due to diffusion at port A"
    annotation (Placement(transformation(extent={{10,10},{-10,-10}},
      rotation=90,origin={0,38})));

  MassTransfers.MassTransferDiffusion_BinaryAdsorption_Superposition[nCells_sorbent]
    massTransferDiffusion_B(
      each final is_activelyCloseable=is_activelyCloseable,
      each final is_flapValve=is_flapValve,
      each final is_individualFlapValve=is_individualFlapValve,
      each final is_pressureFlapValve=is_pressureFlapValve,
      each final calc_temperaturesInternally=calc_temperaturesInternally,
      final T_B_input = workingPairCell.T,
      final T_Bequ=workingPairCell.T,
      final x_Bequ=workingPairCell.x,
      redeclare each final model WorkingPair_comp1 =
        WorkingPair_diffusion_comp1,
      redeclare each final model WorkingPair_comp2 =
        WorkingPair_diffusion_comp2,
      each final vleType1=vleType1,
      each final vleType2=vleType2,
      each final m_flowInitial=fill(m_flowInitial, no_components),
      each final pInitial=pInitial,
      each final calculate_FluidProperties=calculate_FluidProperties,
      each final calculate_equilibriumPropertiesInternally=
        calculate_equilibriumPropertiesInternally,
    each final is_flowAB=is_flowAB_portB,
    each final is_temperature_AB=is_temperature_AB_portB,
    redeclare each final model MassTransfer_comp1_dx = MassTransfer_comp1_portB,
    redeclare each final model MassTransfer_comp2_dx = MassTransfer_comp2_portB)
    "Mass transfer due to diffusion at port B"
    annotation (Placement(transformation(extent={{-10,10},{10,-10}},
      rotation=90,origin={0,-38})));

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
  connect(workingPairCell.heatPortA, heatPort) annotation (Line(
      points={{-12,0},{-100,0}},
      color={204,0,0},
      thickness=0.5));

  connect(workingPairCell.vlePortB, massTransferDiffusion_B.vlePortB)
    annotation (Line(
      points={{0,-10},{0,-28}},
      color={153,204,0},
      thickness=0.5));
  connect(workingPairCell.vlePortA, massTransferDiffusion_A.vlePortB)
    annotation (Line(
      points={{0,14},{0,28}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp1_B.vLeFluidPortB, massTransferDiffusion_B.vlePortA[
    1]) annotation (Line(
      points={{-16,-54},{-16,-52},{-0.5,-52},{-0.5,-48}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp2_B.vLeFluidPortB, massTransferDiffusion_B.vlePortA[
    2]) annotation (Line(
      points={{16,-54},{16,-52},{0.5,-52},{0.5,-48}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp1_A.vLeFluidPortB, massTransferDiffusion_A.vlePortA[
    1]) annotation (Line(
      points={{-16,54},{-16,52},{-0.5,52},{-0.5,48}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_comp2_A.vLeFluidPortB, massTransferDiffusion_A.vlePortA[
    2]) annotation (Line(
      points={{16,54},{16,52},{0.5,52},{0.5,48}},
      color={153,204,0},
      thickness=0.5));

  if is_activelyCloseable then
    for i in 1:nCells_sorbent loop
      connect(activateMassTransfer_B, massTransferDiffusion_B[i].open_input)
        annotation (Line(points={{-100,-80},{-40,-80},{-40,-38},{-10,-38}},
        color={0,0,127}));
      connect(activateMassTransfer_A, massTransferDiffusion_A[i].open_input)
        annotation (Line(points={{-100,80},{-40,80},{-40,38},{-10,38}},
        color={0,0,127}));
    end for;
  end if;

end ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition;

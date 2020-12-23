within TransHeat.WillBeRemoved.A_old.AdsorptionHeatTransformer;
model TwoBedAdsorptionHeatTransformer_MR
  "Model of a two-bed adsorption heat transformer"
  extends TwoBedAdsorptionHeatTransformer(
    adsorberBed1(allow_MassRecovery=true, redeclare final model
        MassTransfer_portMR = MassTransfer_portMR_adsorber),
    adsorberBed2(allow_MassRecovery=true, redeclare final model
        MassTransfer_portMR = MassTransfer_portMR_adsorber));

  //
  // Definition of parameters describing the adsorbers
  //
  replaceable model MassTransfer_portMR_adsorber =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
               choices(choice(redeclare model MassTransfer_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

  //
  // Definition of models
  //
protected
  Components.Cells.VLE.VLECell volBreakAlgLoops(
    final m_flow_hydraulic_position="Center",
    final vleType=vleType,
    cellGeometry(volume(displayUnit="l") = 0.0001),
    redeclare final model HeatTransferModel =
        Components.Cells.TransportPhenomena.HeatTransfer.VLE.ConstantAlphaA,
    redeclare final model PressureDropModel =
        Components.Cells.TransportPhenomena.PressureDrop.VLE.ZeroPressureDrop)
    "Small pseudo volume to break algebraic loops when connecting two pressure boundaries"
    annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

  //
  // Definition of connectors
  //
public
  Modelica.Blocks.Interfaces.RealInput adsorbers_MR
    "Input defining status of valves for mass recovery" annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={0,-100}),  iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-110})));

equation
  //
  // Connections of peripherial components
  //
  connect(adsorberBed1.activateMassTransfer_MR, adsorbers_MR);
  connect(adsorberBed2.activateMassTransfer_MR, adsorbers_MR);

  //
  // Definition of main components
  //
  connect(adsorberBed1.vlePortB_MR, volBreakAlgLoops.portA) annotation (Line(
      points={{-30,-20},{-30,-40},{-7,-40}},
      color={153,204,0},
      thickness=0.5));
  connect(volBreakAlgLoops.portB, adsorberBed2.vlePortB_MR) annotation (Line(
      points={{5,-40},{30,-40},{30,-20}},
      color={153,204,0},
      thickness=0.5));

end TwoBedAdsorptionHeatTransformer_MR;

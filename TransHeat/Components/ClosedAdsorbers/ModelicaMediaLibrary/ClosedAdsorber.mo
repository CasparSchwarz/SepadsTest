within TransHeat.Components.ClosedAdsorbers.ModelicaMediaLibrary;
model ClosedAdsorber
  "Closed adsorber model based on the Modelica.Media library"
  extends BaseClasses.partialAdsorber_N1(
    redeclare replaceable model WorkingPair =
      Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy (
        type_isotherm=Internals.Types.Isotherm.Inverse),
    redeclare Connectors.ModelicaMediaLibrary.LiquidPort_a liquid_a(
      redeclare final package Medium = Medium_Liquid),
    redeclare Connectors.ModelicaMediaLibrary.LiquidPort_b liquid_b(
      redeclare final package Medium = Medium_Liquid),
    redeclare Connectors.ModelicaMediaLibrary.VLEPort_a VLE_evaporator(
        redeclare final package Medium = Medium_VLE),
    redeclare Connectors.ModelicaMediaLibrary.VLEPort_a VLE_condenser(
        redeclare final package Medium = Medium_VLE),
    redeclare HeatExchangers.Liquid.ModelicaMediaLibrary.LiquidHeatExchanger
      liquidHeatExchanger(
        redeclare final package Medium = Medium_Liquid,
        redeclare final model Solid = Solid),
    redeclare Cells.ModelicaMediaLibrary.SingleVLEWPairCell WPairCell(
        redeclare each final model SingleWPair = WorkingPair,
        each final xInitial=xInitial_Wpair,
        each final m_flowInitial=m_flowInitial_VLE,
        each final pStart=pStart_WPair,
        redeclare each final package Medium = Medium_VLE,
        each final nPorts_B= if allow_massRecovery then 2 else 1),
    redeclare
      Fittings.SplitterJunctions.ModelicaMediaLibrary.VLESplitterJunction
      splitterJunction_evaporator(
        redeclare each final package Medium = Medium_VLE),
    redeclare
      Fittings.SplitterJunctions.ModelicaMediaLibrary.VLESplitterJunction
      splitterJunction_condenser(
        redeclare each final package Medium = Medium_VLE),
    redeclare MassTransfers.ModelicaMediaLibrary.VLEMassTransferDiffusion
      massTransfer_evap_to_WPair(
        each propertiesPosition=TransHeat.Internals.Types.PositionProperties.PortB,
        redeclare each model MassTransfer_dx = MassTransfer_evaporator,
        redeclare each final model WorkingPair = WorkingPair,
        redeclare each final package Medium = Medium_VLE,
        final T_B_theoEqu=WPairCell.T,
        final x_B_act=WPairCell.x),
    redeclare MassTransfers.ModelicaMediaLibrary.VLEMassTransferDiffusion
      massTransfer_massRecovery(
      each propertiesPosition=TransHeat.Internals.Types.PositionProperties.ActualInlet,
        redeclare each final model MassTransfer_dx = MassTransfer_massRecovery,

      redeclare each final model WorkingPair = WorkingPair,
        redeclare each final package Medium = Medium_VLE,
        final T_B_theoEqu=WPairCell.T,
        final x_B_act=WPairCell.x),
    redeclare MassTransfers.ModelicaMediaLibrary.VLEMassTransferDiffusion
      massTransfer_cond_to_WPair(
        each propertiesPosition=TransHeat.Internals.Types.PositionProperties.PortA,
        redeclare each final model MassTransfer_dx = MassTransfer_condenser,
      redeclare each final model WorkingPair = WorkingPair,
        redeclare each final package Medium = Medium_VLE,
        final T_B_theoEqu=WPairCell.T,
        final x_B_act=WPairCell.x),
    redeclare
      Fittings.SplitterJunctions.ModelicaMediaLibrary.VLESplitterJunction
      splitterJunction_massRecovery(
        redeclare each final package Medium = Medium_VLE),
    redeclare Connectors.ModelicaMediaLibrary.VLEPort_a VLE_massRecovery(
        redeclare final package Medium = Medium_VLE));

  //
  // Definition of parameters describing the medium
  //
  replaceable package Medium_VLE = Modelica.Media.Water.WaterIF97_ph
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable package Medium_Liquid =
      Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid =
    Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Aluminium
    constrainedby Media.SolidMediaDefinition.BaseClasses.partialSolidMedia
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

equation
  //
  // Connection of fluid ports
  //
  connect(massTransfer_evap_to_WPair.port_b, WPairCell.port_b[1])
    annotation (Line(points={{0,-40},{0,-10.4}}, color={0,140,72},
      thickness=1));
  connect(massTransfer_cond_to_WPair.port_b, WPairCell.port_a)
    annotation (Line(points={{0,40},{0,14}}, color={0,140,72},
      thickness=1));
  connect(massTransfer_massRecovery.port_b,  WPairCell.port_b[2])
    annotation (Line(points={{-50,-40},{-50,-26},{0,-26},{0,-10.4}},color={0,140,72},
      thickness=1));

end ClosedAdsorber;

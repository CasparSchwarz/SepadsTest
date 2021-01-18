within TransHeat.WillBeRemoved.C_old.MassTransfers;
model MassTransferFlow_Gas "Pressure driven mass transfer"
  extends BaseClasses.partialSingleMassTransferGas(
    redeclare final model MassTransfer = MassTransfer_dp,
    final calc_temperaturesInternally_B = false);

  //
  // Definition of models
  //
public
  replaceable model MassTransfer_dp =
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dp_ConstantCoefficient
    constrainedby
    TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer_dp
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
               choices(choice(redeclare model MassTransfer_dp =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dp_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for pressure-driven mass transfer"),
                       choice(redeclare model MassTransfer_dp =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dp_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for pressure-driven mass transfer"),
                       choice(redeclare model MassTransfer_dp =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dp_LaminarFlow
                         "Mass Transfer | Mass transfer coefficient of laminar flows for pressure-driven mass transfer"),
                       choice(redeclare model MassTransfer_dp =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dp_DarcyPorousMedia
                         "Mass Transfer | Mass transfer in porous media following Darcy's law for pressure-driven mass transfer"),
                       choice(redeclare model MassTransfer_dp =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dp_DarcyPackedBedSphere
                         "Mass Transfer | Mass transfer in packed beds with spheres following Darcy's law for pressure-driven mass transfer")));

equation
  //
  // Set driving potential
  //
  drivingForce_internal = dp
    "Pressure driven mass flow rate: Pressure difference is p_A - p_B";

  //
  // Annotations
  //
  annotation (                              Diagram(graphics={Line(
          points={{-80,-40},{80,-40}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.None,Arrow.Filled}), Text(
          extent={{-80,-20},{80,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid,
          textString="Design flow direction")}), Icon(graphics={
        Polygon(
          points={{-80,80},{-80,-80},{80,80},{80,-80},{-80,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Line(
          points={{0,0},{0,60}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{20,60},{-20,60}},
          color={0,0,0},
          thickness=0.5)}));
end MassTransferFlow_Gas;

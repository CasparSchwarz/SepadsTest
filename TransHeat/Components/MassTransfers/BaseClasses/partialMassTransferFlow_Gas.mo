within TransHeat.Components.MassTransfers.BaseClasses;
partial model partialMassTransferFlow_Gas
  "Base model for flow mass transfer models using gas media models"
  extends partialMassTransfer_Gas(
    redeclare final model MassTransfer = MassTransfer_dp);

  //
  // Definition of models
  //
public
  replaceable model MassTransfer_dp =
    MassTransferPhenomena.dp_ConstantCoefficient
    constrainedby MassTransferPhenomena.BaseClasses.partialMassTransfer_dp
    "Mass transfer model"
    annotation(Dialog(tab="General",group="Mass Transfer"),
      choicesAllMatching = true);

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
end partialMassTransferFlow_Gas;

within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses;
partial model partialMassTransfer_dx
  "Base model for all loading-driven mass transfer models"
  extends partialMassTransfer(
    beta(final unit="kg/s"));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid,
          textString="dx")}),                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer_dx;

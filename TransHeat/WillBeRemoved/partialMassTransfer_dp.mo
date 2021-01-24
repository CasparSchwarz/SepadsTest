within TransHeat.WillBeRemoved;
partial model partialMassTransfer_dp
  "Base model for all pressure-driven mass transfer models"
  extends
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer(
      beta(final unit="m.s"));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid,
          textString="dp")}),                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer_dp;

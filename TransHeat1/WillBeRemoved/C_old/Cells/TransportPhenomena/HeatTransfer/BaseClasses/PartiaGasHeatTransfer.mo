within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses;
partial model PartiaGasHeatTransfer
  "Base class for heat transfer calculation in gas cells"
  extends HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer;

  //
  // Definition of parameters
  //
protected
  outer parameter Geometry.GasCellGeometry cellGeometry
    "Cell geometry record";

  annotation (Icon(graphics={Ellipse(
          extent={{100,100},{-100,-100}},
          lineColor={0,0,0},
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid), Text(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid,
          textString="kA")}));
end PartiaGasHeatTransfer;

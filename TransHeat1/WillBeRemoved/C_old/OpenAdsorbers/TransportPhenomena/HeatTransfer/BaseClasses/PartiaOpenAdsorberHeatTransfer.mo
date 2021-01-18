within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer.BaseClasses;
partial model PartiaOpenAdsorberHeatTransfer
  "Base class for heat transfer calculation in gas cells"
  extends
    Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer;

  //
  // Definition of parameters
  //
protected
  outer parameter Geometry.GenericOpenAdsorber adsorberGeometry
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
end PartiaOpenAdsorberHeatTransfer;

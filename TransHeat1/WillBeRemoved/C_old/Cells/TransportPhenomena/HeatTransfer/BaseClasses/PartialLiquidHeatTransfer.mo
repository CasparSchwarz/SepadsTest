within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses;
partial model PartialLiquidHeatTransfer
  "Base class for heat transfer calculation in liquid cells"
  extends HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer;

  //
  // Definition of parameters
  //
protected
  outer parameter Geometry.LiquidCellGeometry cellGeometry
    "Cell geometry record";

  //
  // Definition of variables
  //
protected
  outer TILMedia.Internals.PropertyRecord properties
    "Property record";
  outer Modelica.SIunits.Temperature wallTemperature
    "Wall temperature";

  outer Modelica.SIunits.MassFlowRate mdotHydraulic
    "Hydraulic mass flow rate";
  outer Modelica.SIunits.HeatFlowRate QdotHydraulic
    "Hydraulic heat flow rate";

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
end PartialLiquidHeatTransfer;

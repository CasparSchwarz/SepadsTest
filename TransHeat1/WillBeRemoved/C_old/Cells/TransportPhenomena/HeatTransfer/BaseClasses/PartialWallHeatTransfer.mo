within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses;
partial model PartialWallHeatTransfer
  "Base class for heat transfer calculation in wall cells"

  //
  // Definition of parameters
  //
  parameter Boolean usekState = false
    "=true, if k is a differential state"
    annotation (Dialog(tab="General",group="Numerics"));

protected
  outer parameter Geometry.WallCellGeometry cellGeometry
    "Cell geometry record";

  //
  // Definition of variables
  //
public
  Modelica.SIunits.ThermalConductance k_PortCenter
    "Value for k for one cell: From heat port to cell center";
  Modelica.SIunits.ThermalConductance k_CenterPort
    "Value for k for one cell: From cell center to heat port";

protected
  outer TILMedia.Internals.SolidPropertyRecord properties
    "Property record";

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
end PartialWallHeatTransfer;

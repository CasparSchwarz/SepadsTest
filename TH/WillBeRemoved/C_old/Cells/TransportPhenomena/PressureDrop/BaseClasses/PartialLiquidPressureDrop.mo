within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.BaseClasses;
partial model PartialLiquidPressureDrop
  "Base model for pressure drop in liquid cells"

  //
  // Definition of parameters
  //
  parameter Boolean computeTransportProperties = false
    "= true, if transport properties are required and must be calculated"
    annotation (Dialog(tab="General",group="Fluid properties"));

protected
  outer parameter Geometry.LiquidCellGeometry cellGeometry
    "Cell geometry record";

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure pressureDrop
    "Pressure drop for cell";

protected
  outer TILMedia.Internals.PropertyRecord properties
    "Property record";

  outer Modelica.SIunits.MassFlowRate mdotHydraulic
    "Hydraulic mass flow rate";

  annotation (Icon(graphics={Ellipse(
          extent={{100,100},{-100,-100}},
          lineColor={0,0,0},
          fillColor={150,225,102},
          fillPattern=FillPattern.Solid), Text(
          extent={{-80,60},{80,-60}},
          lineColor={0,0,0},
          fillColor={150,225,102},
          fillPattern=FillPattern.Solid,
          textString="p")}));
end PartialLiquidPressureDrop;

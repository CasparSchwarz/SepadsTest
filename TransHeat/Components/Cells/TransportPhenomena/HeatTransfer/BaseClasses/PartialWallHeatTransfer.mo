within TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses;
partial model partialWallHeatTransfer
  "Base class for heat transfer calculation in wall cells"

  //
  // Definition of parameters
  //
  replaceable parameter Cells.Geometry.WallCell
    cellGeometry constrainedby Cells.Geometry.WallCell
    "Cell geometry"
    annotation (Dialog(tab="General", group="Geometry"),
                choicesAllMatching = true);

  //
  // Definition of inputs
  //
  input TransportPhenomena.PropertyRecord.WallCellProperties cellProperties
    "Cell properties"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.ThermalConductance k_PortCenter
    "Value for k for one cell: From heat port to cell center"
    annotation (Dialog(tab="General", group="Outputs", enable=false));
  output Modelica.SIunits.ThermalConductance k_CenterPort
    "Value for k for one cell: From cell center to heat port"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Annotations
  //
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
end partialWallHeatTransfer;

within TransHeat.Components.HeatExchangers.TransportPhenomena.BaseClasses;
partial model PartialPressureDrop
  "Base model for pressure drops"

  //
  // Definition of general parameters
  //
  parameter Integer no_cells_liquid(min=2)=2
    "Discretization number of liquid cells"
    annotation (Dialog(tab="General", group="Heat Transfer Correlation"),
                Evaluate=true,
                HideResult=true);
  parameter Boolean calc_propertyRecord = false
    "= true, if property record is required"
    annotation (Dialog(tab="General", group="Pressure Drop Correlation"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of inputs
  //
  input PropertyRecord.geometricProperties cellGeometry
    "Record containing geometric data of liquid heat exchanger"
    annotation (Dialog(tab="General", group="Inputs"));
  input Components.Cells.TransportPhenomena.PropertyRecord.FluidCellProperties
    fluidProperties
    "Record containing fluid properties"
    annotation (Dialog(tab = "General", group = "Inputs"));
  input Modelica.SIunits.MassFlowRate m_flow
    "Mass flow of fluid"
    annotation (Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of connectors
  //
  output Modelica.SIunits.PressureDifference pressureDrop
    "Calculated pressure drop";

  //
  // Annotations
  //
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
end PartialPressureDrop;

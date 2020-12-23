within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop.BaseClasses;
partial model PartialOpenAdsorberPressureDrop
  "Base model for pressure drop in open adsorbers"
  extends
    Cells.TransportPhenomena.PressureDrop.BaseClasses.PartialGasPressureDrop;

  //
  // Definition of parameters
  //
protected
  outer parameter Geometry.GenericOpenAdsorber adsorberGeometry
    "Cell geometry record";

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
end PartialOpenAdsorberPressureDrop;

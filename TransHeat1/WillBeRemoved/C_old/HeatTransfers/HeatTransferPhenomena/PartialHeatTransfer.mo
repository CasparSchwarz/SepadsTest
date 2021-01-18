within TransHeat.WillBeRemoved.C_old.HeatTransfers.HeatTransferPhenomena;
partial model PartialHeatTransfer
  "Base class for heat transfer models"

  //
  // Definition of parameters
  //
  parameter Boolean computeTransportProperties = false
    "= true, if transport properties are required and must be calculated"
    annotation (Dialog(tab="General",group="Fluid properties"));
  parameter Boolean useAlphaAState = false
    "=true, if alphaA is a differential state"
    annotation (Dialog(tab="General",group="Numerics"));

  //
  // Definition of variables
  //
  Modelica.SIunits.ThermalConductance alphaA
    "Value for alphaA for entire heat transfer resistance";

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
end PartialHeatTransfer;

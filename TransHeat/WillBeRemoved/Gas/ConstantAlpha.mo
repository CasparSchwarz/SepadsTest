within TransHeat.WillBeRemoved.Gas;
model ConstantAlpha
  "Gas cell | Constant alpha for one gas cell"
  extends
    Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer(
      final computeTransportProperties=false, final useAlphaAState=false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
    "Constant value for alpha for one liquid cell"
    annotation (Dialog(tab="General",group="Heat Transfer"));

equation
  alphaA = constantAlpha*cellGeometry.heatTransferArea
    "Calculation of heat transfer";

end ConstantAlpha;

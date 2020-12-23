within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlpha
  "Liquid Cell | Constant alpha for one fluid cell"
  extends BaseClasses.PartialLiquidHeatTransfer(
    final computeTransportProperties = false,
    final useAlphaAState = false);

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

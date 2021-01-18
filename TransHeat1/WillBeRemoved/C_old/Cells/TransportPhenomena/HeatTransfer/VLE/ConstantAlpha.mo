within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.VLE;
model ConstantAlpha "VLE Cell | Constant alpha for one fluid cell"
  extends BaseClasses.PartialVLEHeatTransfer(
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

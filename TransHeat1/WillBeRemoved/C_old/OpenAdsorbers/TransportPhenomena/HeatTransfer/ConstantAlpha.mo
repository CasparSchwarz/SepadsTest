within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer;
model ConstantAlpha
  "Open adsorber | Constant alpha for one gas cell"
  extends BaseClasses.PartiaOpenAdsorberHeatTransfer(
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

within TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlpha
  "Liquid heat exchanger | Constant alpha for each cell"
  extends BaseClasses.partialHeatTransferCoefficient(
      final calc_propertyRecord = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
    "Constant value for alpha"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

equation
  alphaA = constantAlpha*cellGeometry.innerHeatTransferArea;

end ConstantAlpha;

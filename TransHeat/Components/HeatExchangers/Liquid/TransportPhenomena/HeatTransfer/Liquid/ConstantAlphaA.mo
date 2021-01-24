within TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlphaA
  "Liquid heat exchanger | Constant alphaA for each cell"
  extends BaseClasses.partialHeatTransferCoefficient(
      final calc_propertyRecord = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
    "Constant value for alphaA for entire tube"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

equation
  alphaA = constantAlphaA;

end ConstantAlphaA;

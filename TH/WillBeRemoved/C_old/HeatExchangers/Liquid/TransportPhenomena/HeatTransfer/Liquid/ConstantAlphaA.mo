within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlphaA
  "Liquid heat exchanger | Constant alphaA for entire tube"
  extends BaseClasses.PartialLiquidHeatTransfer(
      final computeTransportProperties = false,
      final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
    "Constant value for alphaA for entire tube"
    annotation(Dialog(tab="General",group="Heat Transfer"));

equation
  alphaA = constantAlphaA *
    cellGeometry.heatTransferArea/tubeGeometry.innerHeatTransferArea
    "Calculate share of heat transfer area for one liquid cell";

end ConstantAlphaA;

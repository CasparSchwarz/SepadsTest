within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlphaAPlugFlow
  "Liquid heat exchanger plug flow | Constant alphaA"
  extends BaseClasses.PartiaPlugFlowHeatTransfer(
      final computeTransportProperties = false,
      final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
    "Constant value for alphaA for entire tube"
    annotation(Dialog(tab="General",group="Heat Transfer"));

equation
  alphaA = constantAlphaA
    "Constant alphaA";

end ConstantAlphaAPlugFlow;

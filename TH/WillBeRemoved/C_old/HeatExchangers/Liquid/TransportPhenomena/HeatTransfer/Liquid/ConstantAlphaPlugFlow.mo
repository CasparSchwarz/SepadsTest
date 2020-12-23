within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlphaPlugFlow
  "Liquid heat exchanger plug flow | Constant alpha"
  extends BaseClasses.PartiaPlugFlowHeatTransfer(
      final computeTransportProperties = false,
      final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
    "Constant value for alpha for one liquid cell"
    annotation(Dialog(tab="General",group="Heat Transfer"));

equation
  alphaA = constantAlpha*tubeGeometry.innerHeatTransferArea;

end ConstantAlphaPlugFlow;

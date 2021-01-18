within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Liquid;
model ConstantAlphaA
  "Liquid Cell | Constant alphaA for one fluid cell"
  extends BaseClasses.PartialLiquidHeatTransfer(
    final computeTransportProperties = false,
    final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
    "Constant value for alphaA"
    annotation (Dialog(tab="General",group="Heat Transfer"));

equation
  alphaA = constantAlphaA
    "Calculation of heat transfer";

end ConstantAlphaA;

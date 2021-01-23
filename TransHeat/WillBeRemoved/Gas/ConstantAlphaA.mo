within TransHeat.WillBeRemoved.Gas;
model ConstantAlphaA
  "Gas cell | Constant alphaA for one gas cell"
  extends
    Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer(
      final computeTransportProperties=false, final useAlphaAState=false);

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

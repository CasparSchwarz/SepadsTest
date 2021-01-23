within TransHeat.Components.HeatTransfers.HeatTransferPhenomena;
model ConstantAlphaA
  "Heat transfer | Heat transfer model with constant heat transfer coefficient alphaA"
  extends BaseClasses.PartialHeatTransfer(
    final computeTransportProperties = false,
    final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
    "Constant value for alphaA for entire heat transfer resistance"
    annotation(Dialog(tab = "General", group = "Heat transfer"));

equation
  alphaA = constantAlphaA
    "Calculation of heat transfer coefficient";

end ConstantAlphaA;

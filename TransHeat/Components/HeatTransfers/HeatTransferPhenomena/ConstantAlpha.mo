within TransHeat.Components.HeatTransfers.HeatTransferPhenomena;
model ConstantAlpha
  "Heat transfer | Heat transfer model with constant heat transfer coefficient alpha"
  extends BaseClasses.PartialHeatTransfer(
    final computeTransportProperties = false,
    final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
    "Constant value for alpha for entire heat transfer resistance"
    annotation(Dialog(tab = "General", group = "Heat transfer"));
  parameter Modelica.SIunits.Area A = 1
    "Constant value for heat transfer area for entire heat transfer resistance"
    annotation(Dialog(tab = "General", group = "Heat transfer"));

equation
  alphaA = constantAlpha*A
    "Calculation of heat transfer coefficient";

end ConstantAlpha;

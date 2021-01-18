within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer;
model ConstantAlphaA
  "Open adsorber | Constant alphaA for one gas cell"
  extends BaseClasses.PartiaOpenAdsorberHeatTransfer(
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

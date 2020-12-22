within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model SiederTate_PlusConduction
  "Liquid heat exchanger | Sieder-Tate correlation and heat conduction at zero mass flow rate"
  extends BaseClasses.PartialLiquidHeatTransfer(
      final computeTransportProperties = true,
      final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Real SiederTateConstant = 0.027
    "Sieder-Tate constant"
    annotation(Dialog(tab="General",group="Heat Transfer"));
  parameter Modelica.SIunits.ThermalConductance constantAlphaA = 1e-2
    "Constant value for alphaA for entire tube at zero mass flow rate"
    annotation(Dialog(tab="General",group="Heat Transfer"));

  //
  // Definition of variables
  //
  Real Re
    "Reynolds-Number";
  Real Nu
    "Nusselt-Number";

  Modelica.SIunits.CoefficientOfHeatTransfer alpha
    "Heat tranfer coefficient";

equation
  //
  // Calculation of characteristic numbers
  //
  Re = noEvent(abs(mdotHydraulic)) /
    tubeGeometry.innerCrossSectionalArea*tubeGeometry.d_inner /
    properties.transp.eta;
  Nu = SiederTateConstant*Re^0.8 * properties.transp.Pr^(1/3);

  //
  // Calculation of heat transfer coefficients
  //
  alpha = Nu*properties.transp.lambda/tubeGeometry.d_inner;
  alphaA = if noEvent(abs(mdotHydraulic) <= Modelica.Constants.small) then
    constantAlphaA else alpha*cellGeometry.heatTransferArea;

end SiederTate_PlusConduction;

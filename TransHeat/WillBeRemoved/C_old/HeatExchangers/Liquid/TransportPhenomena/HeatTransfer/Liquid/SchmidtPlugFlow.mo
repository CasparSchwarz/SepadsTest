within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid;
model SchmidtPlugFlow
  "Liquid heat exchanger plug flow | Schmidt-Korrelation"
  extends BaseClasses.PartialLiquidHeatTransfer(
      final computeTransportProperties = true,
      final useAlphaAState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Diameter coilDiameter=0.05
    "Diameter of tube coil"
    annotation(Dialog(tab="General",group="Geometry"));

  //
  // Definition of variables
  //
  Real zeta
    "Resistance coefficient";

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
  Nu = (zeta/8*Re*properties.transp.Pr) /
    (1 + 12.7*sqrt(zeta/8)*(properties.transp.Pr^(2/3) - 1));
  zeta = 0.3164/Re^0.25+0.03 *
    (tubeGeometry.d_inner/coilDiameter)^0.5;

  //
  // Calculation of heat transfer coefficients
  //
  alpha = Nu*properties.transp.lambda/tubeGeometry.d_inner;
  alphaA = alpha*tubeGeometry.innerHeatTransferArea;

end SchmidtPlugFlow;

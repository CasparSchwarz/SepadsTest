within TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid;
model Schmidt
  "Liquid heat exchanger | Schmidt-Korrelation"
  extends BaseClasses.partialHeatTransferCoefficient(
      final calc_propertyRecord = true);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Diameter coilDiameter=0.05
    "Diameter of tube coil"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));
  parameter Boolean use_portA = true
    " = true, if port A is used for hydraulic mass flow rate; otherwise, port B
    is used"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

  //
  // Definition of variables
  //
  Real zeta
    "Resistance coefficient";

  Modelica.SIunits.ReynoldsNumber Re
    "Reynolds-Number";
  Modelica.SIunits.NusseltNumber Nu
    "Nusselt-Number";

  Modelica.SIunits.CoefficientOfHeatTransfer alpha
    "Heat tranfer coefficient";

equation
  //
  // Calculation of characteristic numbers
  //
  if use_portA then
    Re = abs(fluidProperties.m_flow_portA) /
      cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
      fluidProperties.eta
      "Reynolds-Number";

  else
    Re = abs(fluidProperties.m_flow_portB) /
      cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
      fluidProperties.eta
      "Reynolds-Number";

  end if;

  Nu = (zeta/8*max(Re,1e-12)*fluidProperties.Pr) /
    (1 + 12.7*sqrt(abs(zeta/8))*(fluidProperties.Pr^(2/3) - 1));
  zeta = 0.3164/max(Re,1e-12)^0.25+0.03 *
    (cellGeometry.d_inner/coilDiameter)^0.5;

  //
  // Calculation of heat transfer coefficients
  //
  alpha = Nu*fluidProperties.lambda/cellGeometry.d_inner;
  alphaA = alpha*cellGeometry.innerHeatTransferArea;

end Schmidt;

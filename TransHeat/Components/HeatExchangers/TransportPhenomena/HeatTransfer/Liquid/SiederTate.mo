within TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid;
model SiederTate
  "Liquid heat exchanger | Sieder-Tate correlation"
  extends BaseClasses.partialHeatTransferCoefficient(
      final calc_propertyRecord = true);

  //
  // Definition of parameters
  //
  parameter Real SiederTateConstant = 0.027
    "Sieder-Tate constant"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));
  parameter Boolean use_portA = true
    " = true, if port A is used for hydraulic mass flow rate; otherwise, port B
    is used"
    annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

  //
  // Definition of variables
  //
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

  Nu = SiederTateConstant*max(Re,1e-12)^0.8 * fluidProperties.Pr^(1/3)
    "Nusselt-Number";

  //
  // Calculation of heat transfer coefficients
  //
  alpha = Nu*fluidProperties.lambda/cellGeometry.d_inner;
  alphaA = alpha*cellGeometry.innerHeatTransferArea;

end SiederTate;

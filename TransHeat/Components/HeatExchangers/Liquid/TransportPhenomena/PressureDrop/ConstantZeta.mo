within TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop;
model ConstantZeta
  "Liquid heat exchanger | Constant resistance (i.e., zeta)"
  extends BaseClasses.PartialPressureDrop(
      final calc_propertyRecord = true);

  //
  // Definition of parameters
  //
  parameter Real zeta(unit="1") = 1
    "Constant zeta"
    annotation (Dialog(tab="General", group="Pressure Drop Correlation"));

equation
  //
  // Calculation of pressure drop
  //
  pressureDrop = zeta / (2 * fluidProperties.rho *
    cellGeometry.innerCrossSectionalArea) * abs(m_flow)^2;

end ConstantZeta;

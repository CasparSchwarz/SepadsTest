within TransHeat.Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid;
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
  pressureDrop = zeta / (2 * no_cells_liquid * fluidProperties.rho *
    cellGeometry.innerCrossSectionalArea^2) *
    TransHeat.Internals.Numerics.squareFunction_noEvent(m_flow, 1e-4)
    "Correct zeta according to number of cells";

end ConstantZeta;

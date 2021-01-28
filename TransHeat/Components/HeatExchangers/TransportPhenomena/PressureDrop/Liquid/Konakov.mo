within TransHeat.Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid;
model Konakov
  "Liquid heat exchanger | Konakov correlation"
  extends BaseClasses.PartialPressureDrop(
      final calc_propertyRecord = true);

  //
  // Definition of variables
  //
  Modelica.SIunits.Velocity v
    "Velocity";
  Modelica.SIunits.ReynoldsNumber Re
    "Reynolds-Number";
  Real lambda
    "Pipe friction number";

protected
  Real weightingFactor=
    TransHeat.Internals.Numerics.smoothTransition_noEvent(Re, 2300, 100)
    "Transition factor for change between laminar and turbulent zone";

equation
  //
  // Calculation of characteristic numbers
  //
  v = m_flow / (fluidProperties.rho * cellGeometry.innerCrossSectionalArea)
    "Velocity of fluid";

  Re = abs(v) * cellGeometry.d_inner / fluidProperties.eta * fluidProperties.rho
    "Reynolds number of fluid";

  lambda = weightingFactor * 64 / max(Re,1e-12) +
    (1-weightingFactor) / (1.8 * Modelica.Math.log10(max(Re,1e-12)) - 1.5)^2
    "Friction number of pipe";

  //
  // Calculation of pressure drop
  //
  pressureDrop = lambda / cellGeometry.d_inner * cellGeometry.length *
    fluidProperties.rho /2 *
    TransHeat.Internals.Numerics.squareFunction_noEvent(v, 0.001)
    "Pressure drop according to Konakov correlation";

end Konakov;

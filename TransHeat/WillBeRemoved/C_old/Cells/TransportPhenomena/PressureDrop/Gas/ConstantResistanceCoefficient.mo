within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Gas;
model ConstantResistanceCoefficient
  "Gas cell | Constant resistance coefficient for pressure drop calculation"
  extends BaseClasses.PartialGasPressureDrop(
    final computeTransportProperties=false);

  //
  // Definition of parameters
  //
  parameter Real zeta(unit="1") = 1
    "Resistance coefficient for pressure drop calculation"
    annotation (Dialog(tab="General",group="Pressure drop"));

  //
  // Definition of variables
  //
  outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate used for pressure drop calculations";
  outer TILMedia.Internals.PropertyRecord properties
    "Gas property record";

equation
  pressureDrop = 1/2 * zeta * 1/(properties.d*
    cellGeometry.hydraulicCrossSectionalArea^2)*m_flow_hydraulic^2
    "Pressure drop is a function of resistance coefficient";

end ConstantResistanceCoefficient;

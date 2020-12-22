within TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Gas;
model ConstantResistanceCoefficient_VDI
  "Gas cell | Constant resistance coefficient for pressure drop calculation according to VDI heat atlas"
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
  pressureDrop = (cellGeometry.length/cellGeometry.hydraulicDiameter) /
    (2*properties.d*cellGeometry.hydraulicCrossSectionalArea^2) *
    zeta*TIL.Utilities.Numerics.squareFunction(m_flow_hydraulic)
    "Pressure drop is a function of resistance coefficient";

end ConstantResistanceCoefficient_VDI;

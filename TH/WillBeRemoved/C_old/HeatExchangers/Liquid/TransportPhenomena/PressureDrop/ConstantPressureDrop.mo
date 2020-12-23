within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.PressureDrop;
model ConstantPressureDrop
  "Liquid heat exchanger | Constant pressure drop for entire tube"
  extends BaseClasses.PartialPressureDrop(
    final computeTransportProperties=false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Pressure constantPressureDrop= 250
    "Constant pressure drop for entire tube"
    annotation(Dialog(tab="General",group="Pressure Drop"));

  //
  // Definition of variables
  //
protected
  Real weightingFactor
    "For zero mass flow rate";

equation
  weightingFactor =
    TIL.Utilities.Numerics.smoothTransition(mdotHydraulic,0,0.001);
  pressureDrop = (1 - 2*weightingFactor) *
    constantPressureDrop*cellGeometry.length/tubeGeometry.length;

end ConstantPressureDrop;

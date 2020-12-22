within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall;
model ConstantR
  "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"
  extends BaseClasses.PartialWallHeatTransfer(
      final usekState = false);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalResistance constantR = 25
    "Constant value for R for one wall cell and whole direction"
    annotation(Dialog(tab="General",group="Heat Transfer"));

equation
  k_PortCenter = 1/(constantR/2) *
    cellGeometry.volume/(tubeGeometry.wallVolume)
    "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
  k_CenterPort = 1/(constantR/2) *
    cellGeometry.volume/(tubeGeometry.wallVolume)
    "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

end ConstantR;

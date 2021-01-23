within TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall;
model ConstantR
  "Wall cell | Constant heat transfer resistance of cell"
  extends BaseClasses.partialWallHeatTransfer;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.ThermalResistance constantR = 25
    "Constant value for R for one wall cell and whole direction"
    annotation (Dialog(tab="General",group="Heat Transfer"),
                HideResult = true);

equation
  k_PortCenter = 1/(constantR/2)
    "Calculation of heat transfer coefficient: From heat port (e.g., S or W) to 
     cell center";
  k_CenterPort = 1/(constantR/2)
    "Calculation of heat transfer coefficient: From cell center to heat port 
     (e.g., N or E)";

end ConstantR;

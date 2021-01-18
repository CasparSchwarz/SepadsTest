within TransHeat.Components.Cells.ModelicaMediaLibrary;
model LiquidCell "Model of a homogenous liquid cell"
  extends BaseClasses.partialLiquidFluidCell(
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_a port_a,
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_b port_b);
end LiquidCell;

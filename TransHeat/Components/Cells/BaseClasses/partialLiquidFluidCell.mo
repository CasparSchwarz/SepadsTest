within TransHeat.Components.Cells.BaseClasses;
partial model partialLiquidFluidCell
  "Base model for all cell models using liquid media"
  extends partialFluidCell(
    final state_phxi = false);

end partialLiquidFluidCell;

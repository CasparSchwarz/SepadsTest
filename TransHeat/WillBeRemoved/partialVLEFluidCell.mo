within TransHeat.WillBeRemoved;
partial model partialVLEFluidCell
  "Base model for all cell models using VLE media"
  extends Components.Cells.BaseClasses.partialFluidCell(final state_phxi=true);

end partialVLEFluidCell;

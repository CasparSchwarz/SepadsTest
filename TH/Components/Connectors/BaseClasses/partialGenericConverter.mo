within TransHeat.Components.Connectors.BaseClasses;
partial model partialGenericConverter
  "Base model for all generic converter models"
  extends partialConverter;

equation
  //
  // Energy balance
  //
  port_mediaLibraryA.h_outflow = inStream(port_mediaLibraryB.h_outflow)
    "No change in energy in converter model";
  port_mediaLibraryB.h_outflow = inStream(port_mediaLibraryA.h_outflow)
    "No change in energy in converter model";

end partialGenericConverter;

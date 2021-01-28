within TransHeat.Components.Fittings.SplitterJunctions.ModelicaMediaLibrary;
model VLESplitterJunction
  "Splitter and junction model for VLE fluids"
  extends BaseClasses.partialSplitterJunction(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE,
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_a port_a(
      redeclare final package Medium = Medium),
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_b port_b(
      redeclare each final package Medium = Medium));

  //
  // Definition of parameters describing the medium
  //
  replaceable package Medium = Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="General", group="Medium Model"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end VLESplitterJunction;

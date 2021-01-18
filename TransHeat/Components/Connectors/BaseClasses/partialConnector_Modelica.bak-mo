within TransHeat.Components.Connectors.BaseClasses;
partial connector partialConnector_Modelica
  "Base model for all connectors using the Modelica.Media library"
  extends partialConnector;

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end partialConnector_Modelica;

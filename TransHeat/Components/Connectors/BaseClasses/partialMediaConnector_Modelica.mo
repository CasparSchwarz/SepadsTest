within TransHeat.Components.Connectors.BaseClasses;
partial connector partialMediaConnector_Modelica
  "Base model for all ports using the Modelica.Media library"
  extends partialMediaConnector;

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

end partialMediaConnector_Modelica;

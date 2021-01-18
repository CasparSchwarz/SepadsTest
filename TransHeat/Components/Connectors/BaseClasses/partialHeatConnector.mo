within TransHeat.Components.Connectors.BaseClasses;
partial connector partialHeatConnector "Base model for all heat ports"

  //
  // Definition of connector variables
  //
  Modelica.SIunits.Temperature T
    "Temperature in the connection point";

  flow Modelica.SIunits.HeatFlowRate Q_flow
    "Heat flow rate from the connection point into the component";

end partialHeatConnector;

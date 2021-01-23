within TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses;
partial model PartiaPlugFlowHeatTransfer
  "Base class for plug flow heat transfer models"
  extends HeatTransfers.HeatTransferPhenomena.BaseClasses.PartialHeatTransfer;

  //
  // Definition of parameters
  //
protected
  outer parameter Geometry.TubeGeometry tubeGeometry
    "Tube geometry record";

  //
  // Definition of variables
  //
protected
  outer TILMedia.Internals.PropertyRecord fluidPropertiesReference
    "Fluid property record for calculation of fluid velocity";
  outer Modelica.SIunits.MassFlowRate mdotHydraulic
    "Hydraulic mass flow rate";

end PartiaPlugFlowHeatTransfer;

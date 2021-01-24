within TransHeat.Components.MassTransfers.TransportPhenomena.PropertyRecord;
record MassTransferDiffusionProperties
  "Record containing all relevant properties diffusion mass transfer models"
  extends Internals.ClassTypes.Record;

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T_adsorbate_theoEqu
    "Theoretical equilibrium temperature of adsorbate";

end MassTransferDiffusionProperties;

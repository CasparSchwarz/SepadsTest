within TransHeat.Applications.SummaryRecords;
record OneBedSystem_N1
  "Record containing most import variables of a one-bed adsorption system based 
   on single-component adsorption"
  extends Internals.ClassTypes.Record;

  //
  // Definining summary records
  //
  Components.HeatExchangers.SummaryRecords.SingleEvaporatorCondenser
    evaporator
    "Record sumarizing most important variables of the evaporator"
    annotation (Dialog(tab="General",group="General"));

  Components.HeatExchangers.SummaryRecords.SingleEvaporatorCondenser
    condenser
    "Record sumarizing most important variables of the condenser"
    annotation (Dialog(tab="General",group="General"));

  Components.ClosedAdsorbers.SummaryRecords.SingleAdsorptionAdsorber
    adsorber
    "Record sumarizing most important variables of the adsorber"
    annotation (Dialog(tab="General",group="General"));

end OneBedSystem_N1;

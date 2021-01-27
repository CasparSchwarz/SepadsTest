within TransHeat.Applications.SummaryRecords;
record TwoBedSystem_N1
  "Record containing most import variables of a two-bed adsorption system based 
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
    adsorberBedOne
    "Record sumarizing most important variables of the first adsorber"
    annotation (Dialog(tab="General",group="General"));

  Components.ClosedAdsorbers.SummaryRecords.SingleAdsorptionAdsorber
    adsorberBedTwo
    "Record sumarizing most important variables of the second adsorber"
    annotation (Dialog(tab="General",group="General"));

end TwoBedSystem_N1;

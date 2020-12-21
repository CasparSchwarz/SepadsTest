within TransHeat.Media.TILMediaDefinition.Gas;
record TILMedia_EtOH "EtOH media model for TIL media"
  extends TILMedia.GasTypes.BaseGas(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final gasNames={"VDIWA2006.ETHANOL"},
    final condensingIndex=0,
    final mixingRatio_propertyCalculation={1});
end TILMedia_EtOH;

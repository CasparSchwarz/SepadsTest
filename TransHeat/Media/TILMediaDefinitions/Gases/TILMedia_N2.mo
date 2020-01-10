within TransHeat.Media.TILMediaDefinitions.Gases;
record TILMedia_N2 "N2 media model for TIL media"
  extends TILMedia.GasTypes.BaseGas(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final gasNames={"TILMediaXTR.NITROGEN"},
    final condensingIndex=0,
    final mixingRatio_propertyCalculation={1});
end TILMedia_N2;

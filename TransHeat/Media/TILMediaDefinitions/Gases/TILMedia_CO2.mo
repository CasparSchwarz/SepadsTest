within TransHeat.Media.TILMediaDefinitions.Gases;
record TILMedia_CO2 "CO2 media model for TIL media"
  extends TILMedia.GasTypes.BaseGas(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final gasNames={"TILMediaXTR.CARBON_DIOXIDE"},
    final condensingIndex=0,
    final mixingRatio_propertyCalculation={1});
end TILMedia_CO2;

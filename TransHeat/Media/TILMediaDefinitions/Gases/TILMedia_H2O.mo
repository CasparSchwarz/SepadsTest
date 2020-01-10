within TransHeat.Media.TILMediaDefinitions.Gases;
record TILMedia_H2O "H2O media model for TIL media"
  extends TILMedia.GasTypes.BaseGas(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final gasNames={"TILMediaXTR.Water"},
    final condensingIndex=0,
    final mixingRatio_propertyCalculation={1});
end TILMedia_H2O;

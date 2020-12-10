within TransHeat.Media.TILMediaDefinitions.Gases;
record TILMedia_H2O_CO2_N2
  "H2O-CO2-N2  media mixture model for TIL media"
  extends TILMedia.GasTypes.BaseGas(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=3,
    final gasNames={"TILMediaXTR.WATER","TILMediaXTR.CARBON_DIOXIDE","TILMediaXTR.NITROGEN"},
    final condensingIndex=1,
    final mixingRatio_propertyCalculation={0.0001, 1e-6, 1-1e-6-0.0001});
end TILMedia_H2O_CO2_N2;

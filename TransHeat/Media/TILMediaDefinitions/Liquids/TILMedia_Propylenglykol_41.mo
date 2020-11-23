within TransHeat.Media.TILMediaDefinitions.Liquids;
record TILMedia_Propylenglykol_41
  "TILMedia.Propylenglykol_41 % mass fraction (Liquid until -20 °C)"
  extends TILMedia.LiquidTypes.BaseLiquid(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final liquidNames={"TILMedia.Propylenglykol_41"},
    final mixingRatio_propertyCalculation={1});
end TILMedia_Propylenglykol_41;

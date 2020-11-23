within TransHeat.Media.TILMediaDefinitions.Liquids;
record TILMedia_Propylenglykol_36
  "TILMedia.Propylenglykol_36 % mass fraction (Liquid until -15 °C)"
  extends TILMedia.LiquidTypes.BaseLiquid(
    final fixedMixingRatio=false,
    final nc_propertyCalculation=1,
    final liquidNames={"TILMedia.Propylenglykol_36"},
    final mixingRatio_propertyCalculation={1});
end TILMedia_Propylenglykol_36;

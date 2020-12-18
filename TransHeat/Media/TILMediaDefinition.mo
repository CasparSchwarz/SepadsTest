within TransHeat.Media;
package TILMediaDefinition "Package containing media definitions for TIL media"
extends Internals.ClassTypes.ModelPackage;
  package Gas "Package containing TIL media definitions for gases"
  extends Internals.ClassTypes.ModelPackage;
    record TILMedia_H2O "H2O media model for TIL media"
      extends TILMedia.GasTypes.BaseGas(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final gasNames={"TILMediaXTR.Water"},
        final condensingIndex=0,
        final mixingRatio_propertyCalculation={1});
    end TILMedia_H2O;

    record TILMedia_CO2 "CO2 media model for TIL media"
      extends TILMedia.GasTypes.BaseGas(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final gasNames={"TILMediaXTR.CARBON_DIOXIDE"},
        final condensingIndex=0,
        final mixingRatio_propertyCalculation={1});
    end TILMedia_CO2;

    record TILMedia_N2 "N2 media model for TIL media"
      extends TILMedia.GasTypes.BaseGas(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final gasNames={"TILMediaXTR.NITROGEN"},
        final condensingIndex=0,
        final mixingRatio_propertyCalculation={1});
    end TILMedia_N2;

    record TILMedia_EtOH "EtOH media model for TIL media"
      extends TILMedia.GasTypes.BaseGas(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final gasNames={"VDIWA2006.ETHANOL"},
        final condensingIndex=0,
        final mixingRatio_propertyCalculation={1});
    end TILMedia_EtOH;
  end Gas;

  package Liquid "Package containing liquid media definitions"
  extends Internals.ClassTypes.ModelPackage;
    record TILMedia_Propylenglykol_36
      "TILMedia.Propylenglykol_36 % mass fraction (Liquid until -15 °C)"
      extends TILMedia.LiquidTypes.BaseLiquid(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final liquidNames={"TILMedia.Propylenglykol_36"},
        final mixingRatio_propertyCalculation={1});
    end TILMedia_Propylenglykol_36;

    record TILMedia_Propylenglykol_41
      "TILMedia.Propylenglykol_41 % mass fraction (Liquid until -20 °C)"
      extends TILMedia.LiquidTypes.BaseLiquid(
        final fixedMixingRatio=false,
        final nc_propertyCalculation=1,
        final liquidNames={"TILMedia.Propylenglykol_41"},
        final mixingRatio_propertyCalculation={1});
    end TILMedia_Propylenglykol_41;
  end Liquid;
end TILMediaDefinition;

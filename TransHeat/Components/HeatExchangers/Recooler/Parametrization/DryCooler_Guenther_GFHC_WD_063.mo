within TransHeat.Components.HeatExchangers.Recooler.Parametrization;
record DryCooler_Guenther_GFHC_WD_063
  "Dry cooler GFHC WD 063 from Guenther, fitted by Gibelhaus 2019"
  extends BaseClasses.partialParametrizationRecord(
    final gamma = 11.52,
    final delta = 303.09,
    final m_flow_nom = 28.78 / 3600 * 1000,
    final pressureDrop_nom = 0.77*10^5,
    final V_flow_air_max = 88368/3600,
    final P_fan_max = 16.2*10^3);

end DryCooler_Guenther_GFHC_WD_063;

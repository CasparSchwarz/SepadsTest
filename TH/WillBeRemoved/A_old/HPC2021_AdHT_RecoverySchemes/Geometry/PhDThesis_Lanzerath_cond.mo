within TransHeat.WillBeRemoved.A_old.HPC2021_AdHT_RecoverySchemes.Geometry;
record PhDThesis_Lanzerath_cond
  "Geometry of condenser used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry(
    final d_inner = 0.008,
    final d_outer = 0.01,
    length = 4.55,
    final nParallelTubes = 1);

end PhDThesis_Lanzerath_cond;

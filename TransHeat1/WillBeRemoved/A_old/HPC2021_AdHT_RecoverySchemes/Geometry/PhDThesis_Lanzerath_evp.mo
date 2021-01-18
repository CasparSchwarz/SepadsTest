within TransHeat.WillBeRemoved.A_old.HPC2021_AdHT_RecoverySchemes.Geometry;
record PhDThesis_Lanzerath_evp
  "Geometry of evaporator used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry(
    final d_inner = 0.01467,
    final d_outer = 0.01772,
    length = 2.31,
    final nParallelTubes = 1);

end PhDThesis_Lanzerath_evp;

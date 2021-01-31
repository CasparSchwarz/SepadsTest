within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Geometry;
record PhDThesis_Lanzerath_cond
  "Geometry of condenser used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.008,
    final d_outer = 0.01,
    length = 4.55,
    final refrigerantArea=9.503317777e-3,
    final refrigerantVolume=3.373677811/1000,
    final nParallelTubes = 1);

end PhDThesis_Lanzerath_cond;

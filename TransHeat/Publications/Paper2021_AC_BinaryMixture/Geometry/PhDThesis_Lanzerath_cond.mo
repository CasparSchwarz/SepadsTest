within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Lanzerath_cond
  "Geometry of condenser used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.008,
    final d_outer = 0.01,
    final length = 4.55,
    final refrigerantArea=9.503317777e-3,
    final refrigerantVolume=3.373677811/1000,
    final nParallelTubes = 1);

end PhDThesis_Lanzerath_cond;

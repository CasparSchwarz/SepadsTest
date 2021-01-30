within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Lanzerath_evp
  "Geometry of evaporator used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.01467,
    final d_outer = 0.01772,
    final length = 2.31,
    final refrigerantArea=0.051,
    final refrigerantVolume=3/1000,
    final nParallelTubes = 1);

end PhDThesis_Lanzerath_evp;

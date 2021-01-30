within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Bau_evp
  "Geometry of evaporator used by Baunzerath in his PhD thesis (i.e., control paper)"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.01520,
    final d_outer = 0.01780,
    final length = 9.75,
    final refrigerantArea=0.650*0.325,
    final refrigerantVolume=5.87275/1000,
    final nParallelTubes = 1);

end PhDThesis_Bau_evp;

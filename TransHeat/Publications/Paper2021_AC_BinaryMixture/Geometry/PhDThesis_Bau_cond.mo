within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Bau_cond
  "Geometry of condenser used by Bau in his PhD thesis (i.e., control paper)"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.008,
    final d_outer = 0.01,
    final length = 4.625,
    final refrigerantArea=Modelica.Constants.pi/4*0.095^2,
    final refrigerantVolume=2.126465527/1000,
    final nParallelTubes = 1);

end PhDThesis_Bau_cond;

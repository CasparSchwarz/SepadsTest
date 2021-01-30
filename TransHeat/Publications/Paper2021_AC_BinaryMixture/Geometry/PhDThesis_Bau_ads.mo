within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Bau_ads
  "Geometry of adsorber used by Bau in his PhD thesis (i.e., control paper)"
  extends Components.ClosedAdsorbers.Geometry.ClosedAdsorber(
    final d_inner_hx = 0.01285,
    final d_outer_hx = 0.02086,
    final length_hx = 6.8,
    final nParallelTubes_hx = 1);

end PhDThesis_Bau_ads;

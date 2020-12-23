within TransHeat.WillBeRemoved.A_old.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Lanzerath_ads
  "Geometry of adsorber used by Lanzerath in his PhD thesis"
  extends Components.ClosedAdsorbers.Geometry.AdsorberGeometry(
    final d_inner_hx = 0.01285,
    final d_outer_hx = 0.02086,
    length_hx = 7.355,
    final nParallelTubes_hx = 1);

end PhDThesis_Lanzerath_ads;

within TransHeat.WillBeRemoved.C_old.SplitterJunctions;
model VLESplitterJunction
  "Splitter and junction model for VLE fluids"
  extends BaseClasses.partialSplitterJunction;

  //
  // Definition of parameters
  //
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of connectors
  //
  TIL.Connectors.VLEFluidPort vLeFluidPortB[n](
    each final vleFluidType = vleType,
    each final h_limit = -1e6)
    "VLE fluid ports B"
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  TIL.Connectors.VLEFluidPort vLeFluidPortA(
    final vleFluidType = vleType,
    final h_limit = -1e6)
    "VLE port A"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));

equation
  //
  // Momentum balance
  //
  vLeFluidPortB.p = vLeFluidPortA.p * ones(n)
    "Conservation of pressure";

  //
  // Mass balance
  //
  0 = vLeFluidPortA.m_flow + sum(vLeFluidPortB.m_flow)
    "Mass balance";

  //
  // Energy balance
  //
  vLeFluidPortB.h_outflow = inStream(vLeFluidPortA.h_outflow) * ones(n)
    "Trivial equation: flow direction A->B";

  0 = vLeFluidPortA.m_flow*vLeFluidPortA.h_outflow +
    vLeFluidPortB.m_flow*inStream(vLeFluidPortB.h_outflow)
    "Calculating mixing enthalpy: flow direction B->A";

end VLESplitterJunction;

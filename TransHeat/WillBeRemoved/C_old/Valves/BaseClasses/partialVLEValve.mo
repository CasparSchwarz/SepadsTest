within TransHeat.WillBeRemoved.C_old.Valves.BaseClasses;
partial model partialVLEValve
  "Base model for all VLE valves"

  //
  // Definition of parameters
  //
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.VLEFluidPort vlePortA(
    final vleFluidType=vleType,
    final h_limit = -1e6)
    "VLE port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.VLEFluidPort vlePortB(
    final vleFluidType=vleType,
    final h_limit = -1e6)
    "VLE port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  //
  // Mass balance
  //
  0 = vlePortA.m_flow + vlePortB.m_flow
    "Steady state mass balance";

  vlePortA.xi_outflow = inStream(vlePortB.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";
  vlePortB.xi_outflow = inStream(vlePortA.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";

  //
  // Energy balance
  //
  vlePortA.h_outflow = inStream(vlePortB.h_outflow)
    "Stream variable: Trivial equation since no change of energy";
  vlePortB.h_outflow = inStream(vlePortA.h_outflow)
    "Stream variable: Trivial equation since no change of energy";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(
          points={{-100,80},{-100,-80},{100,80},{100,-80},{-100,80}},
          lineColor={153,204,0},
          lineThickness=0.5)}),                                  Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialVLEValve;

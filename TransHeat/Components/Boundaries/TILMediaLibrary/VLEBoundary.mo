within TransHeat.Components.Boundaries.TILMediaLibrary;
model VLEBoundary
  "Boundary model for a VLE medium of the TILMedia library"
  extends BaseClasses.partialMediaLibraryBoundary(
    redeclare final Connectors.TILMediaLibrary.VLEPort_a port(
      final no_components=no_components,
      final vleFluidType=Medium),
    xi = Medium.xi_default);

  //
  // Definition of parameters defining the boundary type
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "Medium model"
    annotation (Dialog(tab="General", group="Boundary Type"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Definition of medium model
  //
  TILMedia.VLEFluid_pT medium_out_pT(
    final vleFluidType=Medium,
    final p=port.p,
    final T=T_,
    final xi=xi_,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true) if
    boundaryType_S == Internals.Types.BoundaryStream.Temperature or
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.Temperature)
    "Thermodynamic state describing outflowing properties calculated with p, T, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,2},{-20,22}})));

  TILMedia.VLEFluid_ph medium_out_ph(
    final vleFluidType=Medium,
    final p=port.p,
    final h=h_,
    final xi=xi_,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true) if
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy)
    "Thermodynamic state describing outflowing properties calculated with p, h, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,-22},{-20,-2}})));

  TILMedia.VLEFluid_ph medium_in_ph(
    final vleFluidType=Medium,
    final p=port.p,
    final h=inStream(port.h_outflow),
    final xi=port.xi_outflow,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true) if
    boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow
    "Thermodynamic state describing inflowing properties calculated with p, h, 
     and xi at inlet of boundary"
    annotation (Placement(transformation(extent={{20,-12},{40,8}})));

  //
  // Definition of connectors
  //
protected
  Modelica.Blocks.Interfaces.RealInput h_pT(final unit="J/kg")=
    medium_out_pT.h if
    boundaryType_S == Internals.Types.BoundaryStream.Temperature
    "Fixed calculated specific enthalpy input";

  Modelica.Blocks.Interfaces.RealInput d_out_pT(final unit="kg/m3")=
   medium_out_pT.d if
   (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.Temperature)
    "Fixed density";
  Modelica.Blocks.Interfaces.RealInput d_out_ph(final unit="kg/m3")=
   medium_out_ph.d if
   (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy)
    "Fixed density";

  Modelica.Blocks.Interfaces.RealInput d_in_ph(final unit="kg/m3")=
   medium_in_ph.d if
   boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow
    "Fixed density";

equation
  //
  // Connectors
  //
  connect(h_pT,h_calc);

  connect(d_out_pT,d_out);
  connect(d_out_ph,d_out);

  connect(d_in_ph,d_in);

  //
  // Annotations
  //
  annotation (Icon(graphics={Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid)}));
end VLEBoundary;

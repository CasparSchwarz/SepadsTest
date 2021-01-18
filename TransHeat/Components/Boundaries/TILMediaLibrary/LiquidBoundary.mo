within TransHeat.Components.Boundaries.TILMediaLibrary;
model LiquidBoundary
  "Boundary model for a liquid medium of the TILMedia library"
  extends BaseClasses.partialMediaLibraryBoundary(
    redeclare final Connectors.TILMediaLibrary.LiquidPort_a port(
      final no_components=no_components,
      final liquidType=Medium),
    xi = Medium.xi_default);

  //
  // Definition of parameters defining the boundary type
  //
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Medium model"
    annotation (Dialog(tab="General", group="Boundary Type"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Definition of medium model
  //
  TILMedia.Liquid_pT medium_out_pT(
    final liquidType=Medium,
    final p=port.p,
    final T=T_,
    final xi=xi_) if
    boundaryType_S == Internals.Types.BoundaryStream.Temperature or
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.Temperature)
    "Thermodynamic state describing outflowing properties calculated with p, T, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,2},{-20,22}})));

  TILMedia.Liquid_ph medium_out_ph(
    final liquidType=Medium,
    final p=port.p,
    final h=h_,
    final xi=xi_) if
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy)
    "Thermodynamic state describing outflowing properties calculated with p, h, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,-22},{-20,-2}})));

  TILMedia.Liquid_ph medium_in_ph(
    final liquidType=Medium,
    final p=port.p,
    final h=inStream(port.h_outflow),
    final xi=port.xi_outflow) if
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
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}));
end LiquidBoundary;

within TransHeat.Components.Boundaries.ModelicaMediaLibrary;
model LiquidBoundary
  "Boundary model for a liquid medium of the Modelica.Media library"
  extends BaseClasses.partialMediaLibraryBoundary(
    xi = Medium.X_default[1:no_components-1]);

  //
  // Definition of parameters defining the boundary type
  //
  replaceable package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="General", group="Boundary Type"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Definition of connectors
  //
  Connectors.ModelicaMediaLibrary.LiquidPort_a port(
    final no_components=no_components,
    redeclare final package Medium=Medium)
    "Port of boundary"
    annotation (Placement(transformation(extent={{-6,6},{6,-6}})));

  //
  // Definition of medium model
  //
  Medium.ThermodynamicState medium_out_pT = Medium.setState_pTX(
    p=port.p,
    T=T_,
    X=if no_components==1 then {1} else cat(1, xi_, {1-sum(xi_)})) if
    boundaryType_S == Internals.Types.BoundaryStream.Temperature or
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.Temperature)
    "Thermodynamic state describing outflowing properties calculated with p, T, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,2},{-20,22}})));

  Medium.ThermodynamicState medium_out_ph = Medium.setState_phX(
    p=port.p,
    h=h_,
    X=if no_components==1 then {1} else cat(1, xi_, {1-sum(xi_)})) if
    (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy)
    "Thermodynamic state describing outflowing properties calculated with p, h, 
     and xi at outlet of boundary"
    annotation (Placement(transformation(extent={{-40,-2},{-20,-22}})));

  Medium.ThermodynamicState medium_in_ph = Medium.setState_phX(
    p=port.p,
    h=inStream(port.h_outflow),
    X=if no_components == 1 then {1} else
      cat(1, inStream(port.xi_outflow), {1 - sum(inStream(port.xi_outflow))})) if
    boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow
    "Thermodynamic state describing inflowing properties calculated with p, h, 
     and xi at inlet of boundary"
    annotation (Placement(transformation(extent={{20,8},{40,-12}})));

  //
  // Definition of connectors
  //
protected
  Modelica.Blocks.Interfaces.RealInput h_pT(final unit="J/kg")=
    Medium.specificEnthalpy(medium_out_pT) if
    boundaryType_S == Internals.Types.BoundaryStream.Temperature
    "Fixed calculated specific enthalpy input";

  Modelica.Blocks.Interfaces.RealInput d_out_pT(final unit="kg/m3")=
   Medium.density(medium_out_pT) if
   (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.Temperature)
    "Fixed density";
  Modelica.Blocks.Interfaces.RealInput d_out_ph(final unit="kg/m3")=
   Medium.density(medium_out_ph) if
   (boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow and
    boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy)
    "Fixed density";

  Modelica.Blocks.Interfaces.RealInput d_in_ph(final unit="kg/m3")=
   Medium.density(medium_in_ph) if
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
  // Fluid properties at port
  //
  if boundaryType_PF == Internals.Types.BoundaryPotentialFlow.Pressure then
    port.p = p_
      "Potential variable: Pressure";

  elseif boundaryType_PF == Internals.Types.BoundaryPotentialFlow.MassFlow then
    port.m_flow = m_flow_
      "Flow variable: Mass flow";

  elseif boundaryType_PF == Internals.Types.BoundaryPotentialFlow.VolumeFlow then
    if avoid_events then
      //
      // Use noEvent()-operator
      //
      port.m_flow = if noEvent(V_flow_ > 0) then
        V_flow_ * d_in else V_flow_ * d_out
        "Flow variable: Mass flow";

    else
      //
      // Do not use noEvent()-operator
      //
      port.m_flow = if V_flow_ > 0 then V_flow_ * d_in else V_flow_ * d_out
        "Flow variable: Mass flow";

    end if;

  end if;

  if boundaryType_S == Internals.Types.BoundaryStream.SpecificEnthalpy then
    port.h_outflow = h_
      "Stream variable: Specific enthalpy";

  elseif boundaryType_S == Internals.Types.BoundaryStream.Temperature then
    port.h_outflow = h_calc
      "Stream variable: Specific enthalpy";

  end if;

  port.xi_outflow = xi_
    "Stream variable: Mass fractions";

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

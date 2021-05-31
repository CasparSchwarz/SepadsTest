within TransHeat.Components.Boundaries.ModelicaMediaLibrary;
model LiquidBoundary
  "Boundary model for a liquid medium of the Modelica.Media library"
  extends BaseClasses.PartialMediaLibraryBoundary(
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_a port(
      final no_components=no_components,
      redeclare final package Medium=Medium),
    xi = Medium.X_default[1:no_components-1]);

  //
  // Definition of parameters defining the boundary type
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_R1pT
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="General", group="Boundary Type"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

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
  // Annotations
  //
  annotation (Icon(graphics={Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
<ul>
  <li>
  January 11, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end LiquidBoundary;

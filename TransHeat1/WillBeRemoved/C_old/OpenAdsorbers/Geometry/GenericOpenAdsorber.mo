within TransHeat.WillBeRemoved.C_old.OpenAdsorbers.Geometry;
record GenericOpenAdsorber
  "Record containing minimum number of geometric definitions of open adsorber"
  extends Internals.ClassTypes.Record;

  //
  // Definition of parameters describing packed bed / sorbent
  //
  parameter Real n_sorbent(final unit="1", min=0)=
    bedVolume_adsorber/singleParticleVolume_sorbent
    "Number of particles";

  parameter Modelica.SIunits.Density bulkDensity_sorbent = 750
    "Bulk density of packed bed";

  parameter Modelica.SIunits.Diameter particleDiameter_sorbent = 0.002
    "Diameter of sorbent particle";

  parameter Modelica.SIunits.Area overallParticleSurface_sorbent=
    n_sorbent*Modelica.Constants.pi*(particleDiameter_sorbent)^2
    "Overall surface of particles";

  parameter Modelica.SIunits.Volume singleParticleVolume_sorbent=
    (Modelica.Constants.pi/6)*(particleDiameter_sorbent)^3
    "Volume of one particle (e.g., calculated by spheric particle diameter)";

  parameter Modelica.SIunits.Mass mass_sorbent=
    innerVolume_adsorber * bulkDensity_sorbent
    "Mass of sorbent";

  //
  // Definition of parameters describing adsorber geometry
  //
  parameter Real psi_bed(final unit="1", min=0, max=1) = 0.34
    "Void percentage of packed bed (1 = free channel)";

  parameter Modelica.SIunits.Diameter d_inner_adsorber = 0.250
    "Inner diameter of adsorber (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Diameter d_outer_adsorber = 0.260
    "Outer diameter of adsorber (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Diameter d_hydraulic_adsorber = d_inner_adsorber
    "Hydraulic diameter of adsorber (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Length wallThickness_adsorber=
    (d_outer_adsorber-d_inner_adsorber)/2
    "Thickness of adsorber wall (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Length length_adsorber = 0.088
    "Length of adsorber";

  parameter Modelica.SIunits.Area innerCrossSectionalArea_adsorber=
    (Modelica.Constants.pi/4 * d_inner_adsorber^2)
    "Inner cross sectional area of adsorber (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Area outerCrossSectionalArea_adsorber=
    (Modelica.Constants.pi/4 * d_outer_adsorber^2)
    "Outer cross sectional area of adsorber (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Area wallCrossSectionalArea_adsorber=
    outerCrossSectionalArea_adsorber-innerCrossSectionalArea_adsorber
    "Cross-sectional area of adsorber wall (e.g., cylindric adsorber)";

  parameter Modelica.SIunits.Volume innerVolume_adsorber=
    innerCrossSectionalArea_adsorber * length_adsorber
    "Overall inner volume of adsorber";
  parameter Modelica.SIunits.Volume outerVolume_adsorber=
    outerCrossSectionalArea_adsorber * length_adsorber
    "Overall overall volume of adsorber";
  parameter Modelica.SIunits.Volume wallVolume_adsorber=
    wallCrossSectionalArea_adsorber * length_adsorber
    "Overall wall volume of adsorber";
  parameter Modelica.SIunits.Volume gasVolume_adsorber=
    innerVolume_adsorber*psi_bed
    "Overall free gas volume (i.e., depends on overall inner volume and void
    percentage)";
  parameter Modelica.SIunits.Volume bedVolume_adsorber=
    innerVolume_adsorber*(1-psi_bed)
    "Overall bed volume (i.e., volume that is blocked by particles)";

  parameter Modelica.SIunits.Area innerHeatTransferArea_adsorber=
    (Modelica.Constants.pi * d_inner_adsorber * length_adsorber)
    "Heat transfer area between gas and wall (e.g., cylindric adsorber)";
  parameter Modelica.SIunits.Area outerHeatTransferArea_adsorber=
    (Modelica.Constants.pi * d_outer_adsorber * length_adsorber)
    "Heat transfer area between wall and ambient (e.g., cylindric adsorber)";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end GenericOpenAdsorber;

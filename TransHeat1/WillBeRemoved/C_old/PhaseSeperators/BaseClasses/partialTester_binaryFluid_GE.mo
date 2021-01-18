within TransHeat.WillBeRemoved.C_old.PhaseSeperators.BaseClasses;
partial model partialTester_binaryFluid_GE
  "Base tester for phase seperators of binary mixtures using GE models"
  extends Modelica.Icons.Example;

  //
  // Definition of mixture
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));

  //
  // Definition of phase seperator model
  //
  replaceable model PhaseSeperator =
    partialBinaryFluid_GE
    constrainedby partialBinaryFluid_GE
    "Phase seperator model"
    annotation(Dialog(tab="General", group="Phase seperator"));

  PhaseSeperator phaseSeperator(
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    final M=M)
    "Phase seperator model"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

equation
  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=10000));
end partialTester_binaryFluid_GE;

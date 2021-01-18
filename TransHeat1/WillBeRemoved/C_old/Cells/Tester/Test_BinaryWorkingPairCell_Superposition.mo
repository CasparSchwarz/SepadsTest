within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_BinaryWorkingPairCell_Superposition
  "Tester for binary working pair cell based on superposition approach"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare replaceable TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WorkingPair.BinaryWorkingPairCell_Superposition multiWorkingPairCell(
      redeclare model WorkingPair_comp1 =
        TransHeat.WillBeRemoved.Media_RS.H2O_Silicagel123_Henninger (
                                                                type_isotherm=
            TransHeat.Internals.Types.Isotherm.Inverse, type_AdsorptionEnthalpy=
           TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding), redeclare
      model WorkingPair_comp2 =
        TransHeat.WillBeRemoved.Media_RS.EtOH_Silicagel_LambertEtAl (
                                                                type_isotherm=
            TransHeat.Internals.Types.Isotherm.Inverse, type_AdsorptionEnthalpy=
           TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding))
    "Model for binary working pair cell"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_BinaryWorkingPairCell_Superposition;

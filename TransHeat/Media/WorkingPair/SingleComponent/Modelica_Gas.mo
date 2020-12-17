within TransHeat.Media.WorkingPair.SingleComponent;
package Modelica_Gas
  "Package containing working pair models based on gas fluids  of Modelica
   library Modelica.Media"
  extends Internals.ClassTypes.ModelPackage;

  model CO2_ActivatedCarbon_Dantas
    "CO2 / Activated Carbon, published by Dantas (2011)"
    extends ParameterizedModels.CO2_ActivatedCarbon_Dantas(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_Modelica_Gas (
        redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2),
      final avoid_events=true);

  end CO2_ActivatedCarbon_Dantas;

  model CO2_Zeolite5A_Wang
    "CO2 / Zeolite 5A, published by Wang (2009)"
    extends ParameterizedModels.CO2_Zeolite5A_Wang(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_Modelica_Gas (
        redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2),
      final avoid_events=true);

  end CO2_Zeolite5A_Wang;

  model CO2_Zeolite13X_Dantas
    "CO2 / Zeolite 13X, published by Dantas (2011)"
    extends ParameterizedModels.CO2_Zeolite13X_Dantas(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_Modelica_Gas (
        redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2),
      final avoid_events=true);

  end CO2_Zeolite13X_Dantas;

  model EtOH_Silicagel_LambertEtAl
    "EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
    extends ParameterizedModels.EtOH_Silicagel_LambertEtAl(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
        MediaModels.SingleMediaModel_Surface_Modelica_Gas (
          redeclare final package Medium =
            Modelica.Media.IdealGases.SingleGases.C2H5OH),
      final avoid_events=true);

  end EtOH_Silicagel_LambertEtAl;

  model H2O_Silicagel_LambertEtAl
    "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
    extends ParameterizedModels.H2O_Silicagel_LambertEtAl(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
        MediaModels.SingleMediaModel_Surface_Modelica_Gas (
          redeclare final package Medium =
            Modelica.Media.IdealGases.SingleGases.H2O),
      final avoid_events=true);

  end H2O_Silicagel_LambertEtAl;

  model H2O_Zeolite5A_Wang
    "H2O / Zeolite 5A, published by Wang (2009)"
    extends ParameterizedModels.H2O_Zeolite5A_Wang(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
        MediaModels.SingleMediaModel_Surface_Modelica_Gas (
          redeclare final package Medium =
            Modelica.Media.IdealGases.SingleGases.H2O),
      final avoid_events=true);

  end H2O_Zeolite5A_Wang;

  model N2_ActivatedCarbon_Dantas
    "N2 / Activated Carbon, published by Dantas (2011)"
    extends ParameterizedModels.N2_ActivatedCarbon_Dantas(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
        MediaModels.SingleMediaModel_Surface_Modelica_Gas (
          redeclare final package Medium =
            Modelica.Media.IdealGases.SingleGases.N2),
      final avoid_events=true);

  end N2_ActivatedCarbon_Dantas;

  model N2_Zeolite13X_Dantas
    "N2 / Zeolite 13X, published by Dantas (2011)"
    extends ParameterizedModels.N2_Zeolite13X_Dantas(
      final use_SpecVolumeAdsorpt=false,
      type_SpecEnthalpySorptive=
        Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
      final type_Media=Internals.Types.MediaModel.Modelica_IG,
      redeclare final model MediaModel =
        MediaModels.SingleMediaModel_Surface_Modelica_Gas (
          redeclare final package Medium =
            Modelica.Media.IdealGases.SingleGases.N2),
      final avoid_events=true);

  end N2_Zeolite13X_Dantas;

  package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;

    model test_CO2_ActivatedCarbon_Dantas
      "Test model for working pair CO2 / Activated Carbon, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_ActivatedCarbon_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_ActivatedCarbon_Dantas;

    model test_CO2_Zeolite5A_Wang
      "Test model for working pair CO2 / Zeolite 5A, published by Wang (2009)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_Zeolite5A_Wang,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_Zeolite5A_Wang;

    model test_CO2_Zeolite13X_Dantas
      "Test model for working pair CO2 / Zeolite 13X, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_Zeolite13X_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_Zeolite13X_Dantas;

    model test_EtOH_Silicagel_LambertEtAl
      "Test model for working pair EtOH / Silicagel, measured by Lambrecht et al.
   (1931) and fitted by Postweiler (2020)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          EtOH_Silicagel_LambertEtAl,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=15));
    end test_EtOH_Silicagel_LambertEtAl;

    model test_H2O_Silicagel_LambertEtAl
      "Test model for working pair H2O / Silicagel, measured by Lambrecht et al.
   (1931) and fitted by Postweiler (2020)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          H2O_Silicagel_LambertEtAl,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=15));
    end test_H2O_Silicagel_LambertEtAl;

    model test_H2O_Zeolite5A_Wang
      "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          H2O_Zeolite5A_Wang,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=20));
    end test_H2O_Zeolite5A_Wang;

    model test_N2_ActivatedCarbon_Dantas
      "Test model for working pair N2 / Activated Carbon, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          N2_ActivatedCarbon_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_N2_ActivatedCarbon_Dantas;

    model test_N2_Zeolite13X_Dantas
      "Test model for working pair N2 / Zeolite 13X, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          N2_Zeolite13X_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=0.5));
    end test_N2_Zeolite13X_Dantas;
  end Tester;
end Modelica_Gas;

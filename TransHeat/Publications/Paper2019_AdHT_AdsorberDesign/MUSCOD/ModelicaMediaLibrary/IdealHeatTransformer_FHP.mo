within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.MUSCOD.ModelicaMediaLibrary;
model IdealHeatTransformer_FHP
  "Ideal, one-bed adsorption heat transformer models used to optimize the 
  flex-hand Pareto Frontier and based on the Modelica.Media library"
  extends BasesClasses.partialIdealHeatTransformer_FHP(
    final h_evp_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
        Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
    final h_evp_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
        Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
    final h_cond_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
        Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
    final h_cond_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
        Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
    final p_evp=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_medium),
    final p_cond=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_low),
    redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary evaporator(
        redeclare final package Medium = Modelica.Media.Water.StandardWater),
    redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary condenser(
        redeclare final package Medium = Modelica.Media.Water.StandardWater),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberOutlet(redeclare final package Medium =
          Modelica.Media.Water.WaterIF97_R1pT),
    redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
      adsorberInlet(redeclare final package Medium =
          Modelica.Media.Water.WaterIF97_R1pT),
    redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
      sensor_m_flow_cond(redeclare final package Medium =
          Modelica.Media.Water.StandardWater),
    redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
      sensor_m_flow_evap(redeclare final package Medium =
          Modelica.Media.Water.StandardWater),
    redeclare
      Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_SpecificEnthalpy
      sensor_specificEnthalpy_cond(redeclare final package Medium =
          Modelica.Media.Water.StandardWater),
    redeclare Components.ClosedAdsorbers.ModelicaMediaLibrary.ClosedAdsorber
      adsorberBed(
      redeclare final model WorkingPair =
          TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
          (type_isotherm=Internals.Types.Isotherm.Inverse),
      redeclare final package Medium_VLE = Modelica.Media.Water.WaterIF97_R1pT,
      redeclare final package Medium_Liquid =
          Modelica.Media.Water.ConstantPropertyLiquidWater,
      redeclare final model Solid =
          Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Aluminium));

end IdealHeatTransformer_FHP;

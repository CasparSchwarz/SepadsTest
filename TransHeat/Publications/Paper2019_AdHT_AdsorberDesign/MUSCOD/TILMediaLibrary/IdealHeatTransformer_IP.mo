within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.MUSCOD.TILMediaLibrary;
model IdealHeatTransformer_IP
  "Ideal, one-bed adsorption heat transformer models used to optimize ideal 
  Pareto Frontiers and based on the TILMedia library"
  extends BasesClasses.partialIdealHeatTransformer_IP(
    final h_evp_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
          T_medium, vleFluidType=Medium_VLE),
    final h_evp_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
          T_medium, vleFluidType=Medium_VLE),
    final h_cond_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
          T_low, vleFluidType=Medium_VLE),
    final h_cond_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
          T_low, vleFluidType=Medium_VLE),
    final p_evp=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
          T_medium, vleFluidType=Medium_VLE),
    final p_cond=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
          T_low, vleFluidType=Medium_VLE),
    redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      evaporator,
    redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      condenser,
    redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
      adsorberOutlet,
    redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
      adsorberInlet,
    redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
      sensor_m_flow_cond,
    redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
      sensor_m_flow_evap,
    redeclare
      Components.Sensors.Fluid.TILMediaLibrary.VLE_SpecificEnthalpy
      sensor_specificEnthalpy_cond,
    redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber
      adsorberBed(
      redeclare final model WorkingPair =
          TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE.H2O_AQSOAZ02_Goldsworthy
          (type_isotherm=Internals.Types.Isotherm.Inverse)));

  //
  // Definition of parameters describing the medium
  //
  final parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

end IdealHeatTransformer_IP;

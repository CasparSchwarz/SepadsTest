within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Validation.TIL_VLE;
model WaterEthanol_NRTLAspen
  "Compares VLE of water/ethanol mixture calculated using NRTL approach with
   RefProp VLE data"
  extends TIL_VLE.WaterEthanol_Ideal(
    redeclare final model ActivityModel =
      NRTL.ParametrizedModels.AspenApproach_WaterEthanol);

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end WaterEthanol_NRTLAspen;

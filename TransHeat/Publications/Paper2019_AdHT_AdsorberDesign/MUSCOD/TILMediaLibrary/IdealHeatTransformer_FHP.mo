within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.MUSCOD.TILMediaLibrary;
model IdealHeatTransformer_FHP
  "Ideal, one-bed adsorption heat transformer models used to optimize the 
  flex-hand Pareto Frontier and based on the Modelica.Media library"
  extends BasesClasses.PartialIdealHeatTransformer_FHP(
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
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
end IdealHeatTransformer_FHP;

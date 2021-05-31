within TransHeat.Applications.BasesClasses;
partial model PartialTwoBedSystem_N2_TILMediaLibrary "Base model for all two-bed adsorption systems based on binary component
  adsorption and the TILMedia library"
  extends PartialTwoBedSystem_N2(
    redeclare replaceable model WorkingPair =
      Media.WorkingPair.MultiComponent.TIL_VLE.H2O_EtOH_Silicagel_LambertEtAl_MultiSips
        (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
         calculate_caloric_properties=true,
         type_SpecEnthalpySorptive=
           TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE,
         type_SpecHeatCapacityAdsorpt=
           TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq,
         use_SpecVolumeAdsorpt=true,
         use_singleAdsorptionEnthalpy=false,
         use_du_avgi_dxj=true,
         use_du_avgi_dxj_diag=false,
         no_integral=25,
         dx_adsorpt=1e-6),
    redeclare
      Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary.EvaporatorCondenser_BinaryMixture_GE
      condenser(
        final M=M_VLE,
        final VLE_Medium_comp1=Medium_VLE_comp1,
        final VLE_Medium_comp2=Medium_VLE_comp2,
        final Liquid_Medium=Medium_cond_Liquid,
        redeclare final model WallMaterial = Solid_cond,
      redeclare final model CasingMaterial = CasingMaterial_cond,
        redeclare final model ActivityModel = ActivityModel,
        final pInitial_VLE=pInitial_cond_VLE,
        final TInitial_VLE=TInitial_cond_VLE,
        final v_mInitial_VLE=v_mInitial_cond_VLE,
        final u_mInitial_VLE=u_mInitial_cond_VLE,
        final z_iInitial_VLE=z_iInitial_cond_VLE,
        final K_start=K_cond_start,
        final q_start=q_cond_start,
        nPorts_Vapor_comp1=2,
        nPorts_Vapor_comp2=2),
    redeclare
      Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary.EvaporatorCondenser_BinaryMixture_GE
      evaporator(
        final M=M_VLE,
        final VLE_Medium_comp1=Medium_VLE_comp1,
        final VLE_Medium_comp2=Medium_VLE_comp2,
        final Liquid_Medium=Medium_evap_Liquid,
        redeclare final model WallMaterial = Solid_evap,
      redeclare final model CasingMaterial = CasingMaterial_evap,
        redeclare final model ActivityModel = ActivityModel,
        final pInitial_VLE=pInitial_evap_VLE,
        final TInitial_VLE=TInitial_evap_VLE,
        final v_mInitial_VLE=v_mInitial_evap_VLE,
        final u_mInitial_VLE=u_mInitial_evap_VLE,
        final z_iInitial_VLE=z_iInitial_evap_VLE,
        final K_start=K_evap_start,
        final q_start=q_evap_start,
        nPorts_Vapor_comp1=2,
        nPorts_Vapor_comp2=2),
    redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber_N2
      adsorberBedOne(
        final is_activelyCloseable=is_activelyCloseable,
        final is_flapValve=is_flapValve,
        final is_individualFlapValve=is_individualFlapValve,
        redeclare final model MassTransfer_evaporator_comp1 =
            MassTransfer_evaporator_comp1,
        redeclare final model MassTransfer_evaporator_comp2 =
            MassTransfer_evaporator_comp2,
        redeclare final model MassTransfer_condenser_comp1 =
            MassTransfer_condenser_comp1,
        redeclare final model MassTransfer_condenser_comp2 =
            MassTransfer_condenser_comp2,
        final xInitial_Wpair=xInitial_Wpair_ads1,
        final m_flowInitial_VLE=m_flowInitial_VLE,
        final pStart_WPair=pStart_WPair,
        final Medium_VLE_comp1=Medium_VLE_comp1,
        final Medium_VLE_comp2=Medium_VLE_comp2,
        final Medium_Liquid=Medium_ads_Liquid,
        redeclare final model Solid = Solid_ads,
      redeclare final model SolidCasing = CasingMaterial_ads),
    redeclare
      Components.Valves.GenericMediaLibrary.Valve_constantFillingLevel
      returnValve,
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      evaporator_in(final liquidType=Medium_evap_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      condenser_in(final liquidType=Medium_cond_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      adsorberBedOne_in(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      adsorberBedOne_out(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      evaporator_out(final liquidType=Medium_evap_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      condenser_out(final liquidType=Medium_cond_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      adsorberBedTwo_in(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      adsorberBedTwo_out(final liquidType=Medium_ads_Liquid),
    redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber_N2
      adsorberBedTwo(
        final is_activelyCloseable=is_activelyCloseable,
        final is_flapValve=is_flapValve,
        final is_individualFlapValve=is_individualFlapValve,
        redeclare final model MassTransfer_evaporator_comp1 =
            MassTransfer_evaporator_comp1,
        redeclare final model MassTransfer_evaporator_comp2 =
            MassTransfer_evaporator_comp2,
        redeclare final model MassTransfer_condenser_comp1 =
            MassTransfer_condenser_comp1,
        redeclare final model MassTransfer_condenser_comp2 =
            MassTransfer_condenser_comp2,
        final xInitial_Wpair=xInitial_Wpair_ads2,
        final m_flowInitial_VLE=m_flowInitial_VLE,
        final pStart_WPair=pStart_WPair,
        final Medium_VLE_comp1=Medium_VLE_comp1,
        final Medium_VLE_comp2=Medium_VLE_comp2,
        final Medium_Liquid=Medium_ads_Liquid,
        redeclare final model Solid = Solid_ads,
      redeclare final model SolidCasing = CasingMaterial_ads));

  //
  // Definition of parameters describing the medium
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE_comp1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE medium: Component 1"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE_comp2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE medium: Component 2"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_evap_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_cond_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_ads_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_evap =
    TILMedia.SolidTypes.TILMedia_Copper
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_cond =
    TILMedia.SolidTypes.TILMedia_Copper
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_ads =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model CasingMaterial_evap =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media of casing"
    annotation (Dialog(tab = "Media", group = "Media Model",
                enable = use_casing_evap),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model CasingMaterial_cond =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media of casing"
    annotation (Dialog(tab = "Media", group = "Media Model",
                enable = use_casing_cond),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model CasingMaterial_ads =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media of casing"
    annotation (Dialog(tab = "Media", group = "Media Model",
                enable = use_casing_ads),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

equation
  //
  // Connection of fluid ports
  //
  connect(evaporator.vaporPorts_comp1[1], adsorberBedOne.VLE_evaporator[1])
     annotation (Line(
       points={{-7.2,-60},{-60,-60},{-60,-20}},
       color={0,140,72},
       thickness=1));
  connect(evaporator.vaporPorts_comp2[1], adsorberBedOne.VLE_evaporator[2])
     annotation (Line(
       points={{7.68,-60},{-60,-60},{-60,-20}},
       color={0,140,72},
       thickness=1));
  connect(condenser.vaporPorts_comp1[1], adsorberBedOne.VLE_condenser[1])
     annotation (Line(
       points={{-7.2,60},{-60,60},{-60,20}},
       color={0,140,72},
       thickness=1));
  connect(condenser.vaporPorts_comp2[1], adsorberBedOne.VLE_condenser[2])
     annotation (Line(
       points={{7.68,60},{-60,60},{-60,20}},
       color={0,140,72},
       thickness=1));

  connect(evaporator.vaporPorts_comp1[2], adsorberBedTwo.VLE_evaporator[1])
     annotation (Line(
       points={{-7.2,-60},{60,-60},{60,-20}},
       color={0,140,72},
       thickness=1));
  connect(evaporator.vaporPorts_comp2[2], adsorberBedTwo.VLE_evaporator[2])
     annotation (Line(
       points={{7.68,-60},{60,-60},{60,-20}},
       color={0,140,72},
       thickness=1));
  connect(condenser.vaporPorts_comp1[2], adsorberBedTwo.VLE_condenser[1])
     annotation (Line(
       points={{-7.2,60},{60,60},{60,20}},
       color={0,140,72},
       thickness=1));
  connect(condenser.vaporPorts_comp2[2], adsorberBedTwo.VLE_condenser[2])
     annotation (Line(
       points={{7.68,60},{60,60},{60,20}},
       color={0,140,72},
       thickness=1));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 27, 2021, by Mirko Engelpracht:<br/>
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
end PartialTwoBedSystem_N2_TILMediaLibrary;

within TransHeat.Components.ClosedAdsorbers.TILMediaLibrary;
model ClosedAdsorber_N2
  "Closed adsorber model describing binary component adsorption and based on the 
   TILMedia library"
  extends BaseClasses.PartialAdsorber_N2(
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
    redeclare Connectors.TILMediaLibrary.LiquidPort_a liquid_a(final
        liquidType=Medium_Liquid),
    redeclare Connectors.TILMediaLibrary.LiquidPort_b liquid_b(final
        liquidType=Medium_Liquid),
    redeclare HeatExchangers.Liquid.TILMediaLibrary.LiquidHeatExchanger
      liquidHeatExchanger(final liquidType=Medium_Liquid, redeclare final model
        WallMaterial = Solid),
    redeclare
      Fittings.SplitterJunctions.TILMediaLibrary.VLESplitterJunction
      splitterJunction_evaporator(final vleFluidType=Medium_VLE),
    redeclare
      Fittings.SplitterJunctions.TILMediaLibrary.VLESplitterJunction
      splitterJunction_condenser(final vleFluidType=Medium_VLE),
    redeclare Connectors.TILMediaLibrary.VLEPort_a VLE_condenser(final
        vleFluidType=Medium_VLE),
    redeclare Connectors.TILMediaLibrary.VLEPort_a VLE_evaporator(final
        vleFluidType=Medium_VLE),
    redeclare MassTransfers.TILMediaLibrary.MassTransfer_Superposition_VLE_dx
      massTransfer_cond_to_WPair(
      each propertiesPosition=TransHeat.Internals.Types.PositionProperties.PortB,
      redeclare each final model MassTransfer_comp1_dx =
          MassTransfer_condenser_comp1,
      redeclare each final model MassTransfer_comp2_dx =
          MassTransfer_condenser_comp2,
      redeclare each final model WorkingPair = WorkingPair,
      each final vleFluidType_comp1=Medium_VLE_comp1,
      each final vleFluidType_comp2=Medium_VLE_comp2,
      final T_B_theoEqu=WPairCell.T,
      final x_B_act=WPairCell.x),
    redeclare MassTransfers.TILMediaLibrary.MassTransfer_Superposition_VLE_dx
      massTransfer_evap_to_WPair(
      each propertiesPosition=TransHeat.Internals.Types.PositionProperties.PortA,
      redeclare each final model MassTransfer_comp1_dx =
          MassTransfer_evaporator_comp1,
      redeclare each final model MassTransfer_comp2_dx =
          MassTransfer_evaporator_comp2,
      redeclare each final model WorkingPair = WorkingPair,
      each final vleFluidType_comp1=Medium_VLE_comp1,
      each final vleFluidType_comp2=Medium_VLE_comp2,
      final T_B_theoEqu=WPairCell.T,
      final x_B_act=WPairCell.x),
    redeclare Cells.TILMediaLibrary.MultiVLEWPairCell_N2 WPairCell(
      redeclare each final model MultiWPair = WorkingPair,
      each final xInitial=xInitial_Wpair,
      each final m_flowInitial=m_flowInitial_VLE,
      each final pStart=pStart_WPair,
      each final Medium_1=Medium_VLE_comp1,
      each final Medium_2=Medium_VLE_comp2),
    heatTransfer_CasingPhaseSeperator(final n_B=no_cells_sorbent),
    redeclare Cells.TILMediaLibrary.WallCell casing(redeclare final model
        WallMaterial = SolidCasing));

  //
  // Definition of parameters describing the medium
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE_comp1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media: Component 1"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE_comp2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media: Component 2"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model SolidCasing =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media of casing"
    annotation (Dialog(tab = "Media", group = "Media Model",
                enable = use_casing),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

protected
  final parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components_VLE]
    Medium_VLE = {Medium_VLE_comp1, Medium_VLE_comp2}
    "VLE types of components"
    annotation (HideResult=true);

  //
  // Definition of variables
  //
public
  SummaryRecords.BinaryAdsorptionAdsorber summary(
    final p_adsorpt_total_avg=sum(summary.p_adsorpt_avg),
    final p_adsorpt_avg={sum(WPairCell.p[i])/no_cells_sorbent for i in 1:2},
    final T_adsorpt_avg=sum(WPairCell.T)/no_cells_sorbent,
    final x_adsorpt_total_avg=sum(summary.x_adsorpt_avg),
    final x_adsorpt_avg={sum(WPairCell.x[i])/no_cells_sorbent for i in 1:2},
    final mass_i=summary.x_adsorpt_avg.*m_sorbent,
    final p_liq_inlet=liquidHeatExchanger.stateProperties_portA.p,
    final p_liq_outlet=liquidHeatExchanger.stateProperties_portB.p,
    final p_liq_avg=sum(liquidHeatExchanger.liquidCellls.liquid_pT.p)/
        no_cells_liquid,
    final T_liq_inlet=liquidHeatExchanger.stateProperties_portA.T,
    final T_liq_outlet=liquidHeatExchanger.stateProperties_portB.T,
    final T_liq_avg=sum(liquidHeatExchanger.liquidCellls.liquid_pT.T)/
        no_cells_liquid,
    final T_wall_avg=sum(liquidHeatExchanger.wallCells.T)/no_cells_wall,
    final m_flow_total_evapTwpair=sum(summary.m_flow_evapTwpair),
    final m_flow_evapTwpair={sum(WPairCell.port_b[i].m_flow) for i in 1:2},
    final m_flow_total_wpairTcond=sum(summary.m_flow_wpairTcond),
    final m_flow_wpairTcond={sum(WPairCell.port_a[i].m_flow) for i in 1:2},
    final m_flow_liq_inlet=liquidHeatExchanger.m_flow_A,
    final m_flow_liq_outlet=liquidHeatExchanger.m_flow_B,
    final Q_flow_wallTwpair=sum(WPairCell.heatPort_a.Q_flow),
    final DH_liquid=liquidHeatExchanger.DH_flow)
    "Record containing most relevant variables of closed adsorber"
    annotation (Placement(transformation(extent={{60,-100},{100,-60}})));

equation
  //
  // Connection of fluid ports
  //
  connect(massTransfer_evap_to_WPair.port_b, WPairCell.port_b) annotation (Line(
      points={{0,-40},{0,-10.4}},
      color={0,140,72},
      thickness=1));
  connect(WPairCell.port_a, massTransfer_cond_to_WPair.port_b) annotation (Line(
      points={{0,14},{0,40}},
      color={0,140,72},
      thickness=1));
  connect(heatTransfer_CasingPhaseSeperator.heatPort_b, WPairCell.heatPort_b)
    annotation (Line(
      points={{-50,0},{-12,0}},
      color={238,46,47},
      thickness=1));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 19, 2021, by Mirko Engelpracht:<br/>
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
end ClosedAdsorber_N2;

within TransHeat.Publications.Paper2021_AC_BinaryMixture.BasesClasses;
partial model partialAdsorptionChiller_N2
  "Base model for all two-bed adsorption chillers based on binary-component adsorption"
  extends partialAdsorptionChiller(redeclare
      Applications.AdsorptionChiller.TILMediaLibrary.TwoBedAdsorptionChiller_N2
      adsorptionChiller(
      final no_components_VLE=2,
      final no_components_liquid_evap=1,
      final no_components_liquid_cond=1,
      final no_components_liquid_ads=1,
      redeclare final model WorkingPair =
          TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE.H2O_EtOH_Silicagel_LambertEtAl_MultiSips
          (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE,
          type_SpecHeatCapacityAdsorpt=TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq,
          use_SpecVolumeAdsorpt=true,
          use_singleAdsorptionEnthalpy=false,
          use_du_avgi_dxj=true,
          use_du_avgi_dxj_diag=false,
          no_integral=25,
          dx_adsorpt=1e-6),
      final is_individualFlapValve=false,
      redeclare final model MassTransfer_evaporator_comp1 =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
          (
          m_sorbent=m_sorbent,
          r_sorbent=0.00045,
          D=D_ads_comp1),
      redeclare final model MassTransfer_evaporator_comp2 =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
          (
          m_sorbent=m_sorbent,
          r_sorbent=0.00045,
          D=D_ads_comp2),
      redeclare final model MassTransfer_condenser_comp1 =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
          (
          m_sorbent=m_sorbent,
          r_sorbent=0.00045,
          D=D_des_comp1),
      redeclare final model MassTransfer_condenser_comp2 =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
          (
          m_sorbent=m_sorbent,
          r_sorbent=0.00045,
          D=D_des_comp2),
      final M_VLE={0.01801528,0.04607},
      redeclare final model ActivityModel =
          TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol,
      TInitial_evap_VLE=T_low_start,
      TInitial_cond_VLE=T_med_start,
      redeclare final TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE_comp1,
      redeclare final TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE_comp2,
      redeclare final TILMedia.LiquidTypes.TILMedia_Propylenglykol_40
        Medium_evap_Liquid,
      redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_cond_Liquid,
      redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_ads_Liquid,
      redeclare final model Solid_evap = TILMedia.SolidTypes.TILMedia_Copper,
      redeclare final model Solid_cond = TILMedia.SolidTypes.TILMedia_Copper,
      redeclare final model Solid_ads = TILMedia.SolidTypes.TILMedia_Aluminum));

  //
  // Definition of variables
  //
  Real aux = adsorptionChiller.summary.evaporator.DH_liquid * COP_min
    "Auxillary variable to see COP_min in MoBA MUSCOD";

  Real Q_E_SCP_sor(unit="J/kg", start=0, fixed=true)
    "Integrated heat flow of evaporator for SCP_sor";
  Real Q_E_SCP_sor_ads(unit="J/kg", start=0, fixed=true)
    "Integrated heat flow of evaporator for SCP_sor_ads";
  Real Q_E_SCP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
    "Integrated heat flow of evaporator for SCP_sor_ads_evp_cond";

equation
  //
  // Calculation of energies
  //
  der(Q_E_SCP_sor) = adsorptionChiller.summary.evaporator.DH_liquid/
    (2*m_sorbent);
  der(Q_E_SCP_sor_ads) = adsorptionChiller.summary.evaporator.DH_liquid/
    (2*m_sorbent +
    adsorptionChiller.summary.mass_hx_ads);
  der(Q_E_SCP_sor_ads_evp_cond) = adsorptionChiller.summary.evaporator.DH_liquid/
    (2*m_sorbent +
    adsorptionChiller.summary.mass_hx_ads +
    adsorptionChiller.summary.mass_hx_evap +
    adsorptionChiller.summary.mass_hx_cond);

  //
  // Connections
  //
  connect(evaporatorInlet.port, adsorptionChiller.evaporator_in) annotation (
      Line(
      points={{-60,-40},{-40,-40},{-40,-21},{-30,-21}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionChiller.evaporator_out, evaporatorOutlet.port) annotation (
      Line(
      points={{30,-21},{40,-21},{40,-40},{60,-40}},
      color={28,108,200},
      thickness=1));
  connect(condenserInlet.port, adsorptionChiller.condenser_in) annotation (Line(
      points={{-60,40},{-40,40},{-40,21},{-30,21}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionChiller.condenser_out, condenserOutlet.port) annotation (
      Line(
      points={{30,21},{34,21},{34,22},{40,22},{40,40},{60,40}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed1.port, adsorptionChiller.adsorberBedOne_in)
    annotation (Line(
      points={{-60,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionChiller.adsorberBedOne_out, adsorberOutlet_bed1.port)
    annotation (Line(
      points={{-30,4.2},{-40,4.2},{-40,10},{-60,10}},
      color={28,108,200},
      thickness=1));
  connect(adsorberInlet_bed2.port, adsorptionChiller.adsorberBedTwo_in)
    annotation (Line(
      points={{60,-10},{40,-10},{40,-3},{30,-3}},
      color={28,108,200},
      thickness=1));
  connect(adsorptionChiller.adsorberBedTwo_out, adsorberOutlet_bed2.port)
    annotation (Line(
      points={{30,4.8},{34,4.8},{34,4},{40,4},{40,10},{60,10}},
      color={28,108,200},
      thickness=1));
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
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
end partialAdsorptionChiller_N2;

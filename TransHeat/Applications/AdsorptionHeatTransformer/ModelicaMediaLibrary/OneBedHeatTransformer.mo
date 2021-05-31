within TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary;
model OneBedHeatTransformer
  "One-bed adsorption chiller model based on the Modelica.Media library"
  extends BasesClasses.PartialOneBedSystem_N1_ModelicaMediaLibrary(
    final is_activelyCloseable = true,
    final is_flapValve = false);

  //
  // Definition of variables
  //
  SummaryRecords.OneBedSystem_N1 summary(
    final evaporator=evaporator.summary,
    final condenser=condenser.summary,
    final adsorber=adsorberBedOne.summary,
    final mass_sorbent=m_sorbent,
    final mass_hx_ads=sum(adsorberBedOne.liquidHeatExchanger.wallCells.mass),
    final mass_hx_evap=sum(evaporator.heatExchangerTubes.wallCells.mass),
    final mass_hx_cond=sum(condenser.heatExchangerTubes.wallCells.mass),
    final Q_flow_ads1_input=if avoid_events then
      (if noEvent(summary.adsorber.DH_liquid > 0 and statusValveCondenser_adsorberBedOne > 0.5)
       then summary.adsorber.DH_liquid else 0)
      else
      (if summary.adsorber.DH_liquid > 0 and statusValveCondenser_adsorberBedOne > 0.5
       then summary.adsorber.DH_liquid else 0),
    final Q_flow_ads1_output=if avoid_events then
      (if noEvent(summary.adsorber.DH_liquid < 0 and statusValveEvaporator_adsorberBedOne > 0.5)
       then summary.adsorber.DH_liquid else 0)
      else
      (if summary.adsorber.DH_liquid < 0 and statusValveEvaporator_adsorberBedOne > 0.5
       then summary.adsorber.DH_liquid else 0),
    final COP=
      max(0,-summary.Q_A_ads1_output/(summary.Q_A_ads1_input + summary.Q_E +
          Modelica.Constants.small)),
    final SP_sor=
      max(0,-summary.Q_A_ads1_output/(time*summary.mass_sorbent+Modelica.Constants.small)),
    final SH_sor_ads=max(0,-summary.Q_A_ads1_output/
      (time*(summary.mass_sorbent+summary.mass_hx_ads)+Modelica.Constants.small)),
    final SP_sor_ads_evp_cond=max(0,-summary.Q_A_ads1_output/
      (time*(summary.mass_sorbent+summary.mass_hx_ads+summary.mass_hx_evap+
       summary.mass_hx_cond)+Modelica.Constants.small)))
    "Record summarizing most important variables of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-20,100},{20,140}})));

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
end OneBedHeatTransformer;

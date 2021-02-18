within TransHeat.Applications.BasesClasses;
partial model partialTwoBedSystem_N2
  "Base model for all two-bed adsorption systems based on binary-component 
   adsorption"
  extends partialTwoBedSystem(
    no_components_VLE=2,
    redeclare replaceable Components.ClosedAdsorbers.BaseClasses.partialAdsorber_N2
      adsorberBedOne,
    redeclare replaceable Components.ClosedAdsorbers.BaseClasses.partialAdsorber_N2
      adsorberBedTwo);

  //
  // Definition of general parameters
  //
  parameter Boolean is_individualFlapValve = false
    "= false, if valve is not a flap valve for each component individually. Thus, one
    component could flow from A to B, while the other component could flow from
    B to A. Still, total pressure difference determines status of opening!"
    annotation (Dialog(tab="General",group="Valve Setup"),
                Evaluate = true,
                HideResult=true);

  //
  // Definition of parameters describing transport phenomena
  //
  replaceable model MassTransfer_evaporator_comp1 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for adsorption phase of component 1"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfers"),
                choices(choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_evaporator_comp2 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for adsorption phase of component 2"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfers"),
                choices(choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_evaporator_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_condenser_comp1 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for desorption phase of component 1"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfers"),
                choices(choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp1 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);
  replaceable model MassTransfer_condenser_comp2 =
    TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
    constrainedby
    Components.MassTransfers.TransportPhenomena.BaseClasses.partialMassTransfer_dx
    "Mass transfer model for desorption phase of component 2"
    annotation (Dialog(tab="Transport Phenomena",group="Mass Transfers"),
                choices(choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_condenser_comp2 =
            TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")),
                 Evaluate=true,
                 HideResult=true);

  //
  // Definition of parameters describing the media
  //
  parameter Modelica.SIunits.MolarMass[no_components_VLE] M_VLE=
    {0.01801528, 0.04607}
    "Molar masses of all VLE components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate = true,
                HideResult = true);

  replaceable model ActivityModel =
    Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol
    constrainedby
    Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    "Activity model"
    annotation (Dialog(tab="Media", group="VLE Model"),
                choicesAllMatching=true,
                Evaluate = true,
                HideResult = true);

  //
  // Definition of parameters describing the initialisation
  //
  parameter Modelica.SIunits.Pressure pInitial_evap_VLE = 5000
    "Initial value for pressure of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Evaporator"),
                HideResult = true);
  parameter Modelica.SIunits.Temperature TInitial_evap_VLE = 283.15
    "Initial value for temperature of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Evaporator"),
                HideResult = true);
  parameter Modelica.SIunits.MolarVolume v_mInitial_evap_VLE = 0.0001
    "Start value for molar volume of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Evaporator"),
                HideResult = true);
  parameter Modelica.SIunits.MolarInternalEnergy u_mInitial_evap_VLE = 2800
    "Start value for molar internal energy of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Evaporator"),
                HideResult = true);
  parameter Modelica.SIunits.MoleFraction[no_components_VLE-1] z_iInitial_evap_VLE=
    {0.90901}
    "Start values for overall molar composition of independent components
     of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values" - Evaporator),
                HideResult = true);

  parameter Real K_evap_start[no_components_VLE]=fill(1.5, no_components_VLE)
    "Guess values for K-values"
    annotation (Dialog(tab="Initialisation", group="Start Values - Evaporator"),
                HideResult = true);
  parameter Real q_evap_start=1e-4
    "Guess value for vaporized fraction"
    annotation (Dialog(tab="Initialisation", group="Start Values - Evaporator"),
                HideResult = true);

  parameter Modelica.SIunits.Pressure pInitial_cond_VLE = 5000
    "Initial value for pressure of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Condenser"),
                HideResult = true);
  parameter Modelica.SIunits.Temperature TInitial_cond_VLE = 303.15
    "Initial value for temperature of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Condenser"),
                HideResult = true);
  parameter Modelica.SIunits.MolarVolume v_mInitial_cond_VLE = 0.0001
    "Start value for molar volume of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Condenser"),
                HideResult = true);
  parameter Modelica.SIunits.MolarInternalEnergy u_mInitial_cond_VLE = 4750
    "Start value for molar internal energy of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values - Condenser"),
                HideResult = true);
  parameter Modelica.SIunits.MoleFraction[no_components_VLE-1] z_iInitial_cond_VLE=
    {0.90901}
    "Start values for overall molar composition of independent components
     of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values" - Condenser),
                HideResult = true);

  parameter Real K_cond_start[no_components_VLE]=fill(1.5, no_components_VLE)
    "Guess values for K-values"
    annotation (Dialog(tab="Initialisation", group="Start Values - Condenser"),
                HideResult = true);
  parameter Real q_cond_start=1e-4
    "Guess value for vaporized fraction"
    annotation (Dialog(tab="Initialisation", group="Start Values - Condenser"),
                HideResult = true);

  parameter Real[no_components_VLE] xInitial_Wpair_ads1(unit="kg/kg")=
    fill(0.05, no_components_VLE)
    "Initial value for equilibrium loading of adsorbate"
    annotation (Dialog(group = "Initial Values - Adsorber", tab = "Initialisation"),
                HideResult=true);
  parameter Real[no_components_VLE] xInitial_Wpair_ads2(unit="kg/kg")=
    fill(0.05, no_components_VLE)
    "Initial value for equilibrium loading of adsorbate"
    annotation (Dialog(group = "Initial Values - Adsorber", tab = "Initialisation"),
                HideResult=true);

  parameter Modelica.SIunits.MassFlowRate[no_components_VLE] m_flowInitial_VLE=
    fill(1e-4, no_components_VLE)
    "Start value for mass flow rate of adsorbate"
    annotation (Dialog(tab="Initialisation", group="Start Values - Adsorber"),
                HideResult = true);
  parameter Modelica.SIunits.Pressure[no_components_VLE] pStart_WPair=
    fill(100, no_components_VLE)
    "Start value for equilibrium pressure of adsorbate"
    annotation (Dialog(group = "Start Values - Adsorber", tab = "Initialisation"),
                HideResult=true);

equation
  //
  // Connections of signals
  //
  if is_activelyCloseable then
    connect(adsorberBedOne.statusValveEvaporator,statusValveEvaporator_adsorberBedOne);
    connect(adsorberBedOne.statusValveCondenser,statusValveCondenser_adsorberBedOne);

    connect(adsorberBedTwo.statusValveEvaporator,statusValveEvaporator_adsorberBedTwo);
    connect(adsorberBedTwo.statusValveCondenser,statusValveCondenser_adsorberBedTwo);
  end if;

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{-58,88},{-70,76}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,62},{-56,50}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,68},{-20,56}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{2,88},{-10,76}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,70},{22,58}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{56,86},{44,74}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,60},{48,48}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{62,-48},{50,-60}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-50},{16,-62}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,-78},{40,-90}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-78},{-18,-90}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-48},{-32,-60}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-64},{-52,-76}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-78},{-68,-90}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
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
end partialTwoBedSystem_N2;

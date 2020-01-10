within TransHeat.Components.Valves.Obsolete;
partial model PartialMassTransferExternal

  /*********************** SIM ***********************************/

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid vleFluidType=sim.vleFluidType1
    "VLE fluid type" annotation (Dialog(tab="SIM", group="SIM"), choices(
      choice=sim.vleFluidType1 "VLE fluid 1 as defined in SIM",
      choice=sim.vleFluidType2 "VLE fluid 2 as defined in SIM",
      choice=sim.vleFluidType3 "VLE fluid 3 as defined in SIM"));
protected
  outer TIL.SystemInformationManager sim "System information manager";

  /******************** Connectors *****************************/

public
  TIL.Connectors.VLEFluidPort vlePortA(
    p(final start=pStart),
    m_flow(final start=m_flowStart),
    final vleFluidType=vleFluidType) annotation (Placement(transformation(
          extent={{-102,-10},{-82,10}}, rotation=0), iconTransformation(extent={
            {-101,-10},{-81,10}})));
  TIL.Connectors.VLEFluidPort vlePortB(
    p(final start=pStart),
    m_flow(final start=-m_flowStart),
    final vleFluidType=vleFluidType) annotation (Placement(transformation(
          extent={{82,-10},{102,10}}, rotation=0), iconTransformation(extent={{82,
            -10},{102,10}})));

  /*********************** VLEFluid ***************************/

  TILMedia.VLEFluid_ph vleFluidA(
    h=noEvent(actualStream(vlePortA.h_outflow)),
    xi=noEvent(actualStream(vlePortA.xi_outflow)),
    final vleFluidType=vleFluidType,
    computeTransportProperties=true,
    p=vlePortA.p)                    annotation (Placement(transformation(
          extent={{-100,20},{-80,40}}, rotation=0)));

  TILMedia.VLEFluid_ph vleFluidB(
    h=noEvent(actualStream(vlePortB.h_outflow)),
    xi=noEvent(actualStream(vlePortB.xi_outflow)),
    final vleFluidType=vleFluidType,
    computeTransportProperties=true,
    p=vlePortB.p)                    annotation (Placement(transformation(
          extent={{80,20},{100,40}}, rotation=0)));

  /****************** Additional inner and outer objects *******************/

  Modelica.SIunits.Pressure dp "Total pressure drop";

  inner Modelica.SIunits.MassFlowRate mdotHydraulic=vlePortA.m_flow
    "Hydraulic mass flow rate";

  inner TILMedia.Internals.PropertyRecord properties=
      TILMedia.Internals.PropertyRecord(
      d=(vleFluidA.d + vleFluidB.d)/2,
      h=(vleFluidA.h + vleFluidB.h)/2,
      p=(vleFluidA.p + vleFluidA.p)/2,
      s=(vleFluidA.s + vleFluidB.s)/2,
      T=(vleFluidA.T + vleFluidB.T)/2,
      cp=(vleFluidA.cp + vleFluidB.cp)/2,
      q=(vleFluidA.q + vleFluidB.q)/2,
      transp=TILMedia.Internals.TransportPropertyRecord(
        Pr=(vleFluidA.transp.Pr + vleFluidB.transp.Pr)/2,
        lambda=(vleFluidA.transp.lambda + vleFluidA.transp.lambda)/2,
        eta=(vleFluidA.transp.eta + vleFluidB.transp.eta)/2,
        sigma=(vleFluidA.transp.sigma + vleFluidB.transp.sigma)/2),
      VLE=vleFluidA.VLE,
      VLETransp=vleFluidA.VLETransp,
      crit=vleFluidA.crit);

   parameter Boolean computeTransportProperties=false "If true, tranport propertie are calculated in the vle object";

  /****************** Start values *******************/

  parameter Modelica.SIunits.Pressure pStart=1.013e5
    annotation (Dialog(group="Start Values", tab="Start and Initialization"));

  parameter Modelica.SIunits.MassFlowRate m_flowStart=0.01
    annotation (Dialog(group="Start Values", tab="Start and Initialization"));

  /******* Parameters and connectors for active closing and flap valve*********/
  parameter Boolean openingDirection=true "true = A --> B, false = B --> A"
    annotation (Dialog(enable=isFlap, group="Valve type"), choices(choice=true
        "A --> B", choice=false "B --> A"));

equation
  vlePortA.m_flow + vlePortB.m_flow = 0;
  vlePortA.xi_outflow = inStream(vlePortB.xi_outflow);
  vlePortB.xi_outflow = inStream(vlePortA.xi_outflow);

  vlePortA.h_outflow = inStream(vlePortB.h_outflow);
  vlePortB.h_outflow = inStream(vlePortA.h_outflow);

  dp = vlePortA.p - vlePortB.p;

  // no limiter used
  vlePortA.h_limit = -1e6;
  vlePortB.h_limit = -1e6;

  annotation (
    Icon(coordinateSystem(extent={{-100,-60},{100,60}})),
    Diagram(coordinateSystem(extent={{-100,-60},{100,60}})),
    Documentation(info="<html>
  <p>
    The mass transfer models are used to connect the adsorbent cell to an evaporator, a condenser, or a moist air cell (or any other adsorbate source or sink). 
    The mass transfer models are modeled as an isenthalpic valve with no volume. 
    Depending on the chosen Transport Phenomena, the Mass Transfer model represents diffusion in the particle and also pressure drop due to friction in pipes, connceting the adsorbent to other models.
    The partial model includes the main equations, used for all Mass Transfer models including:
    <ul>
      <li>2 vle ports</li>
      <li>Parameters and connectors to model an activly closable and a flap valve (opens only in one direction)</li>
      <li>Mass balance</li>
      <li>Energy balance</li>
    </ul>
  </p>
  <h4>Main equations</h4>
  <p>
    The mass transfer model is modelled as an isenthalpic valve with no storage volume. 
    Thus, the mass balance reads:
    <p align=\"center\"><i><code>m&#775;</code></i><sub>in</sub> = <i><code>m&#775;</code></i><sub>out</sub> </p>
    The energy balance boils down to equal specific enthalpies:
    <p align=\"center\"><i>h</i><sub>in</sub> = <i>h</i><sub>out</sub> </p>
  </p>
  <h4>References</h4>
  <p>
    For more information see:
    <ul>
    <li>Lanzerath, F.; Bau, U.; Seiler, J.; Bardow, A. Optimal design of adsorption chillers based on a validated dynamic object-oriented model. Science and Technology for the Built Environment, 2015, 21(3), 248-257. </li>
    </ul>
  </p>
  <h4>Author Information</h4>
  <p>
    <ul>
      <li>November 30, 2017, by Uwe Bau:<br>
          Tidy up implementation and enhance documentation for publication of library.<br>
      </li>
    </ul>
  </p>
</html>
"));
end PartialMassTransferExternal;

within TransHeat.Components.HeatExchangers.Recooler.ModelicaMediaLibrary;
model DryCooler
  "Model of a simple steady-state dry cooler based on the Modelica.Media library"
  extends BaseClasses.PartialDryCooler(
    final type_Media=Internals.Types.MediaModel.Modelica_IL,
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_a port_a(
      redeclare final package Medium = Medium_Liquid),
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_b port_b(
      redeclare final package Medium = Medium_Liquid));

  //
  // Definition of parameters
  //
  replaceable package Medium_Liquid =
      Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable package Medium_Air =
    Modelica.Media.Air.DryAirNasa
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Air media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of media models
  //
  Medium_Air.ThermodynamicState airProperties_inlet = Medium_Air.setState_pT(
    p = p_air,
    T = T_air_in)
    "Record describing current state properties of air at inlet";

  Medium_Liquid.ThermodynamicState liquidProperties_inlet
    "Record describing current state properties of liquid at inlet";

equation
  //
  // Calculation of fluid properties
  //
  if flowDirection == 1 then
    //
    // Flow from A to B
    //
    liquidProperties_inlet = Medium_Liquid.setState_phX(
      p = port_a.p,
      h = inStream(port_a.h_outflow),
      X = inStream(port_a.xi_outflow))
      "Record describing current state properties of liquid at inlet";

  elseif flowDirection == 2 then
    //
    // Flow from B to A
    //
    liquidProperties_inlet = Medium_Liquid.setState_phX(
      p = port_b.p,
      h = inStream(port_b.h_outflow),
      X = inStream(port_b.xi_outflow))
      "Record describing current state properties of liquid at inlet";

  else
    //
    // Actual flow direction
    //
    if avoid_events then
      if noEvent(port_a.m_flow >= 0) then
        liquidProperties_inlet = Medium_Liquid.setState_phX(
          p = port_a.p,
          h = inStream(port_a.h_outflow),
          X = inStream(port_a.xi_outflow))
          "Record describing current state properties of liquid at inlet";

      else
        liquidProperties_inlet = Medium_Liquid.setState_phX(
          p = port_b.p,
          h = inStream(port_b.h_outflow),
          X = inStream(port_b.xi_outflow))
          "Record describing current state properties of liquid at inlet";

      end if;

    else
      if port_a.m_flow >= 0 then
        liquidProperties_inlet = Medium_Liquid.setState_phX(
          p = port_a.p,
          h = inStream(port_a.h_outflow),
          X = inStream(port_a.xi_outflow))
          "Record describing current state properties of liquid at inlet";

      else
        liquidProperties_inlet = Medium_Liquid.setState_phX(
          p = port_b.p,
          h = inStream(port_b.h_outflow),
          X = inStream(port_b.xi_outflow))
          "Record describing current state properties of liquid at inlet";

      end if;

    end if;

  end if;

  T_fluid_in = Medium_Liquid.temperature(liquidProperties_inlet)
    "Inlet temperature of liquid fluid";
  cp_fluid_in = Medium_Liquid.specificHeatCapacityCp(liquidProperties_inlet)
    "Specific heat capacity of liquid fluid at inlet";
  eta_fluid_in = Medium_Liquid.dynamicViscosity(liquidProperties_inlet)
    "Dynamic viscosity of liquid fluid at inlet";

  d_air_in = Medium_Air.density(airProperties_inlet)
    "Density of air at inlet";
  cp_air_in = Medium_Air.specificHeatCapacityCp(airProperties_inlet)
    "Specific heat capacity of air at inlet";

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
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
end DryCooler;

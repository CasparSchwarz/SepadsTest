within TransHeat.Components.HeatExchangers.Recooler.TILMediaLibrary;
model DryCooler
  "Model of a simple steady-state dry cooler based on the TILMedia library"
  extends BaseClasses.PartialDryCooler(
    final type_Media=Internals.Types.MediaModel.TIL_IL,
    redeclare final Connectors.TILMediaLibrary.LiquidPort_a port_a(
      final liquidType=Medium_Liquid),
    redeclare final Connectors.TILMediaLibrary.LiquidPort_b port_b(
      final liquidType=Medium_Liquid));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.GasTypes.TILMedia_DryAir Medium_Air
    constrainedby TILMedia.GasTypes.BaseGas
    "Air media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of media models
  //
  TILMedia.Gas_pT airProperties_inlet(
    final gasType=Medium_Air,
    final computeTransportProperties=false,
    final p=p_air,
    final T=T_air_in)
    "Record describing current state properties of air at inlet";

  TILMedia.Liquid_ph liquidProperties_inlet(
    final liquidType=Medium_Liquid,
    final computeTransportProperties=true,
    final p = p_,
    final h = h_)
    "Record describing current state properties of liquid at inlet";

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_
    "Pressure passed to media model";
  Modelica.SIunits.SpecificEnthalpy h_
    "Specific enthalpy passed to media model";

equation
  //
  // Calculation of fluid properties
  //
  if flowDirection == 1 then
    //
    // Flow from A to B
    //
    p_ = port_a.p
      "Record describing current state properties of liquid at inlet";
    h_ = inStream(port_a.h_outflow)
      "Record describing current state properties of liquid at inlet";

  elseif flowDirection == 2 then
    //
    // Flow from B to A
    //
    p_ = port_b.p
      "Record describing current state properties of liquid at inlet";
    h_ = inStream(port_b.h_outflow)
      "Record describing current state properties of liquid at inlet";

  else
    //
    // Actual flow direction
    //
    if avoid_events then
      if noEvent(port_a.m_flow >= 0) then
        p_ = port_a.p
          "Record describing current state properties of liquid at inlet";
        h_ = inStream(port_a.h_outflow)
          "Record describing current state properties of liquid at inlet";

      else
        p_ = port_b.p
          "Record describing current state properties of liquid at inlet";
        h_ = inStream(port_b.h_outflow)
          "Record describing current state properties of liquid at inlet";

      end if;

    else
      if port_a.m_flow >= 0 then
        p_ = port_a.p
          "Record describing current state properties of liquid at inlet";
        h_ = inStream(port_a.h_outflow)
          "Record describing current state properties of liquid at inlet";

      else
        p_ = port_b.p
          "Record describing current state properties of liquid at inlet";
        h_ = inStream(port_b.h_outflow)
          "Record describing current state properties of liquid at inlet";

      end if;

    end if;

  end if;

  T_fluid_in = liquidProperties_inlet.T
    "Inlet temperature of liquid fluid";
  cp_fluid_in = liquidProperties_inlet.cp
    "Specific heat capacity of liquid fluid at inlet";
  eta_fluid_in = liquidProperties_inlet.transp.eta
    "Dynamic viscosity of liquid fluid at inlet";

  d_air_in = airProperties_inlet.d
    "Density of air at inlet";
  cp_air_in = airProperties_inlet.cp
    "Specific heat capacity of air at inlet";

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation, using the basic model developed by Andrej Gibelhaus in 2018.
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

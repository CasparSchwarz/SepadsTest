within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
partial model partialWorkingPair_Multi
  "Base model for all multi-component working pairs"

  //
  // Definition of inputs
  //
  input Real[no_components] x_adsorpt(unit="kg/kg")
    "Loadings in kg_adsorpt/kg_sorbent"
    annotation(Dialog(tab = "General", group = "Inputs"));
  input Modelica.SIunits.Temperature T_adsorpt
    "Temperature of adsorpt"
    annotation(Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of parameters
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General",group="General"));

  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab = "General", group = "Sorbens"));

  parameter Boolean use_pInitial = false
    "= true, if initial value for pressure is used for calculations"
    annotation(Dialog(group = "General", tab = "Initialisation"));
  parameter Modelica.SIunits.Pressure[no_components] pInitial=
    fill(5000, no_components)
    "Initial values for adsorpt pressures"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation",
      enable = use_pInitial));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components]
    vleType = fill(sim.vleFluidType1, no_components)
    "VLE types"
    annotation(Dialog(tab = "SIM", group = "SIM"));

  parameter Boolean calculate_caloric_properties=true
    "= true, if caloric properties (e.g. u_adsorpt, h_adsorpt, ...) are calculated"
    annotation (Dialog(tab="Advanced", group="General"));
  parameter Internals.Types.Isotherm type_isotherm=
    Internals.Types.Isotherm.Classical
    "Form of isotherm"
    annotation (Dialog(tab="Advanced", group="General"));

  parameter Boolean use_state_pT = false
    "= true, if sorptives are calculated by p and T (may be numerically difficult)"
    annotation(Dialog(tab="Advanced",group="State Selection",
               enable = calculate_caloric_properties));

  parameter Boolean use_stateLimiter = true
    "= true, if limiter is used for pressure of media object *_pT"
    annotation(Dialog(group = "Numerics", tab = "Advanced",
      enable = use_state_pT and calculate_caloric_properties));

  parameter Internals.Types.AdsorptionEnthalpy type_AdsorptionEnthalpy=
    Internals.Types.AdsorptionEnthalpy.Bonding
    "Calculation approach for adsorption enthalpy"
    annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
               enable=calculate_caloric_properties));
  parameter Real dT(unit="1") = 0.01
    "Infinitesimale change of temperature for calculation of adsorption enthalpy
    with Clausius-Clapeyron approach: (1-dT)*T_adsorpt and (1+dT)*T_adsorpt"
    annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
      enable = (type_AdsorptionEnthalpy==
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron)
      and calculate_caloric_properties));

  parameter Modelica.SIunits.Pressure[no_components] p_min=
    fill(10, no_components)
    "Minimal pressures used as state variable for *_pT media models"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_state_pT and calculate_caloric_properties and use_stateLimiter));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of media models
  //
public
  TILMedia.VLEFluid_pT[no_components] sorptive(
    final vleFluidType=vleType,
    each final computeTransportProperties=false,
    each final computeSurfaceTension=false,
    each final computeVLEAdditionalProperties=true,
    final p= if use_stateLimiter then noEvent(max(p_min, p_adsorpt))
      else p_adsorpt,
    each final T=T_adsorpt) if
    use_state_pT and calculate_caloric_properties
    "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  TILMedia.VLEFluid_dT[no_components] adsorpt(
    final vleFluidType=vleType,
    each final computeTransportProperties=false,
    each final interpolateTransportProperties=true,
    each final computeSurfaceTension=false,
    each final computeVLEAdditionalProperties=true,
    final d=adsorpt.VLE.d_l,
    each final T=T_adsorpt)
    "Fluid properties of adsorpt"
    annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnthalpy[no_components] h_adsorpt
    "Specific enthalpies of adsorpts";

  Modelica.SIunits.SpecificEnthalpy[no_components] dh_bond
    "Bonding enthalpies of adsorpts";
  Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
    "Adsorption enthalpies of adsorpts";

  final Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
    Modelica.Constants.R./adsorpt.M
    "Specific gas constants of adsorpts";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure[no_components] p_adsorpt(
    start=fill(50, no_components))
    "Pressures of adsorpts"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));
  output Modelica.SIunits.SpecificInternalEnergy[no_components] u_adsorpt
    "Internal energies of adsorpts"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));
  output Real[no_components] dudT_x(unit="J/(kg.K)")
    "Partial derivatives of u_adsorbat wrt T at constant x_adsorpt"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));

  //
  // Definition of internal variables
  //
protected
    Modelica.Blocks.Interfaces.RealInput[no_components] cp_l_adsorpt_dlT(
      final unit="J/(kg.K)")= adsorpt.VLEAdditional.cp_l if not use_state_pT
      or not calculate_caloric_properties
      "Liquid specific heat capacities of adsorpts calculated by state dlT";
    Modelica.Blocks.Interfaces.RealInput[no_components] cp_l_adsorpt_pT(
      final unit="J/(kg.K)")= sorptive.VLEAdditional.cp_l if use_state_pT and
      calculate_caloric_properties
      "Liquid specific heat capacities of adsorpts calculated by state pT";
    Modelica.Blocks.Interfaces.RealOutput[no_components] cp_l_adsorpt(
      final unit="J/(kg.K)")
      "Liquid specific heat capacities of adsorpts depending on state-approach";

    Modelica.Blocks.Interfaces.RealInput[no_components] h_sorptive_dlT(
      final unit="J/kg")= adsorpt.VLE.h_v if not use_state_pT or not
      calculate_caloric_properties
      "Specific enthalpies of sorptivse calculated by state dlT";
    Modelica.Blocks.Interfaces.RealInput[no_components] h_sorptive_pT(
      final unit="J/kg")= sorptive.h if use_state_pT and
      calculate_caloric_properties
      "Specific enthalpies of sorptives calculated by state pT";
public
    Modelica.Blocks.Interfaces.RealOutput[no_components] h_sorptive(
      final unit="J/kg")
      "Specific enthalpies of sorptives depending on state-approach"
      annotation(Dialog(tab = "General", group = "Outputs", enable = false));

initial equation
  //
  // Check if start values are required
  //
  if use_pInitial then
    p_adsorpt = pInitial;
  end if;

equation
  //
  // Connections required for correct usesage of conditional removed variables
  //
  connect(cp_l_adsorpt,cp_l_adsorpt_dlT);
  connect(cp_l_adsorpt,cp_l_adsorpt_pT);
  connect(h_sorptive,h_sorptive_dlT);
  connect(h_sorptive,h_sorptive_pT);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid), Text(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid,
          textString="WP")}), Diagram(coordinateSystem(preserveAspectRatio=false),
        graphics={                                             Line(
          points={{0,20},{0,-20}},
          color={0,0,0},
          arrow={Arrow.Open,Arrow.Open}), Text(
          extent={{-20,10},{20,-10}},
          lineColor={0,0,0},
          textString="Equilibrium",
          origin={-10,0},
          rotation=90)}));
end partialWorkingPair_Multi;

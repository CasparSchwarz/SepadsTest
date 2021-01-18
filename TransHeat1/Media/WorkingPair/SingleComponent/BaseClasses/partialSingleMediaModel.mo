within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleMediaModel
  "Base model for all models calculating fluid properties required by 
  adsorption equilibrium models of single component adsorption"
  extends WorkingPair.BaseClasses.partialMediaModel;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.SpecificHeatCapacity cp_adsorpt_fixed = 4180
    "Constant heat capacity of adsorpt"
    annotation (Dialog(tab="Advanced",group="Adsorpt",
                enable = (type_SpecHeatCapacityAdsorpt==
                Internals.Types.SpecificHeatCapacityAdsorpt.Constant) and
                calculate_caloric_properties),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Pressure of adsorpt (i.e., equilibrium pressure)"
    annotation (Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of outputs
  //
  Modelica.Blocks.Interfaces.RealOutput h_sorptive(final unit="J/kg")
    "Specific enthalpy of sorptive: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  Modelica.Blocks.Interfaces.RealOutput v_adsorpt(final unit="m3/kg")
    "Specific volume of adsorpt: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  Modelica.Blocks.Interfaces.RealOutput cp_adsorpt(final unit="J/(kg.K)")
    "Specific heat capacity of adsorpt: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput h_sorptive_dummy(final unit="J/kg")=
    -1 if not calculate_caloric_properties
    "Specific enthalpy of sorptive: Dummy value if caloric properties are not
     required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_dummy(final unit="J/(kg.K)")=
    -1 if not calculate_caloric_properties
    "Specific heat capacity of sorptive: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput cp_adsorpt_constant(final unit="J/(kg.K)")=
    cp_adsorpt_fixed if calculate_caloric_properties and
    (type_SpecHeatCapacityAdsorpt==
    Internals.Types.SpecificHeatCapacityAdsorpt.Constant)
    "Specific heat capacity of sorptive: Constant value"
    annotation (HideResult = true);

equation
  //
  // Connections for conditional removed variables / models
  //
  connect(h_sorptive, h_sorptive_dummy);
  connect(cp_adsorpt, cp_adsorpt_dummy);
  connect(cp_adsorpt, cp_adsorpt_constant);

end partialSingleMediaModel;

within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model partialMultiWPair_Surface
  "Base model for all working pairs models describing multi-component 
   adsorption based on surface approach (e.g., Multi-Sips)"
  extends partialMultiWPair(
    final type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    final type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of parameters
  //
  replaceable model MediaModels =
    SingleComponent.BaseClasses.partialMediaModel_Surface
    constrainedby SingleComponent.BaseClasses.partialMediaModel_Surface
    "Models containing media models to calculate fluid properties required by 
     adsorption equilibrium model (i.e., instanziation of a vector containing
     the media models for each component)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true);


  parameter Modelica.SIunits.Pressure p_total_start=100
    "Start value for total equilibrium pressure"
    annotation (Dialog(tab = "Initialisation", group = "Start Values",
                enable = (type_isotherm == Internals.Types.Isotherm.Classical)),
                HideResult = true);
  parameter Modelica.SIunits.Pressure[no_components-1] y_i_start=
    fill(1/no_components,no_components-1)
    "Start value for mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab = "Initialisation", group = "Start Values",
                enable = (type_isotherm == Internals.Types.Isotherm.Classical)),
                HideResult = true);

  //
  // Instanziation of models
  //
  MediaModels[no_components] mediaModels(
    final p_adsorpt=if use_stateLimiter then
      {max(p_min[ind], p_adsorpt[ind]) for ind in 1:no_components} else
      p_adsorpt,
    each final T_adsorpt=T_adsorpt,
    each final calculate_caloric_properties=calculate_caloric_properties,
    each final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
    each final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    each final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
    each final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
    final cp_adsorpt_fixed=cp_adsorpt_fixed,
    each final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
    each final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
    each final avoid_events=avoid_events)
    "Model containing media models to calculate fluid properties required by 
     adsorption equilibrium models"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of parameters
  //
protected
  Modelica.SIunits.Pressure p_total(start=p_total_start) = sum(p_adsorpt)
    "Total equilibrium pressure"
    annotation (HideResult = true);
  Modelica.SIunits.MoleFraction[no_components-1] y_i(start=y_i_start)=
     p_adsorpt[1:no_components-1] ./ p_total
    "Mole fractions of independent components in vapor or gas phase"
    annotation (HideResult = true);

  Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
    "Derivatives of loadings wrt. total pressure"
    annotation (HideResult = true);
  Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions"
    annotation (HideResult = true);
  Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature"
    annotation (HideResult = true);

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(no_components>=2,
    "Error in multicomponent working pair model: This model is only valid for
     two or more components!");

  assert(type_SpecEnthalpyAdsorpt<>
    Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy,
    "Error in multicomponent working pair model: Specific adsorption enthalpies 
     cannot be derived from specific bonding and specific bubble enthalpies  
     since specific bonding enthalpies are not defined for equilibrium models 
     based on the surface approach!");

  //
  // Passing through properties from the working pair models
  //
  h_sorptive = mediaModels.h_sorptive
    "Specific enthalpy of sorptive";
  v_adsorpt = mediaModels.v_adsorpt
    "Specific volume of adsorpt";
  cp_adsorpt = mediaModels.cp_adsorpt
    "Specific heat capacity of adsorpt";

  //
  // Calculate internal energy of adsorpt and its derivative
  //
  if use_SpecVolumeAdsorpt then
    // Do not neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt .- p_adsorpt.*v_adsorpt else fill(-1, no_components)
      "Internal energy of adsorpt";

  else
    // Neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt else fill(-1, no_components)
      "Internal energy of adsorpt";

  end if;

  //
  // Calculate specific enthalpies of adsorpt
  //
  if type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy then
    // Use definition of adsorption enthalpy to calculate specific enthalpies of
    // adsorpts
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive .- dh_ads else fill(-1, no_components)
      "Calculation of specific enthalpies of adsorpts";

  else
    // Currently, no other calculation approach is implemented
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive .- dh_ads else fill(-1, no_components)
      "Calculation of specific enthalpies of adsorpts";

  end if;

  //
  // Calculate specific adsorption enthalpy
  //
  dh_bond = fill(-1, no_components)
    "Calculation of specific bonding enthalpy: Not defined for equilibrium
     models based on the surface approach";

  if no_components == 2 then
    //
    // Explicit solution without matrix-operations: Faster
    //
    dh_ads =if calculate_caloric_properties then
      Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_binaryMixture(
      no_components,
      R_adsorpt,
      p_total,
      y_i,
      T_adsorpt,
      dx_adsorpt_dp_total,
      dx_adsorpt_dy_i,
      dx_adsorpt_dT) else fill(-1, no_components)
      "Calculation of specific adsorption enthalpy";

  else
    //
    // Calculation with matrix-operation: Slower but valid in general
    //
    dh_ads =if calculate_caloric_properties then
      Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
      no_components,
      R_adsorpt,
      p_total,
      y_i,
      T_adsorpt,
      dx_adsorpt_dp_total,
      dx_adsorpt_dy_i,
      dx_adsorpt_dT) else fill(-1, no_components)
      "Calculation of specific adsorption enthalpy";

  end if;

  /* KOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOR */
  //
  // Calculate partial derivatives of average internal energy
  //
  if calculate_caloric_properties then
    du_avg_dx_T[2,1] = 1
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loading of
       x_adsorpt itself is u_adsorpt";
    du_avg_dx_T[2,2] = 0
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other loadings of 
       x_adsorpt is zero";

    du_avg_dx_T[3,1] = 0
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other loadings of 
       x_adsorpt is zero";
    du_avg_dx_T[3,2] = 1
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loading of
       x_adsorpt itself is u_adsorpt";

  else
    du_avg_dx_T[2,:] = fill(-1, no_components)
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loadings of 
       x_adsorpt is notneeded";
    du_avg_dx_T[3,:] = fill(-1, no_components)
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loadings of 
       x_adsorpt is notneeded";

  end if;

end partialMultiWPair_Surface;

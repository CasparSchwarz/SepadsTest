within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleWPair_Volumetric
  "Base model for all working pairs models describing single component 
  adsorption based on volumetric approach (e.g., Dubinin)"
  extends partialSingleWPair(
    type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy,
    final type_AdsorptionEnthalpy= if (type_SpecEnthalpyAdsorpt==
      Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy) then
      Internals.Types.AdsorptionEnthalpy.Bonding else
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of parameters
  //
  parameter Real[:] c={3.466e-4, 3.094e5, -9.765e4, 7.312e-7}
    "Coefficients for characteristic curve"
    annotation (Dialog(tab = "General", group = "Equilibrium Model"),
                HideResult=true,
                Evaluate=true);
  replaceable model CharCurve =
    Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary
    constrainedby Function.SingleComponent.BaseClasses.partialCharCurve_Summary
    "Equilibrium model that summarizes important quantities of characteristic
     curve and that is required if adsorption enthalpy is calculated
     by Clausius-Clapeyron approach using the finite difference approach"
    annotation (Dialog(tab = "General", group = "Equilibrium Model"),
                HideResult=true,
                Evaluate=true);


  parameter Modelica.SIunits.SpecificEnergy A_start = 1e5
    "Start value for adsorption potential"
    annotation (Dialog(tab = "Initialisation", group = "Start Values"),
                HideResult=true);
  parameter Modelica.SIunits.SpecificVolume W_start = 5e-5
    "Start value for specific volume of adsorbate"
    annotation (Dialog(tab = "Initialisation", group = "Start Values"),
                HideResult=true);


  parameter Modelica.SIunits.TemperatureDifference dT_AdsEnt_CC=1e-4
    "Temperature difference required to calculate adsorption enthalpy with
     Clausius-Clapeyron approach using the finite difference approache"
     annotation (Dialog(tab="Advanced", group="Adsorpt",
                 enable = type_SpecEnthalpyAdsorpt==
                 Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy),
                 HideResult=true);

  parameter Boolean use_CharCurveLimiter = true
    "= true, if limiter is used for characteristic curve (e.g., A and W)"
    annotation (Dialog(tab = "Advanced", group = "Numerics"),
                HideResult=true,
                Evaluate=true);
  parameter Modelica.SIunits.SpecificEnergy A_min = 0
    "Minimal adsorption potential"
    annotation (Dialog(tab = "Advanced", group = "Numerics",
                enable = use_CharCurveLimiter),
                HideResult=true);
  parameter Modelica.SIunits.SpecificVolume W_max = 1e-4
    "Maximal specific volume of adsorbate"
    annotation (Dialog(tab = "Advanced", group = "Numerics",
                enable = use_CharCurveLimiter),
                HideResult=true);

  //
  // Instanziation of models
  //
protected
  CharCurve charCurve_mdT(
    final type_charCurve=Internals.Types.Isotherm.Inverse,
    final c=c,
    final beta_adsorpt=0,
    final A_input=0,
    final T_adsorpt=T_adsorpt-dT_AdsEnt_CC,
    final W_input=if use_CharCurveLimiter then min(x_adsorpt/
      d_sat_liq_adsorpt_mdT, W_max) else x_adsorpt/d_sat_liq_adsorpt_mdT,
    final AInitial=A_start,
    final WInitial=W_start,
    final calculate_dh_bond=false) if calculate_caloric_properties and
    type_AdsorptionEnthalpy ==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Properties of characteristic curve calculated with x_adsorpt and 
     T_adsorpt-dT_AdsEnt_CC"
    annotation (Placement(transformation(extent={{-40,-90},{-20,-70}})),
                HideResult=true);

  CharCurve charCurve_pdT(
    final type_charCurve=Internals.Types.Isotherm.Inverse,
    final c=c,
    final beta_adsorpt=0,
    final A_input=0,
    final T_adsorpt=T_adsorpt+dT_AdsEnt_CC,
    final W_input=if use_CharCurveLimiter then min(x_adsorpt/
      d_sat_liq_adsorpt_pdT, W_max) else x_adsorpt/d_sat_liq_adsorpt_pdT,
    final AInitial=A_start,
    final WInitial=W_start,
    final calculate_dh_bond=false) if calculate_caloric_properties and
    type_AdsorptionEnthalpy ==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Properties of characteristic curve calculated with x_adsorpt and 
     T_adsorpt+dT_AdsEnt_CC"
    annotation (Placement(transformation(extent={{22,-90},{42,-70}})),
                HideResult=true);

  //
  // Definition of variables
  //
public
  Modelica.SIunits.SpecificEnergy A
    "Adsorption potential";
  Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate";

protected
  Modelica.SIunits.Pressure p_sat_adsorpt
    "Saturation pressure at temperature T_adsorpt"
    annotation (HideResult=true);
  Modelica.SIunits.SpecificEnthalpy h_sat_liq
    "Specific bubble enthalpy of at temperature T_adsorpt"
    annotation (HideResult=true);
  Real beta_adsorpt_liq(final unit="1/K")
    "Bubble isobaric expansion coefficient of adsorpt at temperature T_adsorpt"
    annotation (HideResult=true);

  Modelica.SIunits.SpecificEnergy A_(start=A_start)
    "Adsorption potential that is not limited"
    annotation (HideResult=true);
  Modelica.SIunits.SpecificVolume W_(start=W_start)
    "Specific volume of adsorbate that is not limited"
    annotation (HideResult=true);

  Modelica.SIunits.Pressure p_sat_adsorpt_mdT
    "Saturation pressure at temperature T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult=true);
  Modelica.SIunits.Pressure p_sat_adsorpt_pdT
    "Saturation pressure at temperature T_adsorpt+dT_AdsEnt_CC"
    annotation (HideResult=true);
  Modelica.SIunits.Density d_sat_liq_adsorpt_mdT(min=-1)
    "Saturated liquid density at temperature T_adsorpt-dT_AdsEnt_CC"
    annotation (HideResult=true);
  Modelica.SIunits.Density d_sat_liq_adsorpt_pdT(min=-1)
    "Saturated liquid density at temperature T_adsorpt+dT_AdsEnt_CC"
    annotation (HideResult=true);

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput h_sat_liq_dummy(final unit="J/kg")=
    -1 if not calculate_caloric_properties or type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Specific bubble enthalpy: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_liq_dummy(final unit="1/K")=
    -1 if not calculate_caloric_properties or type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Bubble isobaric expansion coefficient: Dummy value if caloric properties 
     are not required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput dh_ads_dummy(final unit="J/kg")=
    -1 if not calculate_caloric_properties
    "Specific adsorption enthalpy: Dummy value if caloric properties are 
     not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput dh_ads_Bonding(final unit="J/kg")=
    Function.SingleComponent.AdsorptionEnthalpy.dhAds_Bonding(h_sorptive,
      h_adsorpt) if calculate_caloric_properties and
    type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
    "Specific adsorption enthalpy: Calculated with bonding enthalpy"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput dh_ads_CC(final unit="J/kg")=
    Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
    R_adsorpt,
    p_sat_adsorpt_mdT * exp(-charCurve_mdT.A_output/R_adsorpt/
      (T_adsorpt-dT_AdsEnt_CC)),
    p_sat_adsorpt_pdT * exp(-charCurve_pdT.A_output/R_adsorpt/
      (T_adsorpt+dT_AdsEnt_CC)),
    T_adsorpt-dT_AdsEnt_CC,
    T_adsorpt+dT_AdsEnt_CC) if calculate_caloric_properties and
    type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Specific adsorption enthalpy: Calculated with Clausius-Clapyron approach"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_mdT_dummy(
    final unit="Pa") = -1 if not calculate_caloric_properties or not
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt-dT_AdsEnt_CC: Dummy value if not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput p_sat_adsorpt_pdT_dummy(
    final unit="Pa") = -1 if not calculate_caloric_properties or not
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturation pressure at T_adsorpt+dT_AdsEnt_CC: Dummy value if not required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_mdT_dummy(
    final unit="kg/m3") = -1 if not calculate_caloric_properties or not
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturated liquid density at T_adsorpt-dT_AdsEnt_CC: Dummy value if not 
     required"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput d_sat_liq_adsorpt_pdT_dummy(
    final unit="kg/m3") = -1 if not calculate_caloric_properties or not
    type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy
    "Saturated liquid density at T_adsorpt+dT_AdsEnt_CC: Dummy value if not 
     required"
    annotation (HideResult = true);

  Modelica.Blocks.Interfaces.RealOutput h_sat_liq_(final unit="J/kg")
    "Specific bubble enthalpy: Depends on calculation approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_liq_(final unit="1/K")
    "Bubble isobaric expansion coefficient:Depends on calculation approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput dh_ads_(final unit="J/kg")
    "Specific adsorption enthalpy: Depends on calculation approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput p_sat_adsorpt_mdT_
    "Saturation pressure at T_adsorpt-dT_AdsEnt_CC: Depends on calculation 
     approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput p_sat_adsorpt_pdT_
    "Saturation pressure at T_adsorpt+dT_AdsEnt_CC: Depends on calculation 
     approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput d_sat_liq_adsorpt_mdT_
    "Saturated liquid density at T_adsorpt-dT_AdsEnt_CC: Depends on calculation 
     approach"
    annotation (HideResult = true);
  Modelica.Blocks.Interfaces.RealOutput d_sat_liq_adsorpt_pdT_
    "Saturated liquid density at T_adsorpt+dT_AdsEnt_CC:Depends on calculation 
     approach"
    annotation (HideResult = true);

equation
  //
  // Pass through values that are calculated using selectable calculation
  // approaches
  //
  h_sat_liq = h_sat_liq_
    "Specific bubble enthalpy";
  beta_adsorpt_liq = beta_adsorpt_liq_
    "Bubble isobaric expansion valve";

  dh_ads = dh_ads_
    "Specific adsorption enthalpy";

  p_sat_adsorpt_mdT = p_sat_adsorpt_mdT_
    "Saturation pressure at T_adsorpt-dT_AdsEnt_CC";
  p_sat_adsorpt_pdT = p_sat_adsorpt_pdT_
    "Saturation pressure at T_adsorpt+dT_AdsEnt_CC";
  d_sat_liq_adsorpt_mdT = d_sat_liq_adsorpt_mdT_
    "Saturated liquid density at T_adsorpt-dT_AdsEnt_CC";
  d_sat_liq_adsorpt_pdT = d_sat_liq_adsorpt_pdT_
    "Saturated liquid density at T_adsorpt+dT_AdsEnt_CC";

  //
  // Apply limiter to avoid numerical issues if necessary
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form of characteristic curve: W(A) with A(p,T).
    // Thus, p and T are known and x shall be calculated1
    //
    A = if use_CharCurveLimiter then max(A_, A_min) else A_
      "Limited adsorption potential";
    W = W_
      "Due to limitation of adsorption potential, specific volume of adsorbat
       is also limited";

  else
    //
    // Inverse form of characteristic curve: A(W) with W(x,T).
    // Thus, x and T are known and p shall be calculated1
    //
    W = if use_CharCurveLimiter then min(W_, W_max) else W_
      "Limited specific volume of adsorbat";
    A = A_
      "Due to limitation of specific volume of adsorbat, adsorption potential
       is also limited";

  end if;

  //
  // Calculate internal energy of adsorpt and its derivative
  //
  if use_SpecVolumeAdsorpt then
    // Do not neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt - p_adsorpt*v_adsorpt else -1
      "Internal energy of adsorpt";

  else
    // Neglect specific volume of adsorpt
    //
    u_adsorpt = if calculate_caloric_properties then
      h_adsorpt else -1
      "Internal energy of adsorpt";

  end if;

  du_avg_dT_x = if calculate_caloric_properties then
    {c_sorbent,  x_adsorpt*cp_adsorpt} else {-1, -1}
    "Derivative of internal energy of adsorpt wrt. temperature at constant
     loading";

  //
  // Calculate specific enthalpy of adsorpt
  //
  if type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy then
    // Use definition of adsorption enthalpy to calculate specific enthalpy of
    // adsorpt
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive - dh_ads else -1
      "Calculation of specific enthalpy of adsorpt";

  elseif type_SpecEnthalpyAdsorpt==
    Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy then
    // Use definition of bonding enthalpy to calculate specific enthalpy of
    // adsorpt
    //
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sat_liq + dh_bond else -1
      "Calculation of specific enthalpy of adsorpt";

  else
    // Currently, no other calculation approach is implemented
    //
    h_adsorpt = if calculate_caloric_properties then
      h_sorptive + dh_bond else -1
      "Calculation of specific enthalpy of adsorpt";

  end if;

  //
  // Calculate volumetric specific variables
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form of characteristic curve: W(A) with A(p,T).
    // Thus, p and T are known and x shall be calculated1
    //
    p_adsorpt = p_sat_adsorpt * exp(-A_/R_adsorpt/T_adsorpt)
      "Equilibrium pressure of adsorpt";
    W = x_adsorpt*v_adsorpt
      "Specific volume of adsorbat";

  else
    //
    // Inverse form of characteristic curve: A(W) with W(x,T).
    // Thus, x and T are known and p shall be calculated1
    //
    W_ = x_adsorpt*v_adsorpt
      "Specific volume of adsorbat";
    p_adsorpt = p_sat_adsorpt * exp(-A/R_adsorpt/T_adsorpt)
      "Equilibrium pressure of adsorpt";

  end if;

  //
  // Connections for conditional removed variables / models
  //
  connect(h_sat_liq_,h_sat_liq_dummy);

  connect(beta_adsorpt_liq_,beta_adsorpt_liq_dummy);

  connect(dh_ads_,dh_ads_dummy);
  connect(dh_ads_,dh_ads_Bonding);
  connect(dh_ads_,dh_ads_CC);

  connect(p_sat_adsorpt_mdT_,p_sat_adsorpt_mdT_dummy);
  connect(p_sat_adsorpt_pdT_,p_sat_adsorpt_pdT_dummy);
  connect(d_sat_liq_adsorpt_mdT_,d_sat_liq_adsorpt_mdT_dummy);
  connect(d_sat_liq_adsorpt_pdT_,d_sat_liq_adsorpt_pdT_dummy);

end partialSingleWPair_Volumetric;

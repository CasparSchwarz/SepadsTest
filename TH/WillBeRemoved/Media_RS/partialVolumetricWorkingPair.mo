within TransHeat.WillBeRemoved.Media_RS;
partial model partialVolumetricWorkingPair
  "Base model for working pairs using volumetric approach (e.g. Dubinin)"
  extends partialWorkingPair;

  //
  // Definition of parameters
  //
  parameter Real[:] c={3.466e-4, 3.094e5, -9.765e4, 7.312e-7}
    "Coefficients for characteristic curve"
    annotation(Dialog(tab = "General", group = "General"));

  parameter Modelica.SIunits.SpecificEnergy AInitial = 1e5
    "Initial value for adsorption potential"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.SpecificVolume WInitial = 5e-5
    "Initial value for specific volume of adsorbate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean use_CharCurveLimiter = true
    "= true, if limiter is used for characteristic curve (e.g., A and W)"
    annotation(Dialog(group = "Numerics", tab = "Advanced"));
  parameter Modelica.SIunits.SpecificEnergy A_min = 0
    "Minimal adsorption Potential"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_CharCurveLimiter));
  parameter Modelica.SIunits.SpecificVolume W_max = 1e-4
    "Maximal specific volume of adsorbate"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_CharCurveLimiter));

  //
  // Definition of models
  //
  replaceable model CharCurve =
    Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary
    constrainedby
    Media.Function.SingleComponent.BaseClasses.partialCharCurve_Summary
    "Equilibrium model that is required if adsorption enthalpy is calculated
    by Clausius-Clapeyron approach"
    annotation(Dialog(tab = "General", group = "General"));

  //
  // Instantiation of models
  //
protected
  CharCurve charCurve_mdT(
    final type_charCurve=Internals.Types.Isotherm.Inverse,
    final c=c,
    final beta_adsorpt=0,
    final A_input=0,
    final AInitial=AInitial,
    final WInitial=WInitial,
    final calculate_dh_bond=false,
    final T_adsorpt=(1-dT)*T_adsorpt,
    final W_input=if use_CharCurveLimiter then noEvent(min(x_adsorpt/
        adsorpt_ClausiusClapeyron_mdT.VLE.d_l, W_max)) else x_adsorpt/
        adsorpt_ClausiusClapeyron_mdT.VLE.d_l) if not
    type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
    "Functions of characteristic curve calculated for x_adsorpt and (1-dT)*T_adsorpt"
    annotation (Placement(transformation(extent={{-40,-90},{-20,-70}})));

  CharCurve charCurve_pdT(
    final type_charCurve=Internals.Types.Isotherm.Inverse,
    final c=c,
    final beta_adsorpt=0,
    final A_input=0,
    final AInitial=AInitial,
    final WInitial=WInitial,
    final calculate_dh_bond=false,
    final T_adsorpt=(1+dT)*T_adsorpt,
    final W_input=if use_CharCurveLimiter then noEvent(min(x_adsorpt/
        adsorpt_ClausiusClapeyron_pdT.VLE.d_l, W_max)) else x_adsorpt/
        adsorpt_ClausiusClapeyron_pdT.VLE.d_l) if not
    type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
    "Functions of characteristic curve calculated for x_adsorpt and (1+dT)*T_adsorpt"
    annotation (Placement(transformation(extent={{22,-90},{42,-70}})));

  //
  // Definition of media models
  //
protected
  TILMedia.VLEFluid_dT adsorpt_ClausiusClapeyron_mdT(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final computeSurfaceTension=false,
    final computeVLEAdditionalProperties=true,
    final d=adsorpt.VLE.d_l,
    final T=(1-dT)*T_adsorpt) if type_AdsorptionEnthalpy==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Fluid properties of adsorpt for x_adsorpt and (1-dT)*T_adsorpt"
    annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})));

  TILMedia.VLEFluid_dT adsorpt_ClausiusClapeyron_pdT(
    final vleFluidType=vleType,
    final computeTransportProperties=false,
    final computeSurfaceTension=false,
    final computeVLEAdditionalProperties=true,
    final d=adsorpt.VLE.d_l,
    final T=(1+dT)*T_adsorpt) if type_AdsorptionEnthalpy==
    Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
    "Fluid properties of adsorpt for x_adsorpt and (1+dT)*T_adsorpt"
    annotation (Placement(transformation(extent={{20,-60},{40,-40}})));

  //
  // Definition of variables
  //
public
   Modelica.SIunits.SpecificEnergy A(start=AInitial)
     "Adsorption potential";
   Modelica.SIunits.SpecificVolume W(start=WInitial)
     "Specific volume of adsorbate";

protected
   Modelica.SIunits.SpecificEnergy A_eff(start=AInitial)
     "Limited adsorption potential";
   Modelica.SIunits.SpecificVolume W_eff(start=WInitial)
     "Limited specific volume of adsorbat";

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_dlT(final unit="1/K")=
    adsorpt.VLEAdditional.beta_l if not use_state_pT or not
    calculate_caloric_properties
    "Liquid isobaric expansion coefficient of adsorpt calculated by state dlT";
  Modelica.Blocks.Interfaces.RealInput beta_adsorpt_pT(final unit="1/K")=
    sorptive.VLEAdditional.beta_l if use_state_pT and
    calculate_caloric_properties
    "Liquid isobaric expansion coefficient of adsorpt calculated by state pT";
  Modelica.Blocks.Interfaces.RealOutput beta_adsorpt(final unit="1/K")
    "Liquid isobaric expansion coefficient of adsorpt";

  Modelica.Blocks.Interfaces.RealInput h_l_adsorpt_dlT(final unit="J/kg")=
    adsorpt.VLE.h_l if not use_state_pT or not calculate_caloric_properties
    "Liquid specific enthalpy of adsorpt calculated by state dlT";
  Modelica.Blocks.Interfaces.RealInput h_l_adsorpt_pT(final unit="J/kg")=
    sorptive.VLE.h_l if use_state_pT and calculate_caloric_properties
    "Liquid specific enthalpy of adsorpt calculated by state pT";
  Modelica.Blocks.Interfaces.RealOutput h_l_adsorpt(final unit="J/kg")
    "Liquid specific enthalpy of adsorpt";

  Modelica.Blocks.Interfaces.RealInput dh_ads_Bonding(final unit="J/kg")=
    Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_Bonding(
                                                              h_sorptive,
    h_adsorpt) if type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
    "Specific enthalpy of adsorption calculated with specific bonding enthalpy";
  Modelica.Blocks.Interfaces.RealInput dh_ads_ClausiusClapeyron(final unit=
        "J/kg")=
    Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
    R_adsorpt,
    adsorpt_ClausiusClapeyron_mdT.p*exp(-charCurve_mdT.A_output/R_adsorpt/((1
       - dT)*T_adsorpt)),
    adsorpt_ClausiusClapeyron_pdT.p*exp(-charCurve_pdT.A_output/R_adsorpt/((1
       + dT)*T_adsorpt)),
    (1 - dT)*T_adsorpt,
    (1 + dT)*T_adsorpt) if not type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
    "Specific enthalpy of adsorption calculated with Clausius-Clapeyron approach";
   Modelica.Blocks.Interfaces.RealOutput dh_ads_int(final unit="J/kg")
     "Specific enthalpy of adsorption used for internal calculations";

equation
  //
  // Connections required for correct usesage of conditional removed variables
  //
  connect(beta_adsorpt,beta_adsorpt_dlT);
  connect(beta_adsorpt,beta_adsorpt_pT);
  connect(h_l_adsorpt,h_l_adsorpt_dlT);
  connect(h_l_adsorpt,h_l_adsorpt_pT);
  connect(dh_ads_int,dh_ads_Bonding);
  connect(dh_ads_int,dh_ads_ClausiusClapeyron);

  //
  // Calculate internal energies
  //
  u_adsorpt = if calculate_caloric_properties then
    h_adsorpt - p_adsorpt/adsorpt.VLE.d_l else -1
    "Internal energy of adsorpt";
  dudT_x = if calculate_caloric_properties then
    c_sorbent + x_adsorpt*cp_l_adsorpt else -1
    "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

  //
  // Calculate specific enthalpies
  //
  h_adsorpt = if calculate_caloric_properties then
    (if type_AdsorptionEnthalpy==Internals.Types.AdsorptionEnthalpy.Bonding then
    h_l_adsorpt + dh_bond else h_sorptive - dh_ads) else -1
    "Calculation of specific enthalpy of adsorpt depending on calculation-approach";

  dh_ads = if calculate_caloric_properties then
    dh_ads_int else -1
    "Calculation of specific enthalpy of adsorption";

  //
  // Calculate volumetric specific variables
  //
  p_adsorpt = adsorpt.p * exp(-A/R_adsorpt/T_adsorpt)
    "Equilibrium pressure of adsorpt";
  W = x_adsorpt/adsorpt.VLE.d_l
    "Specific volume of adsorbat";

  //
  // Limit specific volume of adsorbat and adsorption potential if necessary
  //
  A_eff = if use_CharCurveLimiter then noEvent(max(A, A_min)) else A
    "Limited adsorption potential";
  W_eff = if use_CharCurveLimiter then noEvent(min(W, W_max)) else W
    "Limited specific volume of adsorbat";

end partialVolumetricWorkingPair;

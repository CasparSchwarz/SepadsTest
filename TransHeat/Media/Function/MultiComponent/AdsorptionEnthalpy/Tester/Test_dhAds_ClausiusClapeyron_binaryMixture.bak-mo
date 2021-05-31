within TransHeat.Media.Function.MultiComponent.AdsorptionEnthalpy.Tester;
model Test_dhAds_ClausiusClapeyron_binaryMixture
  "Tester for adsorption enthalpy of a binary mixture"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Integer no_components = 2
    "Number of components";
  final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
    -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
    -0.17700763275615,
    0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
    0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
    "Coefficients of Multi-Sips isotherm";
  final parameter Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
    Modelica.Constants.R ./ {0.01801528, 0.04607}
    "Specific gas constants of all components";

  //
  // Definition of variables
  //
protected
  Real[3,no_components] c_MultiSips
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  Real[3,no_components] dc_MultiSips_dT
    "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

public
  Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure";
  Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase";
  Modelica.SIunits.Temperature T_adsorpt
    "Equilibrium temperature";

  Real[no_components] x_adsorpt(unit="1")
    "Equilibrium loadings of all components";

protected
  Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
    "Derivatives of loadings wrt. total pressure";
  Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions";
  Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature";

public
  Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
    "Adsorption enthalpies of all components";

equation
  //
  // Calculate temperature-dependent coefficients
  //
  c_MultiSips = [c[1] * exp(c[2] * (1 - c[3]/T_adsorpt)),
                 c[8] * exp(c[9] * (1 - c[10]/T_adsorpt));
                 c[4] * exp(c[5] / (Modelica.Constants.R * T_adsorpt)),
                 c[11] * exp(c[12] / (Modelica.Constants.R * T_adsorpt));
                 c[6] + c[7] * (1 - c[3]/T_adsorpt),
                 c[13] + c[14] * (1 - c[10]/T_adsorpt)]
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  dc_MultiSips_dT = [c[2]*c[3] / (T_adsorpt^2) * c_MultiSips[1,1],
                     c[9]*c[10] / (T_adsorpt^2) * c_MultiSips[1,2];
                     -c[5] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,1],
                     -c[12] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,2];
                     c[7] *c[3]/(T_adsorpt^2),
                     c[14] *c[10]/(T_adsorpt^2)]
    "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

  //
  // Calculate equilibrium properties
  //
  p_total = 0 + time*0.85e4
    "Define equilibrium pressure";
  y_i[1] = 0.01 + 0.99 / 100 * time
    "Vapor mole fraction of first component";
  T_adsorpt = 293.15 + 0.5 * time
    "Equilibrium temperature";

  x_adsorpt = Equilibrium.SurfaceApproach.SipsIsotherm(
    no_components,
    c_MultiSips,
    p_total,
    y_i) "Equilibrium loadings of all components";

  dx_adsorpt_dp_total = Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
    no_components,
    c_MultiSips,
    p_total,
    y_i) "Derivatives of loadings wrt. total pressure";

  dx_adsorpt_dy_i = Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
    no_components,
    c_MultiSips,
    p_total,
    y_i) "Derivatives of loadings wrt. independent molar fractions";

  dx_adsorpt_dT = Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
    no_components,
    c_MultiSips,
    dc_MultiSips_dT,
    p_total,
    y_i) "Derivatives of loadings wrt. temperature";

  dh_ads = AdsorptionEnthalpy.dhAds_ClausiusClapeyron_binaryMixture(
    no_components,
    R_adsorpt,
    p_total,
    y_i,
    T_adsorpt,
    dx_adsorpt_dp_total,
    dx_adsorpt_dy_i,
    dx_adsorpt_dT) "Adsorption enthalpies of all components";

  //
  // Annotations
  //
  annotation (experiment(StopTime=100), Documentation(revisions="<html>
<ul>
  <li>
  December 11, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end Test_dhAds_ClausiusClapeyron_binaryMixture;

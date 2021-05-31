within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach.Tester;
model TestSipsIsotherm "Tester for Multi-Sips isotherm"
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

  //
  // Definition of variables
  //
protected
  Real[3,no_components] c_MultiSips
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  Real[3,no_components] c_MultiSips_pdT
    "Temperature-dependent coefficients of Multi-Sips isotherm: T + 1e-4K";
  Real[3,no_components] c_MultiSips_mdT
    "Temperature-dependent coefficients of Multi-Sips isotherm: T - 1e-4K";

  Real[3,no_components] dc_MultiSips_dT
    "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

public
  Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure";
  Modelica.SIunits.Pressure p_total_inv
    "Total equilibrium pressure calculated with inverse function";
  Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase";
  Modelica.SIunits.MoleFraction[no_components-1] y_i_inv
    "Mole fractions of independent components in vapor or gas phase calculated
     with inverse function";
  Modelica.SIunits.Temperature T_adsorpt
    "Equilibrium temperature";

  Real[no_components] x_adsorpt(unit="1")
    "Equilibrium loadings of all components";

  Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
    "Derivatives of loadings wrt. total pressure";
  Real[no_components] dx_adsorpt_dp_total_num(unit="kg/(kg.Pa)")
    "Derivatives of loadings wrt. total pressure";

  Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions";
  Real[no_components,no_components-1] dx_adsorpt_dy_i_num(unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions";

  Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature";
  Real[no_components] dx_adsorpt_dT_num(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature";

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
  c_MultiSips_pdT = [c[1] * exp(c[2] * (1 - c[3]/(T_adsorpt+1e-4))),
                     c[8] * exp(c[9] * (1 - c[10]/(T_adsorpt+1e-4)));
                     c[4] * exp(c[5] / (Modelica.Constants.R * (T_adsorpt+1e-4))),
                     c[11] * exp(c[12] / (Modelica.Constants.R * (T_adsorpt+1e-4)));
                     c[6] + c[7] * (1 - c[3]/(T_adsorpt+1e-4)),
                     c[13] + c[14] * (1 - c[10]/(T_adsorpt+1e-4))]
    "Temperature-dependent coefficients of Multi-Sips isotherm: T + 1e-4K";
  c_MultiSips_mdT = [c[1] * exp(c[2] * (1 - c[3]/(T_adsorpt-1e-4))),
                     c[8] * exp(c[9] * (1 - c[10]/(T_adsorpt-1e-4)));
                     c[4] * exp(c[5] / (Modelica.Constants.R * (T_adsorpt-1e-4))),
                     c[11] * exp(c[12] / (Modelica.Constants.R * (T_adsorpt-1e-4)));
                     c[6] + c[7] * (1 - c[3]/(T_adsorpt-1e-4)),
                     c[13] + c[14] * (1 - c[10]/(T_adsorpt-1e-4))]
    "Temperature-dependent coefficients of Multi-Sips isotherm: T - 1e-4K";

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
  p_total = 10 + time*0.85e4
    "Define equilibrium pressure";
  y_i[1] = 0.01 + 0.98 / 100 * time
    "Vapor mole fraction of first component";
  T_adsorpt = 293.15 + 0.5 * time
    "Equilibrium temperature";

  x_adsorpt =
    SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total, y_i)
    "Equilibrium loadings of all components";

  (p_total_inv, y_i_inv) =
    SurfaceApproach.SipsIsotherm_inverse(no_components, c_MultiSips, x_adsorpt)
    "Total pressure and mole fractions of independent components calculated with
     inverse function";

  dx_adsorpt_dp_total =
    SurfaceApproach.SipsIsotherm__dxdp(no_components, c_MultiSips, p_total, y_i)
    "Derivatives of loadings wrt. total pressure";
  dx_adsorpt_dp_total_num =
    (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total+1, y_i).-
     SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total-1, y_i))./
     2 "Derivatives of loadings wrt. total pressure";

  dx_adsorpt_dy_i =
    SurfaceApproach.SipsIsotherm__dxdy_i(no_components, c_MultiSips, p_total, y_i)
    "Derivatives of loadings wrt. independent molar fractions";
  for ind_y_i in 1:no_components-1 loop
    dx_adsorpt_dy_i_num[:,ind_y_i] =
      (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total,
       cat(1, y_i[1:ind_y_i-1], {y_i[ind_y_i]+1e-6}, y_i[ind_y_i+1:no_components-1])).-
       SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total,
       cat(1, y_i[1:ind_y_i-1], {y_i[ind_y_i]-1e-6}, y_i[ind_y_i+1:no_components-1])))./
       (2e-6)
      "Derivatives of loadings wrt. independent molar fractions";
  end for;

  dx_adsorpt_dT =
    SurfaceApproach.SipsIsotherm__dxdT(
    no_components, c_MultiSips, dc_MultiSips_dT, p_total, y_i)
    "Derivatives of loadings wrt. temperature";
  dx_adsorpt_dT_num =
    (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips_pdT, p_total, y_i).-
     SurfaceApproach.SipsIsotherm(no_components, c_MultiSips_mdT, p_total, y_i))./
     (2e-4) "Derivatives of loadings wrt. temperature";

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
end TestSipsIsotherm;

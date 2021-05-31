within TransHeat.Media.WorkingPair.MultiComponent.ParameterizedModels;
partial model H2O_EtOH_Silicagel_LambertEtAl
  "H2O and EtOH / Silicagel, individually measured by Lambrecht et al. (1931),
   individually fitted by Postweiler (2020), multi-component equilibrium 
   calculated via IAST by Postweiler (2020), and finally fitted by Engelpracht
   (2020)"
  extends BaseClasses.PartialMultiWPair_Surface(
    final no_components=2,
    final M_adsorpt={0.018015267,0.04606844},
    final no_multi_coefficients=3,
    final no_single_coefficients=3,
    redeclare final function func_multi_x_pyT =
        Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm,
    redeclare final function func_multi_py_xT =
        Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse,
    redeclare final function func_multi_dx_dp_pyT =
        Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdp,
    redeclare final function func_multi_dx_dy_pyT =
        Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i,
    redeclare final function func_multi_dx_dT_pyT =
        Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdT,
    redeclare final function func_single_dx_dp_pT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp,
    redeclare final function func_single_dx_dT_pT =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT);

  //
  // Definition of paramters
  //
  final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
    -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
    -0.17700763275615,
    0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
    0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
    "Coefficients of Multi-Sips isotherm"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  final parameter Real[8] c_H2O={0.018015, 22.54842241457792, -3.279692381400645,
    274, 4.030856793652395e-11, 5028.074785958699, 1, 7.212267157959195}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  final parameter Real[8] c_EtOH={0.046068, 13.9321418, 0.107163327, 274,
    9.99908103e-6, 6521.87167, 0.101370042, 7.63194185e-7}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

equation
  //
  // Define temperature-dependancy of isotherm coefficients
  //
  c_multi_isotherm[1,1] = c[1] * exp(c[2] * (1 - c[3]/T_adsorpt))
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  c_multi_isotherm[2,1] = c[4] * exp(c[5] / (Modelica.Constants.R * T_adsorpt))
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  c_multi_isotherm[3,1] = c[6] + c[7] * (1 - c[3]/T_adsorpt)
    "Temperature-dependent coefficients of Multi-Sips isotherm";

  c_multi_isotherm[1,2] = c[8] * exp(c[9] * (1 - c[10]/T_adsorpt))
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  c_multi_isotherm[2,2] = c[11] * exp(c[12] / (Modelica.Constants.R * T_adsorpt))
    "Temperature-dependent coefficients of Multi-Sips isotherm";
  c_multi_isotherm[3,2] = c[13] + c[14] * (1 - c[10]/T_adsorpt)
    "Temperature-dependent coefficients of Multi-Sips isotherm";

  //
  // Calculate partial derivatives of isotherm coefficients wrt. temperature
  //
  if calculate_caloric_properties then
    if use_singleAdsorptionEnthalpy then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach applied
      // to single component isotherms
      //
      c_single_isotherm[1,1] = c_H2O[1]*(c_H2O[2]*Modelica.Math.exp(
        c_H2O[3]*(1 - c_H2O[4]/T_adsorpt)))*(c_H2O[5]*Modelica.Math.exp(
        c_H2O[6]/T_adsorpt))
        "Temperature-dependent coefficients of Toth isotherm";
      c_single_isotherm[2,1] = c_H2O[5]*Modelica.Math.exp(c_H2O[6]/T_adsorpt)
        "Temperature-dependent coefficients of Toth isotherm";
      c_single_isotherm[3,1] = c_H2O[7] + c_H2O[8]*(1 - c_H2O[4]/T_adsorpt)
        "Temperature-dependent coefficients of Toth isotherm";

      c_single_isotherm[1,2] = c_EtOH[1]*(c_EtOH[2]*Modelica.Math.exp(
        c_EtOH[3]*(1 - c_EtOH[4]/T_adsorpt)))*(c_EtOH[5]*Modelica.Math.exp(
        c_EtOH[6]/T_adsorpt))
        "Temperature-dependent coefficients of Toth isotherm";
      c_single_isotherm[2,2] = c_EtOH[5]*Modelica.Math.exp(c_EtOH[6]/T_adsorpt)
        "Temperature-dependent coefficients of Toth isotherm";
      c_single_isotherm[3,2] = c_EtOH[7] + c_EtOH[8]*(1 - c_EtOH[4]/T_adsorpt)
        "Temperature-dependent coefficients of Toth isotherm";


      dc_single_isotherm_dT[1,1] = -(c_H2O[6] - c_H2O[3] * c_H2O[4]) /
        (T_adsorpt^2) * c_single_isotherm[1,1]
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_single_isotherm_dT[2,1] = -c_H2O[6] / (T_adsorpt^2) *
        c_single_isotherm[2,1]
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_single_isotherm_dT[3,1] = c_H2O[8] * c_H2O[4] / (T_adsorpt^2)
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";

      dc_single_isotherm_dT[1,2] = -(c_EtOH[6] - c_EtOH[3] * c_EtOH[4]) /
        (T_adsorpt^2) * c_single_isotherm[1,2]
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_single_isotherm_dT[2,2] = -c_EtOH[6] / (T_adsorpt^2) *
        c_single_isotherm[2,2]
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";
      dc_single_isotherm_dT[3,2] = c_EtOH[8] * c_EtOH[4] / (T_adsorpt^2)
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";

      //
      // Set dummy values for multi-component isotherm
      //
      dc_multi_isotherm_dT = fill(-1, no_multi_coefficients, no_components)
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";

    else
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach applied
      // to multi-component isotherm
      //
      dc_multi_isotherm_dT[1,1] = c[2]*c[3] / (T_adsorpt^2) *
        c_multi_isotherm[1,1]
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";
      dc_multi_isotherm_dT[2,1] = -c[5] / (Modelica.Constants.R * T_adsorpt^2) *
        c_multi_isotherm[2,1]
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";
      dc_multi_isotherm_dT[3,1] = c[7] *c[3]/(T_adsorpt^2)
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";

      dc_multi_isotherm_dT[1,2] = c[9]*c[10] / (T_adsorpt^2) *
        c_multi_isotherm[1,2]
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";
      dc_multi_isotherm_dT[2,2] = -c[12] / (Modelica.Constants.R * T_adsorpt^2) *
         c_multi_isotherm[2,2]
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";
      dc_multi_isotherm_dT[3,2] = c[14] *c[10]/(T_adsorpt^2)
        "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
         wrt. temperature";

      //
      // Set dummy values for single component isotherms
      //
      c_single_isotherm = fill(-1, no_single_coefficients, no_components)
        "Temperature-dependent coefficients of Toth isotherm";
      dc_single_isotherm_dT = fill(-1, no_single_coefficients, no_components)
        "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
         temperature";

    end if;

  else
    //
    // Set dummy values
    //
    dc_multi_isotherm_dT = fill(-1, no_multi_coefficients, no_components)
      "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
       wrt. temperature";

    c_single_isotherm = fill(-1, no_single_coefficients, no_components)
      "Temperature-dependent coefficients of Toth isotherm";
    dc_single_isotherm_dT = fill(-1, no_single_coefficients, no_components)
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
       temperature";

  end if;

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 15, 2020, by Mirko Engelpracht:<br/>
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
end H2O_EtOH_Silicagel_LambertEtAl;

within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model Test_Sips1 "Tester for Multi-Sips isotherm"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter Integer no_integral = 15;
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
// protected
  Real[3,no_components] c_MultiSips
    "Temperature-dependent coefficients of Multi-Sips isotherm";

public
  Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure";
    Modelica.SIunits.Pressure[no_integral] p_total_inv_comp1
      "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
      Modelica.SIunits.Pressure[no_integral] p_total_inv_comp1_inv
        "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
//    Modelica.SIunits.Pressure[no_integral] p_total_inv_comp2(each start = 10)
//      "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
    Modelica.SIunits.Pressure[no_integral] p_total_inv_comp2_inv
      "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
  Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase";
    Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp1
      "Mole fractions of independent components in vapor or gas phase";
      Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp1_inv
     "Mole fractions of independent components in vapor or gas phase";
//         "Mole fractions of independent components in vapor or gas phase";
//    Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp2(start = fill({1-0.05}, no_integral))
    Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp2_inv
      "Mole fractions of independent components in vapor or gas phase";
  Modelica.SIunits.Temperature T_adsorpt
    "Equilibrium temperature";

  Real[no_components] x_adsorpt(unit="1")
    "Equilibrium loadings of all components";

  Real[no_integral,no_components] x_adsorpt_integral_comp1(unit="1")
    "Equilibrium loadings of all components";
  Real[no_integral,no_components] x_adsorpt_integral_comp2(unit="1")
    "Equilibrium loadings of all components";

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

  //
  // Calculate equilibrium properties
  //
 p_total = 0 + time*1.85e4
   "Define equilibrium pressure";
 y_i[1] = 0+ 1 / 100 * time
   "Vapor mole fraction of first component";
 T_adsorpt = 273.15 + 1.5 * time
   "Equilibrium temperature";

  x_adsorpt = Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm(
    no_components,
    c_MultiSips,
    p_total,
    y_i) "Equilibrium loadings of all components";

  x_adsorpt_integral_comp1[:,2] = fill(x_adsorpt[2], no_integral);
  x_adsorpt_integral_comp2[:,1] = fill(x_adsorpt[1], no_integral);

  /** y und p Grenzen, ab wann es Null sein sollte! **/
  for ind in 1:no_integral loop
    x_adsorpt_integral_comp1[ind,1] = (x_adsorpt[1])/(no_integral)*(ind);
//     x_adsorpt_integral_comp1[ind,:] =
//       SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total_inv_comp1[ind], y_i_inv_comp1[ind,:])
//       "Equilibrium loadings of all components";
//     (p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]) =
//       SurfaceApproach.SipsIsotherm_inverse(no_components, c_MultiSips, x_adsorpt_integral_comp1[ind,:], p_total/(no_integral-ind+1), y_i)
//       "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";
     (p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]) =
      WorkingPair.WillBeRemovedSoon.SipsIsotherm_inverse_n2(
      no_components,
      c_MultiSips,
      x_adsorpt_integral_comp1[ind, :])
       "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";
    (p_total_inv_comp1[ind],y_i_inv_comp1[ind, :]) =
      Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse(
      no_components,
      c_MultiSips,
      x_adsorpt_integral_comp1[ind, :])
      "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";

    x_adsorpt_integral_comp2[ind,2] = (x_adsorpt[2])/(no_integral)*(ind);
//     x_adsorpt_integral_comp2[ind,:] =
//       SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total_inv_comp2[ind], y_i_inv_comp2[ind,:])
//       "Equilibrium loadings of all components";
//      (,) =
//        SurfaceApproach.SipsIsotherm_inverse(no_components, c_MultiSips, x_adsorpt, p_total, y_i)
//        "p_total_inv_comp2_inv[ind], y_i_inv_comp2_inv[ind,:]";
     (p_total_inv_comp2_inv[ind], y_i_inv_comp2_inv[ind,:]) =
      WorkingPair.WillBeRemovedSoon.SipsIsotherm_inverse_n2(
      no_components,
      c_MultiSips,
      x_adsorpt_integral_comp2[ind, :])
       "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";

  end for;

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end Test_Sips1;

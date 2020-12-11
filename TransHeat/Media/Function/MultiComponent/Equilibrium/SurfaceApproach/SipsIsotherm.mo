within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm
  "Multi-Sips isotherm"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Integer no_components
    "Number of components"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[3,no_components] c
    "Coefficients of Multi-Sips isotherm"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real[no_components] x_adsorpt(min=0, unit="1")
    "Loadings in kg_i/kg_sor"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.MoleFraction[no_components] y_i_=
    cat(1, y_i, {1-sum(y_i)})
    "Mole fractions of all components in vapor or gas phase";
  Modelica.SIunits.Pressure[no_components] p_i=
    p_total .* y_i_
    "Partial pressures of all components";

  Real[no_components] numerator_i
    "Numerators";
  Real denominator
    "Denominator required to calculate equilibrium loadings of all components";

algorithm
  //
  // Calculate denominator
  //
  denominator := 1
    "Start value of denominator";

  for ind_comp in 1:no_components loop
     p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
       "Limiter to avoid division by zero";

    numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
      p_i[ind_comp] ^(1/c[3,ind_comp])
      "Numerators";

    denominator := denominator +
      c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
      "Denominator depends on all components";
  end for;

  //
  // Calculate equilibrium loadings
  //
  x_adsorpt := numerator_i  ./ denominator
    "Calculate equilibrium loadings of all components";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end SipsIsotherm;

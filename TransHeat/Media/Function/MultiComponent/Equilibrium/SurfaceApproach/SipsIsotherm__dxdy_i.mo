within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm__dxdy_i
  "Derivative of Multi-Sips isotherm with respect to independent vapor mole
   fractions at constant total pressure and temperature"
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
  output Real[no_components,no_components-1] dx_adsorpt_dy_i(
    unit="kg.mol/(kg.mol)")
    "Derivatives of loadings wrt. independent molar fractions in kg.mol/kg/mol"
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

  Real[no_components,no_components-1] dnumerator_i_dy_i
    "Derivatives of numerators wrt. independent molar fractions";
  Real ddenominator_dy_i[no_components-1]
    "Derivative of denominator wrt. independent molar fractions";

algorithm
  //
  // Calculate numerators and denominator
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
  // Calculate partial derivatives of numerators:
  // Varies for both components and independent mole fractions
  //
  dnumerator_i_dy_i := zeros(no_components,no_components-1)
    "Most derivatives are zero";

  for ind_comp in 1:no_components loop
    if ind_comp < no_components then
      // Derivatives for independent components
      //
      dnumerator_i_dy_i[ind_comp,ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
        p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * p_total / c[3,ind_comp]
        "Derivatives of numerators wrt. independent molar fractions";

    else
      // Derivatives for dependent component
      //
      for ind_y_i in 1:no_components-1 loop
        dnumerator_i_dy_i[ind_comp,ind_y_i] := -c[1,ind_comp] * c[2,ind_comp] *
          p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * p_total / c[3,ind_comp]
          "Derivatives of numerators wrt. independent molar fractions";

      end for;
    end if;
  end for;

  //
  // Calculate partial derivatives of denominator:
  // Identical for all components but varies with independent mole fractions
  //
  ddenominator_dy_i := zeros(no_components-1)
    "Start value if derivatives of denominator wrt. independent mole fractions";

  for ind_y_i in 1:no_components-1 loop
    ddenominator_dy_i[ind_y_i] := ddenominator_dy_i[ind_y_i] +
      c[2,ind_y_i] * p_i[ind_y_i] ^(1/c[3,ind_y_i] - 1) *
      p_total / c[3,ind_y_i] -
      c[2,no_components] * p_i[no_components] ^(1/c[3,no_components] - 1) *
      p_total / c[3,no_components]
      "Derivative of denominator wrt. independent molar fractions";
  end for;

  //
  // Calculate derivatives of loadings wrt. independent mole fractions
  //
  for ind_comp in 1:no_components loop
    for ind_y_i in 1:no_components-1 loop
      dx_adsorpt_dy_i[ind_comp,ind_y_i] :=
        (dnumerator_i_dy_i[ind_comp,ind_y_i] * denominator -
         numerator_i[ind_comp] * ddenominator_dy_i[ind_y_i]) ./ denominator^2
        "Derivatives of loadings wrt. independent molar fractions";
    end for;
  end for;

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end SipsIsotherm__dxdy_i;

within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm__dxdT
  "Derivative of Multi-Sips isotherm with respect to temperature at constant
   total pressure and vapor mole fractions"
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
  input Real[3,no_components] dc_dT
    "Derivatives of coefficients of Multi-Sips isotherm wrt. temperature"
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
  output Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature in kg/kg/K"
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

  Real[no_components] dnumerator_i_dT
    "Derivatives of numerators wrt. temperature";
  Real ddenominator_dT
    "Derivative of denominator wrt. temperature";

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
  // Calculate partial derivatives
  //
  ddenominator_dT := 0
    "Start value if derivative of denominator wrt. total pressure";

  for ind_comp in 1:no_components loop
    dnumerator_i_dT[ind_comp] :=
      (numerator_i[ind_comp] / c[1,ind_comp]) * dc_dT[1,ind_comp] +
      (numerator_i[ind_comp] / c[2,ind_comp]) * dc_dT[2,ind_comp] +
      (-numerator_i[ind_comp] * log(p_i[ind_comp]) / c[3,ind_comp]^2) *
       dc_dT[3,ind_comp]
      "Derivatives of numerators wrt. temperature";

    ddenominator_dT := ddenominator_dT +
      (p_i[ind_comp] ^(1/c[3,ind_comp])) * dc_dT[2,ind_comp] +
      (-c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp]) * log(p_i[ind_comp]) /
       c[3,ind_comp]^2) * dc_dT[3,ind_comp]
      "Derivative of denominator wrt. total pressure";
  end for;

  //
  // Calculate derivatives of loadings wrt. total pressure
  //
  dx_adsorpt_dT := (dnumerator_i_dT.* denominator .-
    numerator_i.* ddenominator_dT) ./ denominator^2
    "Calculate derivatives of loadings wrt. total pressure";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end SipsIsotherm__dxdT;

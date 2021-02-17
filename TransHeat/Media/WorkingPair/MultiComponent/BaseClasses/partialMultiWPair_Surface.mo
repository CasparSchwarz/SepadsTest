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
  parameter Integer no_multi_coefficients = 1
    "Number of coefficients required by multi-component isotherm equation"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);
  parameter Integer no_single_coefficients = 1
    "Number of coefficients required by single component isotherm equation"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                Evaluate=true,
                HideResult = true);

  replaceable function func_multi_x_pyT =
    Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm
    constrainedby Function.MultiComponent.BaseClasses.partialSurfaceFunction
    "Classical form of multi-component isotherm: Calculates x_adsorpt from 
     p_total, y_i and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);
  replaceable function func_multi_py_xT =
    Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse
    constrainedby
    Function.MultiComponent.BaseClasses.partialSurfaceFunction_inverse
    "Inverse form of multi-component isotherm: Calculates p_total and y_i from 
     x_adsorpt and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);

  replaceable function func_multi_dx_dp_pyT =
    Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdp
    constrainedby Function.MultiComponent.BaseClasses.partialSurfaceFunction
    "Classical form of multi-component isotherm: Calculates partial derivative 
     of x_adsorpt wrt. p_total from p_total, y_i and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);
  replaceable function func_multi_dx_dy_pyT =
    Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i
    constrainedby Function.MultiComponent.BaseClasses.partialSurfaceFunction
    "Classical form of multi-component isotherm: Calculates partial derivative 
     of x_adsorpt wrt. y_i from p_total, y_i and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);
  replaceable function func_multi_dx_dT_pyT =
    Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm__dxdT
    constrainedby Function.MultiComponent.BaseClasses.partialSurfaceFunction_dT
    "Classical form of multi-component isotherm: Calculates partial derivative 
     of x_adsorpt wrt. T_adsorpt from p_total, y_i and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);

  replaceable function func_single_dx_dp_pT =
    Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp
    constrainedby Function.SingleComponent.BaseClasses.partialSurfaceFunction
    "Classical form of single component isotherms: Calculates partial derivative 
     of x_adsorpt wrt. p_adsorpt from p_adsorpt and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);
  replaceable function func_single_dx_dT_pT =
    Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT
    constrainedby
    Function.SingleComponent.BaseClasses.partialSurfaceFunction_dT
    "Classical form of single component isotherms: Calculates partial derivative 
     of x_adsorpt wrt. T_adsorpt from p_adsorpt and T_adsorpt"
    annotation (Dialog(tab="General", group="Equilibrium Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult = true);


  replaceable model MediaModel =
    BaseClasses.partialMultiMediaModel_Surface
    constrainedby BaseClasses.partialMultiMediaModel_Surface
    "Model containing media models to calculate fluid properties required by 
     adsorption equilibrium model"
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


  parameter Boolean use_du_avgi_dxj = true
    " = true, if partial derivatives of average internal energies (i.e.,
     x_adsorpt_i*u_avg_adsorpt_i) wrt. loadings x_adsorpt_j at constant
     temperature T_adsorpt are calculated (i.e., numerically)"
    annotation (Dialog(tab = "Advanced", group = "Derivatives"),
                Evaluate=true,
                HideResult = true);
  parameter Boolean use_du_avgi_dxj_diag = false
    " = true, if partial derivatives of average internal energies (i.e.,
     x_adsorpt_i*u_avg_adsorpt_i) wrt. loadings x_adsorpt_j at constant
     temperature T_adsorpt at diagonale of matrix are calculated numerically"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);
  parameter Integer no_integral = 100
    "Number of grid points for numerical integration (i.e., we use upper sums
      for reasons onf simplicity)"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);
  parameter Real dx_adsorpt = 1e-6
    "Infiniteseminal change of loadings to calculate numerical darivatives"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);

  //
  // Instanziation of models
  //
  MediaModel mediaModel(
    final p_adsorpt=if use_stateLimiter then
      {max(p_min[ind], p_adsorpt[ind]) for ind in 1:no_components} else
      p_adsorpt,
    final T_adsorpt=T_adsorpt,
    final p_adsorpt_pxj=p_i_pxj,
    final p_adsorpt_mxj=p_i_mxj,
    final calculate_caloric_properties=calculate_caloric_properties,
    final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
    final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
    final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
    final cp_adsorpt_fixed=cp_adsorpt_fixed,
    final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
    final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
    final avoid_events=avoid_events,
    final no_components=no_components,
    final use_du_avgi_dxj=use_du_avgi_dxj,
    final use_du_avgi_dxj_diag=use_du_avgi_dxj_diag,
    final no_integral=no_integral)
    "Model containing media models to calculate fluid properties required by 
     adsorption equilibrium models"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of parameters
  //
protected
  Real[no_multi_coefficients,no_components] c_multi_isotherm
    "Temperature-dependent coefficients of Multi-Sips isotherm"
    annotation (HideResult = true);
  Real[no_multi_coefficients,no_components] dc_multi_isotherm_dT
    "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature"
    annotation (HideResult = true);

  Modelica.SIunits.Pressure p_total(start=p_total_start) = sum(p_adsorpt)
    "Total equilibrium pressure"
    annotation (HideResult = true);
  Modelica.SIunits.MoleFraction[no_components-1] y_i(start=y_i_start)=
     p_adsorpt[1:no_components-1] ./ p_total
    "Mole fractions of independent components in vapor or gas phase"
    annotation (HideResult = true);


  Real[no_single_coefficients,no_components] c_single_isotherm
    "Temperature-dependent coefficients of Toth isotherm"
    annotation (HideResult = true);
  Real[no_single_coefficients,no_components] dc_single_isotherm_dT
    "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
    annotation (HideResult = true);


  Real[no_integral,no_components,no_components] x_adsorpt_pxj(final unit="kg/kg")
    "Loadings of adsorpts (i.e., equilirium loadings in kg_adsorpt_i/kg_sorbent)
    + dx_j"
    annotation (HideResult = true);
  Real[no_integral,no_components,no_components] x_adsorpt_mxj(final unit="kg/kg")
    "Loadings of adsorpts (i.e., equilirium loadings in kg_adsorpt_i/kg_sorbent)
    - dx_j"
    annotation (HideResult = true);

  Modelica.SIunits.Pressure[no_integral,no_components,1] p_total_pxj
    "Total equilibrium pressures at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Modelica.SIunits.Pressure[no_integral,no_components,1] p_total_mxj
    "Total equilibrium pressures at x_adsorpt_j - dx_j"
    annotation (HideResult = true);

  Modelica.SIunits.MoleFraction[no_integral,no_components,no_components-1] y_i_pxj(
    each final min=-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Modelica.SIunits.MoleFraction[no_integral,no_components,no_components-1] y_i_mxj(
    each final min=-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j - dx_j"
    annotation (HideResult = true);

  Modelica.SIunits.Pressure[no_integral,no_components,no_components] p_i_pxj
    "Equilibrium pressures at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Modelica.SIunits.Pressure[no_integral,no_components,no_components] p_i_mxj
    "Equilibrium pressures at x_adsorpt_j - dx_j"
    annotation (HideResult = true);


  Modelica.SIunits.SpecificEnthalpy[no_integral,no_components,no_components]
    dh_ads_pxj
    "Adsorption enthalpies at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Modelica.SIunits.SpecificEnthalpy[no_integral,no_components,no_components]
    dh_ads_mxj
    "Adsorption enthalpies at x_adsorpt_j - dx_j"
    annotation (HideResult = true);

  Real[no_integral,no_components,no_components] u_adsorpt_pxj
    "Internal energies of adsorpts at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Real[no_integral,no_components,no_components] u_adsorpt_mxj
    "Internal energies of adsorpts at x_adsorpt_j - dx_j"
    annotation (HideResult = true);

  Real[no_components,no_components] u_avg_adsorpt_pxj
    "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
     at x_adsorpt_j + dx_j"
    annotation (HideResult = true);
  Real[no_components,no_components] u_avg_adsorpt_mxj
    "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
     at x_adsorpt_j - dx_j"
    annotation (HideResult = true);

  Real[no_components,no_components] du_avg_adsorpt_dx_j
    "Partial derivatives of average internal energies of adsorpts (i.e, 
     x_adsorpt*u_avg_adsorpt) wrt. loading x_adsorpt_j"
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
  h_sorptive = mediaModel.h_sorptive
    "Specific enthalpy of sorptive";
  v_adsorpt = mediaModel.v_adsorpt
    "Specific volume of adsorpt";
  cp_adsorpt = mediaModel.cp_adsorpt
    "Specific heat capacity of adsorpt";

  //
  // Check for form of isotherm
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form (i.e., x_i(p_i,T_adsorpt))
    //
    x_adsorpt = func_multi_x_pyT(no_components, c_multi_isotherm, p_total, y_i)
      "Calculate equlibrium loadings of all components";

  else
    //
    // Inverse form (i.e., p_i(x_i,T_adsorpt))
    //
    (p_total, y_i) = func_multi_py_xT(no_components, c_multi_isotherm, x_adsorpt)
      "Calculate equlibrium pressures of all components";

  end if;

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

  if use_singleAdsorptionEnthalpy then
    //
    // Clausius-Clapeyron approach applied to single compoent isotherms
    //
    for ind_comp in 1:no_components loop
      dh_ads[ind_comp] =if calculate_caloric_properties then
        Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
        R_adsorpt[ind_comp],
        p_adsorpt[ind_comp],
        T_adsorpt,
        func_single_dx_dT_pT(p_adsorpt[ind_comp], c_single_isotherm[:,ind_comp],
          dc_single_isotherm_dT[:,ind_comp]),
        func_single_dx_dp_pT(p_adsorpt[ind_comp],
          c_single_isotherm[:,ind_comp])) else -1
        "Calculation of specific adsorption enthalpy";
    end for;

  else
    //
    // Clausius-Clapeyron approach applied to multi-compoent isotherm
    //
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
        func_multi_dx_dp_pyT(
          no_components,
          c_multi_isotherm,
          p_total,
          y_i),
        func_multi_dx_dy_pyT(
          no_components,
          c_multi_isotherm,
          p_total,
          y_i),
        func_multi_dx_dT_pyT(
          no_components,
          c_multi_isotherm,
          dc_multi_isotherm_dT,
          p_total,
          y_i)) else fill(-1, no_components)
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
        func_multi_dx_dp_pyT(
          no_components,
          c_multi_isotherm,
          p_total,
          y_i),
        func_multi_dx_dy_pyT(
          no_components,
          c_multi_isotherm,
          p_total,
          y_i),
        func_multi_dx_dT_pyT(
          no_components,
          c_multi_isotherm,
          dc_multi_isotherm_dT,
          p_total,
          y_i)) else fill(-1, no_components)
        "Calculation of specific adsorption enthalpy";

    end if;

  end if;

  //
  // Calculate partial derivatives of average internal energy
  //
  if calculate_caloric_properties then
    for ind_row in 1:no_components loop
      for ind_col in 1:no_components loop
        if ind_row == ind_col and not use_du_avgi_dxj_diag then
          //
          // Diagonale of matrix
          //
          du_avg_dx_T[1+ind_row,ind_col] = u_adsorpt[ind_row]
            "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loading of
             x_adsorpt itself is u_adsorpt";

        else
          //
          // Other values of matrix
          //
          if use_du_avgi_dxj then
            du_avg_dx_T[1+ind_row,ind_col] =
              du_avg_adsorpt_dx_j[ind_row, ind_col]
              "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other 
               loadings of  x_adsorpt is zero";

          else
            du_avg_dx_T[1+ind_row,ind_col] = 0
              "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other 
               loadings of  x_adsorpt is zero";

          end if;

        end if;
      end for;
    end for;

  else
    du_avg_dx_T[2:no_components+1,:] = fill(-1, no_components, no_components)
      "Partial derivatives of x_adsorpt*u_avg_adsorpt wrt. to loadings of 
       x_adsorpt are not needed";

  end if;

  if calculate_caloric_properties and use_du_avgi_dxj then
    //
    // Calculate loadings required to calculate grid points for numerical
    // integration
    //
    for ind_parDer in 1:no_components loop
      for ind_comp in 1:no_components loop
        if not ind_parDer == ind_comp then
          //
          // Set constant values for loadings that do not change
          //
          x_adsorpt_pxj[:,ind_parDer,ind_comp] =
            fill(x_adsorpt[ind_comp], no_integral)
            "For partial derivative wrt. loading x_adsorpt_i, other loadings
             x_adsorpt_j are constant";

          x_adsorpt_mxj[:,ind_parDer,ind_comp] =
            fill(x_adsorpt[ind_comp], no_integral)
            "For partial derivative wrt. loading x_adsorpt_i, other loadings
             x_adsorpt_j are constant";

        else
          //
          // Calculate grid points with equidistant distances
          //
          for ind_grid in 1:no_integral loop
            x_adsorpt_pxj[ind_grid,ind_parDer,ind_comp]=
              max((x_adsorpt[ind_comp]+dx_adsorpt) / (no_integral) * (ind_grid),
                  Modelica.Constants.small)
              "Loadings of adsorpts + dx_j";

            x_adsorpt_mxj[ind_grid,ind_parDer,ind_comp]=
              max((x_adsorpt[ind_comp]-dx_adsorpt) / (no_integral) * (ind_grid),
                  Modelica.Constants.small)
              "Loadings of adsorpts - dx_j";

          end for;
        end if;
      end for;
    end for;

    //
    // Calculate total pressures and mole fractions independent components
    //
    for ind_grid in 1:no_integral loop
      for ind_parDer in 1:no_components loop
        (p_total_pxj[ind_grid,ind_parDer,1], y_i_pxj[ind_grid,ind_parDer,:]) =
          func_multi_py_xT(no_components, c_multi_isotherm,
          x_adsorpt_pxj[ind_grid,ind_parDer,:])
          "Properties at x_adsorpt_j + dx_j";

        (p_total_mxj[ind_grid,ind_parDer,1], y_i_mxj[ind_grid,ind_parDer,:]) =
          func_multi_py_xT(no_components, c_multi_isotherm,
          x_adsorpt_mxj[ind_grid,ind_parDer,:])
          "Properties at x_adsorpt_j - dx_j";

      end for;
    end for;

    //
    // Calculate partial pressures required to calculate fluid properties for
    // numerical integration
    //
    for ind_parDer in 1:no_components loop
      for ind_comp in 1:no_components loop
        for ind_grid in 1:no_integral loop
          if not ind_comp == no_components then
            //
            // Independent components
            //
            p_i_pxj[ind_grid,ind_parDer,ind_comp] = if use_stateLimiter then
              max(p_min[ind_comp], y_i_pxj[ind_grid,ind_parDer,ind_comp] *
              p_total_pxj[ind_grid,ind_parDer,1]) else
              y_i_pxj[ind_grid,ind_parDer,ind_comp] *
              p_total_pxj[ind_grid,ind_parDer,1]
            "Equilibrium pressures of adsorpts + dx_j";

            p_i_mxj[ind_grid,ind_parDer,ind_comp] =if use_stateLimiter then
              max(p_min[ind_comp], y_i_mxj[ind_grid,ind_parDer,ind_comp] *
              p_total_mxj[ind_grid,ind_parDer,1]) else
              y_i_mxj[ind_grid,ind_parDer,ind_comp] *
              p_total_mxj[ind_grid,ind_parDer,1]
            "Equilibrium pressures of adsorpts + dx_j";

          else
            //
            // Dependent components
            //
            p_i_pxj[ind_grid,ind_parDer,ind_comp] = if use_stateLimiter then
              max(p_min[ind_comp], (1-sum(y_i_pxj[ind_grid,ind_parDer,:])) *
              p_total_pxj[ind_grid,ind_parDer,1]) else
             (1-sum(y_i_pxj[ind_grid,ind_parDer,:])) *
              p_total_pxj[ind_grid,ind_parDer,1]
            "Equilibrium pressures of adsorpts + dx_j";

            p_i_mxj[ind_grid,ind_parDer,ind_comp] = if use_stateLimiter then
              max(p_min[ind_comp], (1-sum(y_i_mxj[ind_grid,ind_parDer,:])) *
              p_total_mxj[ind_grid,ind_parDer,1]) else
             (1-sum(y_i_mxj[ind_grid,ind_parDer,:])) *
              p_total_mxj[ind_grid,ind_parDer,1]
            "Equilibrium pressures of adsorpts + dx_j";

          end if;
        end for;
      end for;
    end for;

    //
    // Calculate specific adsorption enthalpies required to calculate specific
    // enthalpies of adsorpts
    //
    for ind_parDer in 1:no_components loop
      for ind_grid in 1:no_integral loop
        if use_singleAdsorptionEnthalpy then
          //
          // Clausius-Clapyeron approach applied to single component isotherms
          //
          for ind_comp in 1:no_components loop
            dh_ads_pxj[ind_grid,ind_parDer,ind_comp] =
              Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
              R_adsorpt[ind_comp],
              p_adsorpt[ind_comp],
              T_adsorpt,
              func_single_dx_dT_pT(p_i_pxj[ind_grid,ind_parDer,ind_comp],
                c_single_isotherm[:,ind_comp],
                dc_single_isotherm_dT[:,ind_comp]),
              func_single_dx_dp_pT(p_i_pxj[ind_grid,ind_parDer,ind_comp],
                c_single_isotherm[:,ind_comp]))
              "Calculation of specific adsorption enthalpies at adsorpts + dx_j";

            dh_ads_mxj[ind_grid,ind_parDer,ind_comp] =
              Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
              R_adsorpt[ind_comp],
              p_adsorpt[ind_comp],
              T_adsorpt,
              func_single_dx_dT_pT(p_i_mxj[ind_grid,ind_parDer,ind_comp],
                c_single_isotherm[:,ind_comp],
                dc_single_isotherm_dT[:,ind_comp]),
              func_single_dx_dp_pT(p_i_mxj[ind_grid,ind_parDer,ind_comp],
                c_single_isotherm[:,ind_comp]))
              "Calculation of specific adsorption enthalpies at adsorpts - dx_j";

          end for;

        else
          //
          // Clausius-Clapyeron approach applied to multi-component isotherm
          //
          if no_components == 2 then
            //
            // Explicit solution without matrix-operations: Faster
            //
            dh_ads_pxj[ind_grid,ind_parDer,:] =
              Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_binaryMixture(
              no_components,
              R_adsorpt,
              p_total_pxj[ind_grid, ind_parDer, 1],
              y_i_pxj[ind_grid, ind_parDer, :],
              T_adsorpt,
              func_multi_dx_dp_pyT(
                no_components,
                c_multi_isotherm,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dy_pyT(
                no_components,
                c_multi_isotherm,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dT_pyT(
                no_components,
                c_multi_isotherm,
                dc_multi_isotherm_dT,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]))
              "Calculation of specific adsorption enthalpies at adsorpts + dx_j";

            dh_ads_mxj[ind_grid,ind_parDer,:] =
              Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_binaryMixture(
              no_components,
              R_adsorpt,
              p_total_mxj[ind_grid, ind_parDer, 1],
              y_i_mxj[ind_grid, ind_parDer, :],
              T_adsorpt,
              func_multi_dx_dp_pyT(
                no_components,
                c_multi_isotherm,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dy_pyT(
                no_components,
                c_multi_isotherm,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dT_pyT(
                no_components,
                c_multi_isotherm,
                dc_multi_isotherm_dT,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]))
              "Calculation of specific adsorption enthalpies at adsorpts - dx_j";

          else
            //
            // Calculation with matrix-operation: Slower but valid in general
            //
            dh_ads_pxj[ind_grid,ind_parDer,:] =
              Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
              no_components,
              R_adsorpt,
              p_total_pxj[ind_grid, ind_parDer, 1],
              y_i_pxj[ind_grid, ind_parDer, :],
              T_adsorpt,
              func_multi_dx_dp_pyT(
                no_components,
                c_multi_isotherm,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dy_pyT(
                no_components,
                c_multi_isotherm,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dT_pyT(
                no_components,
                c_multi_isotherm,
                dc_multi_isotherm_dT,
                p_total_pxj[ind_grid, ind_parDer, 1],
                y_i_pxj[ind_grid, ind_parDer, :]))
              "Calculation of specific adsorption enthalpies at adsorpts + dx_j";

            dh_ads_mxj[ind_grid,ind_parDer,:] =
              Function.MultiComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
              no_components,
              R_adsorpt,
              p_total_mxj[ind_grid, ind_parDer, 1],
              y_i_mxj[ind_grid, ind_parDer, :],
              T_adsorpt,
              func_multi_dx_dp_pyT(
                no_components,
                c_multi_isotherm,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dy_pyT(
                no_components,
                c_multi_isotherm,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]),
              func_multi_dx_dT_pyT(
                no_components,
                c_multi_isotherm,
                dc_multi_isotherm_dT,
                p_total_mxj[ind_grid, ind_parDer, 1],
                y_i_mxj[ind_grid, ind_parDer, :]))
              "Calculation of specific adsorption enthalpies at adsorpts - dx_j";

          end if;

        end if;
      end for;
    end for;

    //
    // Calculate (average) internal energies of adsorpts and their partial
    // derivatives
    //
    for ind_parDer in 1:no_components loop
      for ind_grid in 1:no_integral loop
        u_adsorpt_pxj[ind_grid,ind_parDer,:] = if use_SpecVolumeAdsorpt then
          mediaModel.h_sorptive_pxj[ind_grid,ind_parDer,:] .-
          dh_ads_pxj[ind_grid,ind_parDer,:] .-
          p_i_pxj[ind_grid,ind_parDer,:] .*
          mediaModel.v_adsorpt_pxj[ind_grid,ind_parDer,:] else
          mediaModel.h_sorptive_pxj[ind_grid,ind_parDer,:] .-
          dh_ads_pxj[ind_grid,ind_parDer,:]
        "Internal energies of adsorpts at x_adsorpt_j + dx_j";

        u_adsorpt_mxj[ind_grid,ind_parDer,:] = if use_SpecVolumeAdsorpt then
          mediaModel.h_sorptive_mxj[ind_grid,ind_parDer,:] .-
          dh_ads_mxj[ind_grid,ind_parDer,:] .-
          p_i_mxj[ind_grid,ind_parDer,:] .*
          mediaModel.v_adsorpt_mxj[ind_grid,ind_parDer,:] else
          mediaModel.h_sorptive_mxj[ind_grid,ind_parDer,:] .-
          dh_ads_mxj[ind_grid,ind_parDer,:]
        "Internal energies of adsorpts at x_adsorpt_j - dx_j";

      end for;
    end for;

    for ind_comp in 1:no_components loop
      for ind_parDer in 1:no_components loop
        u_avg_adsorpt_pxj[ind_comp,ind_parDer] =
          sum(u_adsorpt_pxj[:,ind_parDer,ind_comp]) *
          max((x_adsorpt[ind_comp]+dx_adsorpt) / (no_integral),
          Modelica.Constants.small)
          "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
           at x_adsorpt_j + dx_j";

        u_avg_adsorpt_mxj[ind_comp,ind_parDer] =
          sum(u_adsorpt_mxj[:,ind_parDer,ind_comp]) *
          max((x_adsorpt[ind_comp]-dx_adsorpt) / (no_integral),
          Modelica.Constants.small)
          "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
           at x_adsorpt_j - dx_j";

        du_avg_adsorpt_dx_j[ind_comp,ind_parDer] = (
          u_avg_adsorpt_pxj[ind_comp,ind_parDer] -
          u_avg_adsorpt_mxj[ind_comp,ind_parDer]) / (2*dx_adsorpt)
          "Partial derivatives of average internal energies of adsorpts (i.e, 
           x_adsorpt*u_avg_adsorpt) wrt. loading x_adsorpt_j";

      end for;
    end for;

  else
    //
    // Loadings are not required
    //
    x_adsorpt_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Loadings of adsorpts + dx_j";
    x_adsorpt_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Loadings of adsorpts - dx_j";

    //
    // Total pressures and mole fractions independent components are not required
    //
    p_total_pxj[:,:,:] = fill(-1, no_integral,no_components,1)
    "Equilibrium pressures at x_adsorpt_j + dx_j";
    p_total_mxj[:,:,:] = fill(-1, no_integral,no_components,1)
    "Equilibrium pressures at x_adsorpt_j - dx_j";
    y_i_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j + dx_j";
    y_i_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components-1)
    "Equilibrium mole fractions of independent components at x_adsorpt_j - dx_j";

    //
    // Partial equilibrium pressures are not required
    //
    p_i_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Equilibrium pressures of adsorpts + dx_j";
    p_i_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Equilibrium pressures of adsorpts - dx_j";

    //
    // Adsorption enthalpies are not required
    //
    dh_ads_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
    "Adsorption enthalpies at x_adsorpt_j + dx_j";
    dh_ads_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
    "Adsorption enthalpies at x_adsorpt_j - dx_j";

    //
    // (Average) internal energies of adsorpts and their partial derivatives
    // are not needed
    //
    u_adsorpt_pxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Internal energies of adsorpts at x_adsorpt_j + dx_j";
    u_adsorpt_mxj[:,:,:] = fill(-1, no_integral,no_components,no_components)
      "Internal energies of adsorpts at x_adsorpt_j - dx_j";

    u_avg_adsorpt_pxj[:,:] = fill(-1, no_components,no_components)
      "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
       at x_adsorpt_j + dx_j";
    u_avg_adsorpt_mxj[:,:] = fill(-1, no_components,no_components)
      "Average internal energies of adsorpts (i.e, x_adsorpt*u_avg_adsorpt) 
       at x_adsorpt_j - dx_j";

    du_avg_adsorpt_dx_j[:,:] = fill(-1, no_components,no_components)
      "Partial derivatives of average internal energies of adsorpts (i.e, 
       x_adsorpt*u_avg_adsorpt) wrt. loading x_adsorpt_j";

  end if;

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
end partialMultiWPair_Surface;

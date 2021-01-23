within TransHeat.WillBeRemoved;
partial model partialLiquidFluidCell
  "Base model for all cell models using liquid fluids (i.e., incompressible fluids)"
  extends Components.Cells.BaseClasses.partialFluidCell(state_phxi=false,
      final steadyStateIndependentMass=true);

  //
  // Definition of variables
  //

  Real drho_dp_hxi(unit="s2/(m2)")
    "Partial derivative of density wrt pressure at constant h and xi";
  Real drho_dh_pxi(unit="kg.s2/(m5)")
    "Partial derivative of density wrt specific enthalpy at constant p and xi";
  Real[no_components-1] drho_dxi_ph(unit="kg/(m3)")
    "Partial derivative of density wrt independent mass fractions at constant 
     p and h";

  Real dv_dp_Txi(unit="m3/(kg.Pa)")
    "Partial derivative of specific volume wrt pressure at constant T and xi";
  Real dv_dT_pxi(unit="m3/(kg.K)")
    "Partial derivative of specific volume wrt temperature at constant p and xi";
  Real[no_components-1] dv_dxi_pT(unit="m3/(kg)")
    "Partial derivative of specific volume wrt independent mass fractions at 
     constant p and T";

  Real dh_dp_Txi(unit="J/(kg.Pa)")
    "Partial derivative of specific enthalpy wrt pressure at constant T and xi";
  Real dh_dT_pxi(unit="J/(kg.K)")
    "Partial derivative of specific enthalpy wrt temperature at constant p and xi";
  Real[no_components-1] dh_dxi_pT(unit="J/(kg)")
    "Partial derivative of specific enthalpy wrt independent mass fractions at 
     constant p and T";

equation
  //
  // Assertions
  //
  // a) no = 1 oder b) no > 1 and der(xi) = 0, which is steadyStateIndependentMasses

  //
  // Calculate partial derivatives that are known due to assumptions of
  // incompressible fluid
  //
  drho_dp_hxi = 0
    "Partial derivative of rho wrt p at constant h and xi: 0, since
     incompressible fluid";
  dv_dp_Txi = 0
    "Partial derivative of specific volume wrt p at constant T and xi: 0, since
     incompressible fluid";

  //
  // Calculate partial derivatives that are known due to assumptions of
  // pure or pseudo-pure fluid
  //
  drho_dxi_ph = fill(0,no_components-1)
    "Partial derivative of rho wrt xi at constant p and h: 0, since cell is
     only valid for single components or mixtures with constant independent
     mass fractions (i.e., der(xi)=0)";
  dv_dxi_pT = fill(0,no_components-1)
    "Partial derivative of v wrt xi at constant p and T: 0, since cell is
     only valid for single components or mixtures with constant independent
     mass fractions (i.e., der(xi)=0)";
  dh_dxi_pT = fill(0,no_components-1)
    "Partial derivative of h wrt xi at constant p and T: 0, since cell is
     only valid for single components or mixtures with constant independent
     mass fractions (i.e., der(xi)=0)";

  //
  // Mass balance
  //
  if not steadyStateOverallMass then
    if state_phxi then
      // drho_dtau = drho_dp_hxi*der(p) + drho_dh_pxi*der(h) + drho_dxi_ph*der(xi);
      drho_dtau = drho_dh_pxi*der(h)
        "Angenommene Vereinfachungen";
    else
//       drho_dtau = -rho^2 *
//         (dv_dp_Txi*der(p) + dv_dT_pxi*der(T) + dv_dxi_pT*der(xi));
      drho_dtau = -rho^2 * dv_dT_pxi*der(T)
        "Angenommene Vereinfachungen";
    end if;

  end if;

  //
  // Energy balance
  //
  if not steadyStateEnergy then
    if state_phxi then
       if neglectTermVp then
         du_dtau = der(h);
       else
         du_dtau = der(h) - 1/rho * der(p) + p/rho^2 * drho_dtau;
       end if;

    else
      if neglectTermVp then
        // du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T) + dh_dxi_pT * der(xi);
        du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T)
        "Angenommene Vereinfachungen";
      else
        // du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T) + dh_dxi_pT * der(xi)
        // -1/rho * der(p) + p/rho^2 * drho_dtau;
        du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T)
        -1/rho * der(p) + p/rho^2 * drho_dtau
        "Angenommene Vereinfachungen";
      end if;

    end if;

  end if;

//   if not steadyStateIndependentMass then
//     if state_phxi then
//       drho_dtau = drho_dp_hxi*der(p) + drho_dh_pxi*der(h) + drho_dxi_ph*der(xi);
//     else
//       drho_dtau = -rho^2 *
//         (dv_dp_Txi*der(p) + dv_dT_pxi*der(T) + dv_dxi_pT*der(xi));
//     end if;
//
//   end if;
//
//   //
//   // Energy balance
//   //
//   if not steadyStateEnergy then
//     if state_phxi then
//        if neglectTermVp then
//          du_dtau = der(h);
//        else
//          du_dtau = der(h) - 1/rho * der(p) - p * (-1/rho^2) * drho_dtau;
//        end if;
//
//     else
//       if neglectTermVp then
//         du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T) + dh_dxi_pT * der(xi);
//       else
//         du_dtau = dh_dp_Txi * der(p) + dh_dT_pxi * der(T) + dh_dxi_pT * der(xi)
//         -1/rho * der(p) - p * (-1/rho^2) * drho_dtau;
//       end if;
//
//     end if;
//
//   end if;
end partialLiquidFluidCell;

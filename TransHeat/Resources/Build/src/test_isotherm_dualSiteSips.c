//////////////////////////////////
// test_isotherm_dualSiteSips.c //
//////////////////////////////////
#include <stdlib.h>
#include "isotherm_dualSiteSips.h"


int main() {
	// Define parameter record for executing Dual-Site-Sips equation. Data for 
	// working pair "MOF CuBTC / Propane" is taken from:
	//
	// 	Lamia N. et al. Adsorption of propane propylene and isobutane on a 
	//	metal–organic framework: Molecular simulation and experiment. Chemical 
	//	Engineering Science 2009. 64(14): p. 3246-3259.
	//
	double isotherm_par[] = 
		{0.00007,0.00016,28700,34100,0.82,0.32,0.27384237,0.05027058,323};		


	// Define some input values for calculating equilibrium data
	//
	double p_Pa = 40000;
	double T_K = 373;
	
	
	// Calculate equilibrium data
	//
	double w_kgkg = isotherm_dualSiteSips_w_pT(p_Pa, T_K, isotherm_par);
	double p_Pa_inv = isotherm_dualSiteSips_p_wT(w_kgkg, T_K, isotherm_par);
	double T_K_inv = isotherm_dualSiteSips_T_pw(p_Pa, w_kgkg, isotherm_par);


	// Calculate derivatives
	//
	double dw_dp_func_kgkgPa = isotherm_dualSiteSips_dw_dp_pT(p_Pa, T_K,
		isotherm_par);
	double dw_dp_plus_kgkgPa = isotherm_dualSiteSips_w_pT(p_Pa+0.1, T_K,
		isotherm_par);
	double dw_dp_minus_kgkgPa = isotherm_dualSiteSips_w_pT(p_Pa-0.1, T_K,
		isotherm_par);
	double dw_dp_num_kgkgPa = (dw_dp_plus_kgkgPa - dw_dp_minus_kgkgPa)/0.2;
	
	double dw_dT_func_kgkgK = isotherm_dualSiteSips_dw_dT_pT(p_Pa, T_K,
		isotherm_par);
	double dw_dT_plus_kgkgK = isotherm_dualSiteSips_w_pT(p_Pa, T_K+0.1,
		isotherm_par);
	double dw_dT_minus_kgkgK = isotherm_dualSiteSips_w_pT(p_Pa, T_K-0.1,
		isotherm_par);
	double dw_dT_num_kgkgK = (dw_dT_plus_kgkgK - dw_dT_minus_kgkgK)/0.2;


	// Print calculated values
	//
	printf("\n\n##\n##\nSelected working pair is \"MOF CuBTC / Propane\".");	
	printf("\nSelected isotherm is \"Dual-Site-Sips\".");
	
	printf("\n\nFor T = %f K and p = %f Pa, equilibrium loading results in x = %f kg/kg.", 
		T_K, p_Pa, w_kgkg);
	printf("\nFor T = %f K and w = %f kg/kg, equilibrium pressure results in p = %f Pa.", 
		T_K, w_kgkg, p_Pa_inv);
	printf("\nFor p = %f Pa and w = %f kg/kg equilibrium temperature results in T = %f K.", 
		p_Pa, w_kgkg, T_K_inv);
		
	printf("\n\nFor T = %f K and p = %f Pa, analytical derivative of w with respect to p results in dw_dp = %f kg/kg/Pa.",
		T_K, p_Pa, dw_dp_func_kgkgPa);
	printf("\nFor T = %f K and p = %f Pa, numerical derivative of w with respect to p results in dw_dp = %f kg/kg/Pa.",
		T_K, p_Pa, dw_dp_num_kgkgPa);
	printf("\nFor T = %f K and p = %f Pa, analytical derivative of w with respect to T results in dw_dT = %f kg/kg/K.",
		T_K, p_Pa, dw_dT_func_kgkgK);
	printf("\nFor T = %f K and p = %f Pa, numerical derivative of w with respect to T results in dw_dT = %f kg/kg/K.",
		T_K, p_Pa, dw_dT_num_kgkgK);

    return EXIT_SUCCESS;	
}
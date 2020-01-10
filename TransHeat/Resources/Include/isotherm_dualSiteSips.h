/////////////////////////////
// isotherm_dualSiteSips.h //
/////////////////////////////
#ifndef isotherm_dualSiteSips_h
#define isotherm_dualSiteSips_h


///////////////////////
// Include libraries //
///////////////////////
#include <math.h>


/////////////////////////////
// Definition of constants //
/////////////////////////////
#ifndef IDEAL_GAS_CONSTANT
#define IDEAL_GAS_CONSTANT 8.314462618f
#endif


///////////////////////////////////////
// Definition of function prototypes //
///////////////////////////////////////
/*
 * General form of Dual-Site-Sips equation:
 * ----------------------------------------
 * 	w = w_A * [(b_A * p)^(1 / eta_A)] / [1 + (b_A * p)^(1 / eta_A)] +
 *      w_B * [(b_B * p)^(1 / eta_B)] / [1 + (b_B * p)^(1 / eta_B)]
 *
 * Temperature-dependent coefficients:
 * -----------------------------------
 * 	b_i = b_i_0 * exp(Q_i_st / (R * T) * (1 - T / T_0)) with i = A or B
 *
 * Possible inputs required by user:
 * ---------------------------------
 *	p: Pressure in Pa
 *	T: Temperature in K
 *	w: Loading in kg/kg
 *
 * Order of coefficients in JSON-file:
 * -----------------------------------
 *	isotherm_par[0]	-> b_A_0	-> in 1/Pa
 * 	isotherm_par[1] 	-> b_B_0	-> in 1/Pa
 * 	isotherm_par[2] 	-> Q_A_st	-> in J/mol
 * 	isotherm_par[3] 	-> Q_B_st	-> in J/mol
 * 	isotherm_par[4] 	-> eta_A	-> in -
 * 	isotherm_par[5] 	-> eta_B	-> in -
 * 	isotherm_par[6] 	-> w_A		-> in kg/kg
 * 	isotherm_par[7] 	-> w_B		-> in kg/kg
 * 	isotherm_par[8] 	-> T_0		-> in K
 *
 */
 

/*
 * isotherm_dualSiteSips_w_pT:
 * ---------------------------
 *
 * Calculates equilibrium loading w in kg/kg depending on equilibrium pressure
 * p in Pa and equilibrium temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dual-Site-Sips equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium loading in kg/kg.
 *
 * History:
 * --------
 *	11/23/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dualSiteSips_w_pT(double p_Pa, double T_K,
	double isotherm_par[]);


/*
 * isotherm_dualSiteSips_p_wT:
 * ---------------------------
 *
 * Calculates equilibrium pressure p in Pa depending on equilibrium loading w
 * in kg/kg and equilibrium temperature T in K.
 *
 * Parameters:
 * -----------
 *	double w_kgkg:
 *		Equilibrium loading in kg/kg.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dual-Site-Sips equation.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * Remarks:
 * --------
 *	Uses Newton-Raphson method for calculating equlibrium pressure.
 *
 * History:
 * --------
 *	11/23/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dualSiteSips_p_wT(double w_kgkg, double T_K, 
	double isotherm_par[]);


/*
 * isotherm_dualSiteSips_T_pw:
 * ---------------------------
 *
 * Calculates equilibrium temperature in K depending on equilibrium pressure p
 * in Pa and equilibrium loading w in kg/kg.
 *
 * Parameters:
 * -----------
 *	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double w_kgkg:
 *		Equilibrium loading in kg/kg.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dual-Site-Sips equation.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium temperature in K.
 *
 * Remarks:
 * --------
 *	Uses Newton-Raphson method for calculating equlibrium temperature.
 *
 * History:
 * --------
 *	11/23/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dualSiteSips_T_pw(double p_Pa, double w_kgkg, 
	double isotherm_par[]);
 

/*
 * isotherm_dualSiteSips_dw_dp_pT:
 * -------------------------------
 *
 * Calculates derivative of equilibrium loading w with respect to pressure p 
 * in kg/kg/Pa depending on equilibrium pressure p in Pa and equilibrium 
 * temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dual-Site-Sips equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. pressure in kg/kg/Pa.
 *
 * History:
 * --------
 *	11/23/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dualSiteSips_dw_dp_pT(double p_Pa, double T_K, 
	double isotherm_par[]);
 

/*
 * isotherm_dualSiteSips_dw_dT_pT:
 * -------------------------------
 *
 * Calculates derivative of equilibrium loading w with respect to temperature T
 * in kg/kg/K depending on equilibrium pressure p in Pa and equilibrium 
 * temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dual-Site-Sips equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. temperature in kg/kg/K.
 *
 * History:
 * --------
 *	11/23/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dualSiteSips_dw_dT_pT(double p_Pa, double T_K,
	double isotherm_par[]);

#endif
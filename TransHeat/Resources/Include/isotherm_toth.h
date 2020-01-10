/////////////////////
// isotherm_toth.h //
/////////////////////
#ifndef isotherm_toth_h
#define isotherm_toth_h


///////////////////////
// Include libraries //
///////////////////////
#include <math.h>


///////////////////////////////////////
// Definition of function prototypes //
///////////////////////////////////////
/*
 * General form of Toth equation:
 * ------------------------------
 * 	w = [w_s * b^m * p] / [1 + b^r * p^n]^(1/n)
 *
 * Temperature-dependent coefficients:
 * -----------------------------------
 * 	b = b0 * exp(q_star_R / T)
 * 	n = n0 + c/T
 *	r = if r<0 then n else r
 *
 * Possible inputs required by user:
 * ---------------------------------
 *	p: Pressure in Pa
 *	T: Temperature in K
 *	w: Loading in kg/kg
 *
 * Order of coefficients in JSON-file:
 * -----------------------------------
 *	isotherm_par[0]		-> b0		-> in 1/Pa
 * 	isotherm_par[1] 	-> c		-> in K
 * 	isotherm_par[2] 	-> m		-> in -
 * 	isotherm_par[3] 	-> n0		-> in -
 * 	isotherm_par[4] 	-> q_star_R	-> in K
 * 	isotherm_par[5] 	-> r		-> in -
 * 	isotherm_par[6] 	-> w_s		-> in kg/kg
 *
 */
 

/*
 * isotherm_toth_w_pT:
 * -------------------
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
 *		Array of doubles that contains coefficients of Toth equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium loading in kg/kg.
 *
 * History:
 * --------
 *	10/18/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/24/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_toth_w_pT(double p_Pa, double T_K, double isotherm_par[]);


/*
 * isotherm_toth_p_wT:
 * -------------------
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
 *		Array of doubles that contains coefficients of Toth equation.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * History:
 * --------
 *	10/18/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/24/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_toth_p_wT(double w_kgkg, double T_K, double isotherm_par[]);


/*
 * isotherm_toth_T_pw:
 * -------------------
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
 *		Array of doubles that contains coefficients of Toth equation.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium temperature in K.
 *
 * Remarks:
 * --------
 *	Uses Newton-Raphson method for calculating equilibrium temperature.
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/24/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_toth_T_pw(double p_Pa, double w_kgkg, double isotherm_par[]);


/*
 * isotherm_toth_dw_dp_pT:
 * -----------------------
 *
 * Calculates derivative of equilibrium loading w with respect to pressure 
 * p in kg/kg/Pa depending on equilibrium pressure p in Pa and equilibrium 
 * temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Toth equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. pressure in kg/kg/Pa.
 *
 * History:
 * --------
 *	11/24/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_toth_dw_dp_pT(double p_Pa, double T_K, double isotherm_par[]);


/*
 * isotherm_toth_dw_dT_pT:
 * -----------------------
 *
 * Calculates derivative of equilibrium loading w with respect to temperature 
 * T in kg/kg/K depending on equilibrium pressure p in Pa and equilibrium 
 * temperature in T K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Toth equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. temperature in kg/kg/K.
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/24/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_toth_dw_dT_pT(double p_Pa, double T_K, double isotherm_par[]);

#endif
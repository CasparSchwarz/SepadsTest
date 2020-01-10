/////////////////////////
// isotherm_langmuir.h //
/////////////////////////
#ifndef isotherm_langmuir_h
#define isotherm_langmuir_h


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
 * General form of Langmuir equation:
 * ----------------------------------
 * 	w = [w_s * K * p] / [1 + K * p]
 *
 * Temperature-dependent coefficients:
 * -----------------------------------
 * 	K = K0 * exp(delta_H / (R * T))
 *
 * Possible inputs required by user:
 * ---------------------------------
 *	p: Pressure in Pa
 *	T: Temperature in K
 *	w: Loading in kg/kg
 *
 * Order of coefficients in JSON-file:
 * -----------------------------------
 * 	isotherm_par[1] 	-> delta_H	-> in J/mol
 * 	isotherm_par[2] 	-> K0		-> in 1/Pa
 * 	isotherm_par[3] 	-> w_s		-> in kg/kg
 *
 */
 

/*
 * isotherm_langmuir_w_pT:
 * -----------------------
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
 *		Array of doubles that contains coefficients of Langmuir equation.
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
 *	11/23/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_langmuir_w_pT(double p_Pa, double T_K, double isotherm_par[]);


/*
 * isotherm_langmuir_p_wT:
 * -----------------------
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
 *		Array of doubles that contains coefficients of Langmuir equation.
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
 *	11/23/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_langmuir_p_wT(double w_kgkg, double T_K, double isotherm_par[]);


/*
 * isotherm_langmuir_T_pw:
 * -----------------------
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
 *		Array of doubles that contains coefficients of Langmuir equation.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium temperature in K.
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/23/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_langmuir_T_pw(double p_Pa, double w_kgkg,
	double isotherm_par[]);
 

/*
 * isotherm_langmuir_dw_dp_pT:
 * ---------------------------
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
 *		Array of doubles that contains coefficients of Langmuir equation.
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
double isotherm_langmuir_dw_dp_pT(double p_Pa, double T_K,
	double isotherm_par[]);
 

/*
 * isotherm_langmuir_dw_dT_pT:
 * ---------------------------
 *
 * Calculates derivative of equilibrium loading w with respect to temperature 
 * T in kg/kg/K depending on equilibrium pressure p in Pa and equilibrium 
 * temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Langmuir equation.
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
 *	11/23/2019, by Mirko Engelpracht:
 *		Updated units of coefficients to SI-units.
 *
 */
double isotherm_langmuir_dw_dT_pT(double p_Pa, double T_K,
	double isotherm_par[]);

#endif
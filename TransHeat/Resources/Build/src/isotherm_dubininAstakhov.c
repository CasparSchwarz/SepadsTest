////////////////////////////////
// isotherm_dubininAstakhov.c //
////////////////////////////////
#include "isotherm_dubininAstakhov.h"


/////////////////////////////
// Definition of functions //
/////////////////////////////
/*
 * General form of Dubinin-Astakhov equation:
 * ------------------------------------------
 * 	w = W * rho_l(T)
 *
 * Temperature-dependent coefficients:
 * -----------------------------------
 * 	W = W_0 * exp(-(A/E)^n)
 *	A = R * T * ln(p_sat(T)/p)
 *
 * Possible inputs required by user:
 * ---------------------------------
 *	p: Pressure in Pa
 *	T: Temperature in K
 *	w: Loading in kg/kg
 *	p_sat(T): Saturation pressure in Pa
 *	rho_l(T): Density of adsorpt in kg/m³
 *	dp_sat_dT(T): Derivative of vapour pressure wrt. temperature in Pa/K
 *	drho_l_dT(T): Derivative of saturated liquid density of adsorpt wrt.
 *		temperature in kg/m³/K
 *
 * Order of coefficients in JSON-file:
 * -----------------------------------
 *	isotherm_par[0]	-> E	-> in J/mol
 * 	isotherm_par[1] -> n	-> in -
 * 	isotherm_par[2] -> W_0	-> in m³/kg if flag >= 0 else in kg/kg
 * 	isotherm_par[3] -> flag	-> in -
 *
 */
 

/*
 * isotherm_dubininAstakhov_W_ARho:
 * --------------------------------
 *
 * Calculates equilibrium volumetric loading W in m³/kg depending on equilibrium
 * adsorption potential A in J/mol and saturated liquid density of adsorpt rho_l
 * in kg/m3.
 *
 * Parameters:
 * -----------
 * 	double A_Jmol:
 *		Equilibrium adsorption potential A in J/mol.
 * 	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt rho_l in kg/m3.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium volumetric loading W in m³/kg.
 *
 * Remarks:
 * --------
 *	Saturated liquid density of adsorpt is requird to calculate volumetric
 *	loading from characteristic curve in m3/kg when coefficients would directly
 *	return loading w in kg/kg. Therefore, function checks unit of coefficents
 *	by checking isotherm coefficient flag (i.e. isotherm_par[3]).
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/25/2019, by Mirko Engelpracht:
 *		Convertes units of coefficients to SI-units.
 *	08/01/2020, by Mirko Engelpracht:
 *		Convertes calculation approach such that output is always m3/kg.
 *
 */
double isotherm_dubininAstakhov_W_ARho(double A_Jmol, double rho_l_kgm3,
	double isotherm_par[]) {	
	// Calculate volumetric loading
	//
	double W = isotherm_par[2] * exp(-pow(A_Jmol / isotherm_par[0],
		isotherm_par[1]));
		
	// Check unit of volumetric loading
	//
	return (isotherm_par[3] < 0 ? W / rho_l_kgm3 : W);
}
 

/*
 * isotherm_dubininAstakhov_A_WRho:
 * --------------------------------
 *
 * Calculates equilibrium adsorption potential A in J/mol depending on 
 * equilibrium volumetric loading W in m³/kg and saturated liquid density of
 * adsorpt rho_l in kg/m3.
 *
 * Parameters:
 * -----------
 * 	double W_m3kg:
 *		Equilibrium volumetric loading W in m³/kg.
 * 	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt rho_l in kg/m3.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium adsorption potential A in J/mol.
 *
 * Remarks:
 * --------
 *	Saturated liquid density of adsorpt is requird to convert volumetric
 *	loading from characteristic curve to loading in kg/kg when needed.
 *	Therefore, function checks unit of coefficents by checking isotherm 
 *	coefficient flag (i.e. isotherm_par[3]).
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/25/2019, by Mirko Engelpracht:
 *		Convertes units of coefficients to SI-units.
 *	08/01/2020, by Mirko Engelpracht:
 *		Convertes calculation approach such that W is changed internally
 *		to unit that is required by isotherm coefficents.
 *
 */
double isotherm_dubininAstakhov_A_WRho(double W_m3kg, double rho_l_kgm3,
	double isotherm_par[]) {
	// Check unit of volumetric loading
	//
	double W = (isotherm_par[3] < 0 ? W_m3kg * rho_l_kgm3 : W_m3kg);
	
	// Calculate adsorption potential
	//
	return isotherm_par[0] * pow(-log(W / isotherm_par[2]), 1/isotherm_par[1]);
}
 

/*
 * isotherm_dubininAstakhov_w_pTpsatRho:
 * -------------------------------------
 *
 * Calculates equilibrium loading w in kg/kg depending on equilibrium pressure
 * p in Pa, equilibrium temperature T in K, saturation pressure p_Sat in Pa and 
 * saturated liquid density of adsorpt rho_l in kg/m³.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 * 	double p_sat_Pa:
 *		Saturation pressure in Pa.
 *	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt in kg/m³.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium loading in kg/kg.
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/25/2019, by Mirko Engelpracht:
 *		Convertes units of coefficients to SI-units.
 *
 */
double isotherm_dubininAstakhov_w_pTpsatRho(double p_Pa, double T_K, 
	double p_sat_Pa, double rho_l_kgm3, double isotherm_par[]) {
	// Calculate temperature-dependent coefficients
	//
	double A_Jmol = IDEAL_GAS_CONSTANT * T_K * log(p_sat_Pa / p_Pa);
	double W_m3kg = isotherm_dubininAstakhov_W_ARho(A_Jmol, rho_l_kgm3,
		isotherm_par);
	
	// Calculate loading
	//
	return W_m3kg*rho_l_kgm3;
}
 
 
/*
 * isotherm_dubininAstakhov_p_wTpsatRho:
 * -------------------------------------
 *
 * Calculates equilibrium pressure p in Pa depending on equilibrium loading w in
 * kg/kg, equilibrium temperature T in K, saturation pressure p_Sat in Pa and 
 * saturated liquid density of adsorpt rho_l in kg/m³.
 *
 * Parameters:
 * -----------
 * 	double w_kgkg:
 *		Equilibrium loading in kg/kg.
 *	double T_K:
 *		Equilibrium temperature in K.
 * 	double p_sat_Pa:
 *		Saturation pressure in Pa.
 *	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt in kg/m³.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium pressure in Pa.
 *
 * History:
 * --------
 *	10/20/2019, by Mirko Engelpracht:
 *		First implementation.
 *	11/25/2019, by Mirko Engelpracht:
 *		Convertes units of coefficients to SI-units.
 *
 */
double isotherm_dubininAstakhov_p_wTpsatRho(double w_kgkg, double T_K, 
	double p_sat_Pa, double rho_l_kgm3, double isotherm_par[]) {	
	// Calculate temperature-dependent coefficients depending on flag
	//
	double W_m3kg = w_kgkg/ rho_l_kgm3;
	double A_Jmol = isotherm_dubininAstakhov_A_WRho(W_m3kg, rho_l_kgm3,
		isotherm_par);
	
	// Calculate pressure
	//
	return p_sat_Pa / exp(A_Jmol / (IDEAL_GAS_CONSTANT * T_K));
}


/*
 * isotherm_dubininAstakhov_T_pwpsatRho:
 * -------------------------------------
 *
 * Calculates equilibrium temperature T in K depending on equilibrium pressure
 * in Pa, equilibrium loading w in kg/kg and function pointers for saturation
 * pressure p_Sat in Pa, saturated liquid density of adsorpt rho_l in kg/m³,
 * derivative of vapour pressure wrt. temperature and derivative of saturated
 * liquid density of adsorpot wrt. temperature.
 *
 * Parameters:
 * -----------
 *	double p_Pa:
 *		Equilibrium pressure in Pa.
 * 	double w_kgkg:
 *		Equilibrium loading in kg/kg.
 *	double (*p_sat_T_PaK)(double T_K, double p_sat_par[]):
 *		Function pointer for vapour pressure wrt. temperature.
 *	double (*rho_l_T_kgm3K)(double T_K, double rho_l_par[]):
 *		Function pointer for saturated liquid density of adsorpt.
 *	double (*dp_sat_dT_PaK)(double T_K, double p_sat_par[]):
 *		Function pointer for derivative of vapour pressure wrt. temperature.
 *	double (*drho_l_dT_kgm3K)(double T_K, double rho_l_par[]):
 *		Function pointer for derivative of saturated liquid density of adsorpt
 *		wrt. temperature.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients for saturated liquid 
 *		density of adsorpt.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium temperature in K.
 *
 * History:
 * --------
 *	11/25/2019, by Mirko Engelpracht:
 *		First implementation.
 *	01/07/2020, by Mirko Engelpracht:
 *		Implemented function pointers for correct calculation of T.
 *
 */
double isotherm_dubininAstakhov_T_pwpsatRho(double p_Pa, double w_kgkg,
	double (*p_sat_T_Pa)(double T_K, double p_sat_par[]),
	double (*rho_l_T_kgm3)(double T_K, double rho_l_par[]), 
	double (*dp_sat_dT_PaK)(double T_K, double p_sat_par[]),
	double (*drho_l_dT_kgm3K)(double T_K, double rho_l_par[]),
	double isotherm_par[], double p_sat_par[], double rho_l_par[]) {
	// Check if function pointers are NULL
	//
	if (p_sat_T_Pa == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nRefrigerant functions p_sat_T is not implemented.");
		printf("\nReturn -1 for function call of \"isotherm_dubininAstakhov_T_pwpsatRho\".");
		return -1;
	}
	if (rho_l_T_kgm3 == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nRefrigerant functions rho_l_T is not implemented.");
		printf("\nReturn -1 for function call of \"isotherm_dubininAstakhov_T_pwpsatRho\".");
		return -1;
	}
	if (dp_sat_dT_PaK == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nRefrigerant functions dp_sat_dT is not implemented.");
		printf("\nReturn -1 for function call of \"isotherm_dubininAstakhov_T_pwpsatRho\".");
		return -1;
	}
	if (drho_l_dT_kgm3K == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nRefrigerant functions drho_l_dT is not implemented.");
		printf("\nReturn -1 for function call of \"isotherm_dubininAstakhov_T_pwpsatRho\".");
		return -1;
	}
	
	// Initialise variables for using Newton-Raphson method
	//
	double T_guess_K = 303.15;
	double w_guess_kgkg = w_kgkg;
	double dw_guess_dT_kgkgK = w_kgkg/T_guess_K;
	
	int counter_NRM = 0;
	double tolerance = 1e-8;
	
	// Calculate temperature using Newton-Raphson method
	//
	for (w_guess_kgkg = isotherm_dubininAstakhov_w_pTpsatRho(p_Pa, T_guess_K, 
			p_sat_T_Pa(T_guess_K, p_sat_par), 
			rho_l_T_kgm3(T_guess_K, rho_l_par), isotherm_par); 
	     fabs(w_guess_kgkg - w_kgkg)>tolerance && counter_NRM<50; 
		 counter_NRM++) {
		// Calculate loading depending on pressure and guess values for 
		// temperature
		//
		w_guess_kgkg = isotherm_dubininAstakhov_w_pTpsatRho(p_Pa, T_guess_K, 
			p_sat_T_Pa(T_guess_K, p_sat_par), 
			rho_l_T_kgm3(T_guess_K, rho_l_par), isotherm_par);

		// Calculate the first derivative of the loading with respect to
		// temperature
		//
		dw_guess_dT_kgkgK = isotherm_dubininAstakhov_dw_dT_pTpsatRho(p_Pa,
			T_guess_K, 
			p_sat_T_Pa(T_guess_K, p_sat_par), 
			rho_l_T_kgm3(T_guess_K, rho_l_par), 
			dp_sat_dT_PaK(T_guess_K, p_sat_par), 
			drho_l_dT_kgm3K(T_guess_K, rho_l_par), isotherm_par);

		// Update guess value for temperature
		//
		T_guess_K -= (w_guess_kgkg - w_kgkg) / dw_guess_dT_kgkgK;
		T_guess_K = T_guess_K < 0 ? 323.15 : T_guess_K;
		
	}

	return (counter_NRM == 50 ? -1 : T_guess_K);
}
 

/*
 * isotherm_dubininAstakhov_dW_dA_ARho:
 * ------------------------------------
 *
 * Calculates derivative of equilibrium volumetric loading dW_dA in m³mol/kg/J
 * depending on equilibrium adsorption potential A in J/mol and saturated liquid
 * density of adsorpt in kg/m3.
 *
 * Parameters:
 * -----------
 * 	double A_Jmol:
 *		Equilibrium adsorption potential A in mol/J.
 * 	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt rho_l in kg/m3.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of volumetric loading wrt. adsorption potential in
 *		m³mol/kg/J.
 *
 * Remarks:
 * --------
 *	Saturated liquid density of adsorpt is requird to convert volumetric
 *	loading from characteristic curve to loading in kg/kg when needed.
 *	Therefore, function checks unit of coefficents by checking isotherm 
 *	coefficient flag (i.e. isotherm_par[3]).
 *
 * History:
 * --------
 *	11/25/2019, by Mirko Engelpracht:
 *		First implementation.
 *	08/01/2020, by Mirko Engelpracht:
 *		Convertes calculation approach such that W is changed internally
 *		to unit that is required by isotherm coefficents.
 *
 */
double isotherm_dubininAstakhov_dW_dA_ARho(double A_Jmol, double rho_l_kgm3,
	double isotherm_par[]) {
	// Calculate volumetric loading
	//
	double W_m3kg = isotherm_dubininAstakhov_W_ARho(A_Jmol, rho_l_kgm3,
		isotherm_par);
	
	// Calculate derivative of volumetric loading wrt. adsorption potential
	//
	return -W_m3kg * isotherm_par[1]/A_Jmol * pow(A_Jmol/isotherm_par[0],
		isotherm_par[1]);
}


/*
 * isotherm_dubininAstakhov_dA_dW_WRho:
 * ------------------------------------
 *
 * Calculates derivative of equilibrium adsorption potential dA_dW in kgJ/mol/m³
 * depending on equilibrium volumetric loading W in m³/kg and saturated liquid
 * density of adsorpt rho_l in kg/m3.
 *
 * Parameters:
 * -----------
 * 	double W_m3kg:
 *		Equilibrium volumetric loading W in m³/kg.
 * 	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt rho_l in kg/m3.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of adsorption potential wrt. volumetric loading in 
 *		kgJ/mol/m³.
 *
 * Remarks:
 * --------
 *	Saturated liquid density of adsorpt is requird to convert volumetric
 *	loading from characteristic curve to loading in kg/kg when needed.
 *	Therefore, function checks unit of coefficents by checking isotherm 
 *	coefficient flag (i.e. isotherm_par[3]).
 *
 * History:
 * --------
 *	11/25/2019, by Mirko Engelpracht:
 *		First implementation.
 *	08/01/2020, by Mirko Engelpracht:
 *		Convertes calculation approach such that W is changed internally
 *		to unit that is required by isotherm coefficents.
 *
 */
double isotherm_dubininAstakhov_dA_dW_WRho(double W_m3kg, double rho_l_kgm3,
	double isotherm_par[]) {
	// Check unit of volumetric loading
	//
	double W = (isotherm_par[3] < 0 ? W_m3kg * rho_l_kgm3 : W_m3kg);
	
	// Calculate derivative of adsorption potential wrt. volumetric loading
	//
	double dW_dA = -isotherm_par[0] / (isotherm_par[1] * W) *
		pow(-log(W / isotherm_par[2]), 1 / isotherm_par[1] - 1);
		
	// Check unit of calculated derivative
	//
	return (isotherm_par[3] < 0 ? dW_dA*rho_l_kgm3 : dW_dA);	
}


/*
 * isotherm_dubininAstakhov_dw_dp_pTpsatRho:
 * -----------------------------------------
 *
 * Calculates derivative of equilibrium loading dw_dp with respect to pressure
 * in kg/kg/Pa depending on equilibrium pressure p in Pa, equilibrium 
 * temperature T in K, saturation pressure p_Sat in Pa and saturated liquid 
 * density of adsorpt rho_l in kg/m³.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 * 	double p_sat_Pa:
 *		Saturation pressure in Pa.
 *	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt in kg/m³.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. pressure in kg/kg/Pa.
 *
 * History:
 * --------
 *	11/25/2019, by Mirko Engelpracht:
 *		First implementation.
 */
double isotherm_dubininAstakhov_dw_dp_pTpsatRho(double p_Pa, double T_K, 
	double p_sat_Pa, double rho_l_kgm3, double isotherm_par[]) {
	// Calculate temperature-dependent coefficients
	//
	double A_Jmol = IDEAL_GAS_CONSTANT * T_K * log(p_sat_Pa / p_Pa);
	
	// Calculate derivatives of temperature-dependent coefficients
	//
	double dW_dA_m3molkgJ = isotherm_dubininAstakhov_dW_dA_ARho(A_Jmol,
		rho_l_kgm3, isotherm_par);
	double dA_dp_JmolPa = -IDEAL_GAS_CONSTANT * T_K / p_Pa;
	
	// Calculate derivative of loading wrt. pressure
	//
	return rho_l_kgm3 * dW_dA_m3molkgJ * dA_dp_JmolPa;
}


/*
 * isotherm_dubininAstakhov_dw_dT_pTpsatRho:
 * -----------------------------------------
 *
 * Calculates derivative of equilibrium loading dw_dp with respect to
 * temperature in kg/kg/K depending on equilibrium pressure p in Pa, equilibrium 
 * temperature T in K, saturation pressure p_Sat in Pa, saturated liquid density 
 * of adsorpt rho_l in kg/m³, derivative of saturation pressure with respect to 
 * temperature dp_sat_dT in Pa/K and derivative of saturated liquid density of 
 * adsorpt with respect to temperature drho_l_dT in kg/m³/K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 * 	double p_sat_Pa:
 *		Saturation pressure in Pa.
 *	double rho_l_kgm3:
 *		Saturated liquid density of adsorpt in kg/m³.
 * 	double dp_sat_dT_PaK:
 *		Derivative of saturation pressure wrt. temperature in Pa/K.
 *	double drho_l_dT_kgm3K:
 *		Derivative of saturated liquid ensity of adsorpt wrt. temperature in 
 *		kg/m³/K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of Dubinin-Astakhov
 *		equation.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. temperature in kg/kg/K.
 *
 * History:
 * --------
 *	11/25/2019, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double isotherm_dubininAstakhov_dw_dT_pTpsatRho(double p_Pa, double T_K, 
	double p_sat_Pa, double rho_l_kgm3, double dp_sat_dT_PaK, 
	double drho_l_dT_kgm3K, double isotherm_par[]) {
	// Calculate temperature-dependent coefficients
	//
	double A_Jmol = IDEAL_GAS_CONSTANT * T_K * log(p_sat_Pa / p_Pa);
	double W_m3kg = isotherm_dubininAstakhov_W_ARho(A_Jmol, rho_l_kgm3,
		isotherm_par);
	
	// Calculate derivatives of temperature-dependent coefficients
	//
	double dW_dA_m3molkgJ = isotherm_dubininAstakhov_dW_dA_ARho(A_Jmol,
		rho_l_kgm3, isotherm_par);
	double dA_dT_JmolK = IDEAL_GAS_CONSTANT * log(p_sat_Pa / p_Pa) +
		IDEAL_GAS_CONSTANT * T_K / p_sat_Pa * dp_sat_dT_PaK;
	
	// Calculate derivative of loading wrt. temperature depending on flag
	//
	return drho_l_dT_kgm3K*W_m3kg + rho_l_kgm3*dW_dA_m3molkgJ*dA_dT_JmolK;
}

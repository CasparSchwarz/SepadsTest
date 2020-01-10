////////////////
// isotherm.c //
////////////////
#include "isotherm.h"


/////////////////////////////
// Definition of functions //
/////////////////////////////
/*
 * newIsotherm:
 * ------------
 *
 * Initialisation function to create a new "Isotherm" struct. Therefore,
 * function checks first if enough memory available to allocate isotherm struct
 * and then set function pointers within the struct depending on the isotherm
 * type that is given as input. If memory allocation fails, functions returns
 * NULL and prints a warning.
 *
 * Parameters:
 * -----------
 * 	const char *isotherm_type:
 *		Name of isotherm type.
 *	double *parameters:
 *		Coefficients of isotherm function that may be required for 
 *		initialisation checks.
 *
 * Returns:
 * --------
 *	struct *Isotherm:
 *		Returns malloc-ed "isotherm" struct that contains function pointers
 *		reffering to to functions of isotherm chosen by parameter isotherm_type.
 *
 * History:
 * --------
 *	01/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
Isotherm *newIsotherm(const char *isotherm_type, double parameters[]) {
    // Try to allocate memory for vector structure
	//
    Isotherm *retIsotherm = (Isotherm *) malloc(sizeof(Isotherm));
	
    if (retIsotherm == NULL) {
		// Not enough memory available for vector structure
		//
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nCannot allocate memory for \"Isotherm\"-structure.");
        return NULL;
	}
	
	// Save general information of isotherm
	//
	retIsotherm->isotherm_type = isotherm_type;
		
	// Initialise all function pointers with NULL because NULL is used by
	// functions of WorkingPair-struct to check if isotherm function is
	// implemented or not
	//
	retIsotherm->w_pT = NULL;
	retIsotherm->p_wT = NULL;
	retIsotherm->T_pw = NULL;	
	retIsotherm->dw_dp_pT = NULL;
	retIsotherm->dw_dT_pT = NULL;
	retIsotherm->dp_dw_wT = NULL;
	retIsotherm->dp_dT_wT = NULL;
	
	retIsotherm->sur_w_pT = NULL;
	retIsotherm->sur_p_wT = NULL;
	retIsotherm->sur_T_pw = NULL;	
	retIsotherm->sur_dw_dp_pT = NULL;
	retIsotherm->sur_dw_dT_pT = NULL;
	retIsotherm->sur_dp_dw_wT = NULL;
	retIsotherm->sur_dp_dT_wT = NULL;
	
	retIsotherm->vol_W_ARho = NULL;
	retIsotherm->vol_dW_dA_ARho = NULL;
	retIsotherm->vol_A_WRho = NULL;	
	retIsotherm->vol_dA_dW_WRho = NULL;	
	retIsotherm->vol_w_pTpsatRho = NULL;
	retIsotherm->vol_dw_dp_pTpsatRho = NULL;
	retIsotherm->vol_dw_dT_pTpsatRho = NULL;
	retIsotherm->vol_p_wTpsatRho = NULL;
	retIsotherm->vol_dp_dw_wTpsatRho = NULL;
	retIsotherm->vol_dp_dT_wTpsatRho = NULL;
	retIsotherm->vol_T_pwpsatRho = NULL;
		
    // Set function pointers of struct to correct isotherm functions depending
	// on the isotherm type.
	//
	if (strcmp(isotherm_type, "dss") == 0) {
		// Set function pointers to functions of Dual-Site-Sips isotherm
		//
		retIsotherm->sur_w_pT = &isotherm_dualSiteSips_w_pT;
		retIsotherm->sur_p_wT = &isotherm_dualSiteSips_p_wT;
		retIsotherm->sur_T_pw = &isotherm_dualSiteSips_T_pw;
		
		retIsotherm->sur_dw_dp_pT = &isotherm_dualSiteSips_dw_dp_pT;
		retIsotherm->sur_dw_dT_pT = &isotherm_dualSiteSips_dw_dT_pT;	
		
		// Set function pointers that are always defined
		//
		init_surFunctions(retIsotherm);
		
		// Return structure
		//
		return retIsotherm;
	  
	} else if (strcmp(isotherm_type, "langmuir") == 0) {
		// Set function pointers to functions of Langmuir isotherm
		//
		retIsotherm->sur_w_pT = &isotherm_langmuir_w_pT;
		retIsotherm->sur_p_wT = &isotherm_langmuir_p_wT;
		retIsotherm->sur_T_pw = &isotherm_langmuir_T_pw;
		
		retIsotherm->sur_dw_dp_pT = &isotherm_langmuir_dw_dp_pT;
		retIsotherm->sur_dw_dT_pT = &isotherm_langmuir_dw_dT_pT;	
		
		// Set function pointers that are always defined
		//
		init_surFunctions(retIsotherm);
				
		// Return structure
		//
		return retIsotherm;
	  
	} else if (strcmp(isotherm_type, "toth") == 0) {
		// Set function pointers to functions of Toth isotherm
		//
		retIsotherm->sur_w_pT = &isotherm_toth_w_pT;
		retIsotherm->sur_p_wT = &isotherm_toth_p_wT;
		retIsotherm->sur_T_pw = &isotherm_toth_T_pw;
		
		retIsotherm->sur_dw_dp_pT = &isotherm_toth_dw_dp_pT;
		retIsotherm->sur_dw_dT_pT = &isotherm_toth_dw_dT_pT;	
		
		// Set function pointers that are always defined
		//
		init_surFunctions(retIsotherm);
				
		// Return structure
		//
		return retIsotherm;
	  
	} else if (strcmp(isotherm_type, "dubinin-astakov") == 0) {
		// Set function pointers to functions of Dubinin-Astakhov isotherm
		//
		retIsotherm->vol_W_ARho = &isotherm_dubininAstakhov_W_ARho;
		retIsotherm->vol_A_WRho = &isotherm_dubininAstakhov_A_WRho;		
		retIsotherm->vol_dW_dA_ARho = &isotherm_dubininAstakhov_dW_dA_ARho;
		retIsotherm->vol_dA_dW_WRho = &isotherm_dubininAstakhov_dA_dW_WRho;
			
		retIsotherm->vol_w_pTpsatRho = &isotherm_dubininAstakhov_w_pTpsatRho;
		retIsotherm->vol_p_wTpsatRho = &isotherm_dubininAstakhov_p_wTpsatRho;
		retIsotherm->vol_T_pwpsatRho = &isotherm_dubininAstakhov_T_pwpsatRho;		
		retIsotherm->vol_dw_dp_pTpsatRho =
			&isotherm_dubininAstakhov_dw_dp_pTpsatRho;
		retIsotherm->vol_dw_dT_pTpsatRho =
			&isotherm_dubininAstakhov_dw_dT_pTpsatRho;		
		
		// Set function pointers that are always defined
		//
		init_volFunctions(retIsotherm);
				
		// Return structure
		//
		return retIsotherm;
		
	} else {
		// Isotherm does not exist. Therefore, throw warning and free memory.
		//
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nChosen isotherm type \"%100s\" does not exist.",
			isotherm_type);
		printf("\nCannot create \"Isotherm\"-structure.");
		
		free(retIsotherm);			
		return NULL;	
	}
}


/*
 * delIsotherm:
 * ------------
 *
 * Destructor function to free allocated memory of a "Isotherm" struct.
 *
 * Parameters:
 * -----------
 * 	struct *Isotherm:
 *		Pointer of "isotherm" struct.
 *
 * History:
 * --------
 *	01/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
void delIsotherm(Isotherm *isotherm) {
    // Because of initialization function, isotherm is NULL or fully built
	//
    if (isotherm != NULL) {
		free(isotherm);
    }
}


/*
 * init_surFunctions:
 * ------------------
 *
 * Sets function pointers to isotherm functions that are always defined for
 * isotherms based on the surface approach. Function is only used during
 * initialisation.
 *
 * Parameters:
 * -----------
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *
 * History:
 * --------
 *	09/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
void init_surFunctions(Isotherm *isotherm) {
	// Set function pointers
	//
	isotherm->w_pT = w_pT_sur;
	isotherm->p_wT = p_wT_sur;
	isotherm->T_pw = T_pw_sur;		
	isotherm->dw_dp_pT = dw_dp_pT_sur;
	isotherm->dw_dT_pT = dw_dT_pT_sur;
}


/*
 * init_volFunctions:
 * ------------------
 *
 * Sets function pointers to isotherm functions that are always defined for
 * isotherms based on the volume approach. Function is only used during
 * initialisation.
 *
 * Parameters:
 * -----------
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *
 * History:
 * --------
 *	09/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
void init_volFunctions(Isotherm *isotherm) {
	// Set function pointers
	//
	isotherm->w_pT = w_pT_vol;
	isotherm->p_wT = p_wT_vol;
	isotherm->T_pw = T_pw_vol;		
	isotherm->dw_dp_pT = dw_dp_pT_vol;
	isotherm->dw_dT_pT = dw_dT_pT_vol;
}


/*
 * w_pT_sur:
 * ---------
 *
 * Calculates equilibrium loading in kg/kg depending on equilibrium pressure p
 * in Pa and equilibrium temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium loading in kg/kg.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for surface approach, fluid properties at saturated state
 *	are not required and thus ignored.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double w_pT_sur(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (isotherm->sur_w_pT == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for sur_w_pT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"w_pT_sur\".");
		return -1;
	}
	
	
	// Return directly result of isotherm function
	//
	return isotherm->sur_w_pT(p_Pa, T_K, isotherm_par);
}


/*
 * w_pT_vol:
 * ---------
 *
 * Calculates equilibrium loading in kg/kg depending on equilibrium pressure p
 * in Pa and equilibrium temperature T in K.
 *
 * Parameters:
 * -----------
 * 	double p_Pa:
 *		Equilibrium pressure in Pa.
 *	double T_K:
 *		Equilibrium temperature in K.
 *	double isotherm_par[]:
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Equilibrium loading in kg/kg.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for volumetric approach, fluid properties at saturated state
 *	are required.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double w_pT_vol(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (refrigerant->psat_T == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for p_sat_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"w_pT_vol\".");
		return -1;
	}
	if (refrigerant->rho_l_T == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for rho_l_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"w_pT_vol\".");
		return -1;
	}
	if (isotherm->vol_w_pTpsatRho == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for vol_w_pTpsatRho or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"w_pT_vol\".");
		return -1;
	}
	
	// Calculate vapour pressure and saturated liquid of adsorpt
	//
	double p_sat_Pa = refrigerant->psat_T(T_K, p_sat_par);
	double rho_l_kgm3 = refrigerant->rho_l_T(T_K, rho_l_par);
	
	// Return result of isotherm function
	//
	return isotherm->vol_w_pTpsatRho(p_Pa, T_K, p_sat_Pa,
		rho_l_kgm3, isotherm_par);
}


/*
 * p_wT_sur:
 * ---------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate pressure depending on loading and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for surface approach, fluid properties at saturated state
 *	are not required and thus ignored.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double p_wT_sur(double w_kgkg, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (isotherm->sur_p_wT == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for sur_p_wT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"p_wT_sur\".");
		return -1;
	}
	
	// Return directly result of isotherm function
	//
	return isotherm->sur_p_wT(w_kgkg, T_K, isotherm_par);
}


/*
 * p_wT_vol:
 * ---------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate pressure depending on loading and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for volumetric approach, fluid properties at saturated state
 *	are required.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double p_wT_vol(double w_kgkg, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (refrigerant->psat_T == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for p_sat_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"p_wT_vol\".");
		return -1;
	}
	if (refrigerant->rho_l_T == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for rho_l_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"p_wT_vol\".");
		return -1;
	}
	if (isotherm->vol_p_wTpsatRho == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for vol_p_wTpsatRho do not exist.");
		printf("\nReturn -1 for function call \"p_wT_vol\".");
		return -1;
	}
	
	// Calculate vapour pressure and saturated liquid of adsorpt
	//
	double p_sat_Pa = refrigerant->psat_T(T_K, p_sat_par);
	double rho_l_kgm3 = refrigerant->rho_l_T(T_K, rho_l_par);
	
	// Return result of isotherm function
	//
	return isotherm->vol_p_wTpsatRho(w_kgkg, T_K, p_sat_Pa,
		rho_l_kgm3, isotherm_par);
}


/*
 * T_pw_sur:
 * ---------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate temperature depending on pressure
 *	and loading if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for surface approach, fluid properties at saturated state
 *	are not required and thus ignored.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double T_pw_sur(double p_Pa, double w_kgkg, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (isotherm->sur_T_pw == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for sur_T_pw or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"T_pw_sur\".");
		return -1;
	}
	
	// Return directly result of isotherm function
	//
	return isotherm->sur_T_pw(p_Pa, w_kgkg, isotherm_par);
}


/*
 * T_pw_vol:
 * ---------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 * 	double:
 *		Equilibrium pressure in Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate temperature depending on pressure
 *	and loading if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for volumetric approach, fluid properties at saturated state
 *	are required.
 *	Function uses equation of states implemented for calculation of vapour
 *	pressure, saturated liquid density, derivative of vapour pressure wrt.
 *	temperature, and derivative of saturated liquid density wrt. temperature
 *	when isothem of chosen working pair is based on volumetric approach (e.g.
 *	Dubinin theory). 
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double T_pw_vol(double p_Pa, double w_kgkg, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (refrigerant->psat_T == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for p_sat_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"T_pw_vol\".");
		return -1;
	}
	if (refrigerant->rho_l_T == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for rho_l_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"T_pw_vol\".");
		return -1;
	}
	if (refrigerant->dpsat_dT == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for dpsat_dT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"T_pw_vol\".");
		return -1;
	}
	if (refrigerant->drho_l_dT == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for drho_l_dT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"T_pw_vol\".");
		return -1;
	}
	if (isotherm->vol_T_pwpsatRho == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for vol_T_pwpsatRho do not exist.");
		printf("\nReturn -1 for function call \"T_pw_vol\".");
		return -1;
	}
	
	// Return result of isotherm function
	//
	return isotherm->vol_T_pwpsatRho(p_Pa, w_kgkg,
		refrigerant->psat_T,
		refrigerant->rho_l_T,
		refrigerant->dpsat_dT,
		refrigerant->drho_l_dT,
		isotherm_par, p_sat_par, rho_l_par);
}
	
	
/*
 * dw_dp_pT_sur:
 * -------------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. pressure in kg/kg/Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for surface approach, fluid properties at saturated state
 *	are not required and thus ignored.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double dw_dp_pT_sur(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (isotherm->sur_dw_dp_pT == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for sur_dw_dp_pT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dp_pT_sur\".");
		return -1;
	}
	
	// Return directly result of isotherm function
	//
	return isotherm->sur_dw_dp_pT(p_Pa, T_K, isotherm_par);
}
	
	
/*
 * dw_dp_pT_vol:
 * -------------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. pressure in kg/kg/Pa.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for volumetric approach, fluid properties at saturated state
 *	are required.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double dw_dp_pT_vol(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (refrigerant->psat_T == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for p_sat_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dp_pT_vol\".");
		return -1;
	}
	if (refrigerant->rho_l_T == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for rho_l_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dp_pT_vol\".");
		return -1;
	}
	if (isotherm->vol_dw_dp_pTpsatRho == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for vol_dw_dp_pTpsatRho do not exist.");
		printf("\nReturn -1 for function call \"dw_dp_pT_vol\".");
		return -1;
	}
	
	// Calculate vapour pressure and saturated liquid of adsorpt
	//
	double p_sat_Pa = refrigerant->psat_T(T_K, p_sat_par);
	double rho_l_kgm3 = refrigerant->rho_l_T(T_K, rho_l_par);
	
	// Return result of isotherm function
	//
	return isotherm->vol_dw_dp_pTpsatRho(p_Pa, T_K,
		p_sat_Pa, rho_l_kgm3,isotherm_par);
}
	
	
/*
 * dw_dT_pT_sur:
 * -------------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. temperature in kg/kg/K.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for surface approach, fluid properties at saturated state
 *	are not required and thus ignored.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double dw_dT_pT_sur(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (isotherm->sur_dw_dT_pT == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for sur_dw_dT_pT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_sur\".");
		return -1;
	}
	
	// Return directly result of isotherm function
	//
	return isotherm->sur_dw_dT_pT(p_Pa, T_K, isotherm_par);
}
	
	
/*
 * dw_dT_pT_vol:
 * -------------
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
 *		Array of doubles that contains coefficients of isotherm.
 *	double p_sat_par[]:
 *		Array of doubles that contains coefficients of vapour pressure.
 *	double rho_l_par[]:
 *		Array of doubles that contains coefficients of saturated liquid density.
 *	struct *Isotherm:
 *		Pointer to "isotherm"-struct that contains pointer to isotherm
 *		functions.
 *	struct *Refrigerant:
 *		Pointer to "refrigerant"-struct that contains function to calculate
 *		fluid porperties at saturated state.
 *
 * Returns:
 * --------
 *	double:
 *		Derivative of equilibrium loading wrt. temperature in kg/kg/K.
 *
 * Remarks:
 * --------
 *	Wrapper function is required to calculate loading depending on pressure and
 *	temperature if volumetric approach (e.g. Dubinin theory) is chosen for
 *	isotherm. Here, for volumetric approach, fluid properties at saturated state
 *	are required.
 *
 * History:
 * --------
 *	08/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
double dw_dT_pT_vol(double p_Pa, double T_K, double isotherm_par[],
	double p_sat_par[], double rho_l_par[],
	Isotherm *isotherm, Refrigerant *refrigerant) {
	// Check if refrigerant functions are implemented
	//
	if (refrigerant->psat_T == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for p_sat_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_vol\".");
		return -1;
	}
	if (refrigerant->dpsat_dT == NULL || p_sat_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for dpsat_dT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_vol\".");
		return -1;
	}
	if (refrigerant->rho_l_T == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for rho_l_T or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_vol\".");
		return -1;
	}
	if (refrigerant->drho_l_dT == NULL || rho_l_par == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for drho_l_dT or its coefficients do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_vol\".");
		return -1;
	}
	if (isotherm->vol_dw_dT_pTpsatRho == NULL) {
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nFunction for vol_dw_dT_pTpsatRho do not exist.");
		printf("\nReturn -1 for function call \"dw_dT_pT_vol\".");
		return -1;
	}
	
	// Calculate vapour pressure and saturated liquid of adsorpt
	//
	double p_sat_Pa = refrigerant->psat_T(T_K, p_sat_par);
	double dp_sat_dT_PaK = refrigerant->dpsat_dT(T_K, p_sat_par);
	double rho_l_kgm3 = refrigerant->rho_l_T(T_K, rho_l_par);
	double drho_l_dT_kgm3K = refrigerant->drho_l_dT(T_K, rho_l_par);
	
	// Return result of isotherm function
	//
	return isotherm->vol_dw_dT_pTpsatRho(p_Pa, T_K,
		p_sat_Pa, rho_l_kgm3, dp_sat_dT_PaK, drho_l_dT_kgm3K, isotherm_par);
}

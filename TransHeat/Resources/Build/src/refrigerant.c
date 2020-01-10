///////////////////
// refrigerant.c //
///////////////////
#include "refrigerant.h"


/////////////////////////////
// Definition of functions //
/////////////////////////////
/*
 * newRefrigerant:
 * ---------------
 *
 * Initialisation function to create a new "Refrigerant" struct. Therefore,
 * function checks first if enough memory available to allocate refrigerant
 * struct and then set function pointers within the struct depending on the
 * calculation approach that is given as input. If memory allocation fails,
 * functions returns NULL and prints a warning.
 *
 * Parameters:
 * -----------
 * 	const char *vapourPressure_approach:
 *		Calculation approach for vapour pressure.
 * 	const char *saturatedLiquidDensity_approach:
 *		Calculation approach for saturated liquid density.
 * 	const char *activityCoefficients_approach:
 *		Calculation approach for activity coefficents.
 *
 * Returns:
 * --------
 *	struct *Refrigerant:
 *		Returns malloc-ed "Refrigerant" struct that contains function pointers
 *		reffering to functions of refrigerant.
 *
 * History:
 * --------
 *	01/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
Refrigerant *newRefrigerant(const char *vapourPressure_approach,
	const char *saturatedLiquidDensity_approach,
	const char *activityCoefficients_approach) {
    // Try to allocate memory for vector structure
	//
    Refrigerant *retRefrigerant = (Refrigerant *) malloc(sizeof(Refrigerant));
	
    if (retRefrigerant == NULL) {
		// Not enough memory available for vector structure
		//
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nCannot allocate memory for \"Refrigerant\"-structure.");
        return NULL;
	}

	// Initialise all function pointers with NULL because NULL is used by
	// functions of Isotherm-struct and WorkingPair-struct to check if 
	// refrigerant function is implemented or not
	//
	retRefrigerant->psat_T = NULL;
	retRefrigerant->dpsat_dT = NULL;
	retRefrigerant->rho_l_T = NULL;
	retRefrigerant->drho_l_dT = NULL;	
	
	// Set function pointers for vapour pressure
	//
	if (strcmp(vapourPressure_approach, "EoS_vapourPressure") == 0) {
		retRefrigerant->psat_T = &refrigerant_p_sat;
		retRefrigerant->dpsat_dT = &refrigerant_dp_sat_dT;
		
	} else {
		// Calculation approach does not exist. Therefore, throw warning.
		//
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nChosen approach \"%100s\" does not exist four vapour pressure.",
			vapourPressure_approach);
		
	}
	
	// Set function pointers for saturated liquid density
	//
	if (strcmp(saturatedLiquidDensity_approach,
		"EoS_saturatedLiquidDensity") == 0) {
		retRefrigerant->rho_l_T = &refrigerant_rho_l;
		retRefrigerant->drho_l_dT = &refrigerant_drho_l_dT;
		
	} else {
		// Calculation approach does not exist. Therefore, throw warning.
		//
		printf("\n\n###########\n# Warning #\n###########");
		printf("\nChosen approach \"%100s\" does not exist four saturated liquid density.",
			saturatedLiquidDensity_approach);
		
	}
	
	// Set function pointers for activity coefficents: Nothing implemented yet
	//
	
	// Return structure
	//
	return retRefrigerant;
}


/*
 * delRefrigerant:
 * ---------------
 *
 * Destructor function to free allocated memory of a "Refrigerant" struct.
 *
 * Parameters:
 * -----------
 * 	struct *Refrigerant
 *		Pointer of "Refrigerant" struct.
 *
 * History:
 * --------
 *	01/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
void delRefrigerant(Refrigerant *refrigerant) {
    // Because of initialization function, refrigerant is NULL or fully built
	//
    if (refrigerant != NULL) {
		free(refrigerant);
    }
}

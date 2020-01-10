////////////////
// isotherm.h //
////////////////
#ifndef isotherm_h
#define isotherm_h


///////////////////////
// Include libraries //
///////////////////////
#include "refrigerant.h"
#include "isotherm_langmuir.h"
#include "isotherm_toth.h"
#include "isotherm_dualSiteSips.h"
#include "isotherm_dubininAstakhov.h"


///////////////////////////
// Definition of structs //
///////////////////////////
/*
 * Isotherm:
 * ---------
 *
 * Contains function pointers for functions of a specific isotherm type.
 * Included functions are listed and described in attributed section.
 *
 * Attributes:
 * -----------
 *	const char *isotherm_type:
 *		String indicating name of isotherm.
 *
 * 	function sur_w_pT:
 *		Returns equilibrium loading in kg/kg depending on pressure p in Pa,
 *		temperature T in K, and coefficients of isotherm type isotherm_par.
 * 	function sur_p_wT:
 *		Returns equilibrium pressure in Pa depending on pressure p in Pa,
 *		temperature T in K, and coefficients of isotherm type isotherm_par.
 * 	function sur_T_pw:
 *		Returns equilibrium temperature in K depending on pressure p in Pa,
 *		loading w in kg/kg, and coefficients of isotherm type isotherm_par.
 * 	function sur_dw_dp_pT:
 *
 *		Returns derivative of equilibrium loading wrt. pressure in kg/kg/Pa
 *		depending on pressure p in Pa, temperature T in K, and coefficients of 
 *		isotherm type isotherm_par.
 * 	function sur_dw_dT_pT:
 *		Returns derivative of equilibrium loading wrt. temperature in kg/kg/K
 *		depending on pressure p in Pa, temperature T in K, and coefficients of 
 *		isotherm type isotherm_par.
 * 	function sur_dp_dw_wT:
 *		Returns derivative of equilibrium pressure wrt. loading in Pakg/kg
 *		depending on loading w in kg/kg, temperature T in K, and coefficients of 
 *		isotherm type isotherm_par.
 * 	function sur_dp_dT_wT:
 *		Returns derivative of equilibrium pressure wrt. temperature in Pa/K
 *		depending on loading w in kg/kg, temperature T in K, and coefficients of 
 *		isotherm type isotherm_par.
 *
 * 	function vol_W_ARho:
 *		Returns equilibrium volumetric loading in m3/kg depending on adsorption
 *		potential A in J/mol, saturated liquid density rho_l in kg/m3, and 
 *		coefficients of isotherm type isotherm_par.
 * 	function vol_A_WRho:
 *		Returns equilibrium adsorption potential in J/mol depending on
 *		volumetric loading W in m3/kg, saturated liquid density rho_l in kg/m3, and 
 *		coefficients of isotherm type isotherm_par.
 * 	function vol_dW_dA_ARho:
 *		Returns derivative of equilibrium volumetric loading wrt. adsorption
 *		potential in m3mol/kg/J depending on adsorption potential A in J/mol, 
 *		saturated liquid density rho_l in kg/m3, and coefficients of isotherm 
 *		type isotherm_par.
 * 	function vol_dA_dW_WRho:
 *		Returns derivative of adsorption potential wrt. volumetric loading in
 *		Jkg/mol/m3 depending on volumetric loading W in m3/kg, saturated liquid
 *		density rho_l in kg/m3, and coefficients of isotherm type isotherm_par.
 *
 * 	function vol_w_pTpsatRho:
 *		Returns equilibrium loading in kg/kg depending on pressure p in Pa,
 *		temperature T in K, saturation pressure p_Sat in Pa, density of adsorpt
 *		rho in kg/m³ and coefficients of isotherm type isotherm_par.
 * 	function vol_p_wTpsatRho:
 *		Returns equilibrium pressure in Pa depending on pressure p in Pa,
 *		temperature T in K, saturation pressure p_Sat in Pa, density of adsorpt
 *		rho in kg/m³ and coefficients of isotherm type isotherm_par.
 * 	function vol_T_pwpsatRho:
 *		Returns equilibrium temperature in K depending on pressure p in Pa,
 *		loading w in kg/kg, function pointers for function of saturation 
 *		pressure p_Sat in Pa, for function of saturated liquid density of
 *		adsorpt rho_l in kg/m³, for function of derivative of saturation
 *		pressure wrt. temperature dp_sat_dT in Pa/K, for function of derivative
 *		of saturated liquid density of adsorpt wrt. temperature drho_l_dT in
 *		kg/m3/K, and coefficients of isotherm type isotherm_par, of saturation 
 *		pressure p_sat_par and of saturated liquid density rho_l_par.
 *
 * 	function vol_dw_dp_pTpsatRho:
 *		Returns derivative of equilibrium loading wrt. pressure in kg/kg/Pa
 *		depending on pressure p in Pa, temperature T in K, saturation pressure 
 *		p_Sat in Pa, density of adsorpt rho in kg/m³ and coefficients of 
 *		isotherm type isotherm_par.
 * 	function vol_dw_dT_pTpsatRho:
 *		Returns derivative of equilibrium loading wrt. temperature in kg/kg/K
 *		depending on pressure p in Pa, temperature T in K, saturation pressure 
 *		p_Sat in Pa, density of adsorpt rho in kg/m³, derivative of saturation 
 *		pressure with respect to temperature dp_sat_dT in Pa/K, derivative of 
 *		density of adsorpt with respect to temperature drho_dT in kg/m³/K and
 *		coefficients of isotherm type isotherm_par.
 * 	function vol_dp_dw_wTpsatRho:
 *		Returns derivative of equilibrium pressure wrt. loading in Pakg/kg
 *		depending on loading w in kg/kg, temperature T in K, saturation pressure 
 *		p_Sat in Pa, density of adsorpt rho in kg/m³ and coefficients of 
 *		isotherm type isotherm_par.
 * 	function vol_dp_dT_wTpsatRho:
 *		Returns derivative of equilibrium pressure wrt. temperature in Pa/K
 *		depending on loading w in kg/kg, temperature T in K, saturation pressure 
 *		p_Sat in Pa, density of adsorpt rho in kg/m³, derivative of saturation 
 *		pressure with respect to temperature dp_sat_dT in Pa/K, derivative of 
 *		density of adsorpt with respect to temperature drho_dT in kg/m³/K and
 *		coefficients of isotherm type isotherm_par.
 *
 * Remarks:
 * --------
 *	Function returns NULL when function does not exist for a specific isotherm
 *	type.
 *
 * History:
 * --------
 *	01/05/2020, by Mirko Engelpracht:
 *		First implementation.
 *
 */
typedef struct {
	// General information of isotherm
	//
	const char *isotherm_type;
	
	// Pointers for isotherm functions that are always defined
	//
    double (*w_pT)(double p_Pa, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
    double (*p_wT)(double w_kgkg, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
    double (*T_pw)(double p_Pa, double w_kgkg, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
	
    double (*dw_dp_pT)(double p_Pa, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
    double (*dw_dT_pT)(double p_Pa, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
    double (*dp_dw_wT)(double w_kgkg, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
    double (*dp_dT_wT)(double w_kgkg, double T_K, double isotherm_par[],
		double p_sat_par[], double rho_l_par[],
		void *isotherm, void *refrigerant);
	
	// Pointers for isotherm functions that are only defined for isotherm types
	// based on the surface approach (e.g. Langmuir, Toth, Sips, ...)
	//
    double (*sur_w_pT)(double p_Pa, double T_K, double isotherm_par[]);
    double (*sur_p_wT)(double w_kgkg, double T_K, double isotherm_par[]);
    double (*sur_T_pw)(double p_Pa, double w_kgkg, double isotherm_par[]);
	
    double (*sur_dw_dp_pT)(double p_Pa, double T_K, double isotherm_par[]);
    double (*sur_dw_dT_pT)(double p_Pa, double T_K, double isotherm_par[]);	
    double (*sur_dp_dw_wT)(double w_kgkg, double T_K, double isotherm_par[]);
    double (*sur_dp_dT_wT)(double w_kgkg, double T_K, double isotherm_par[]);
	
	// Pointers for isotherm functions that are only defined for isotherm types
	// based on the volumetric approach (e.g. Dubinin theory)
	//
    double (*vol_W_ARho)(double A_Jmol, double rho_l_kgm3, 
		double isotherm_par[]);
    double (*vol_A_WRho)(double W_m3kg, double rho_l_kgm3, 
		double isotherm_par[]);
    double (*vol_dW_dA_ARho)(double A_Jmol, double rho_l_kgm3, 
		double isotherm_par[]);
    double (*vol_dA_dW_WRho)(double W_m3kg, double rho_l_kgm3, 
		double isotherm_par[]);
	
    double (*vol_w_pTpsatRho)(double p_Pa, double T_K, double p_sat_Pa,
		double rho_l_kgm3, double isotherm_par[]);
    double (*vol_p_wTpsatRho)(double w_kgkg, double T_K, double p_sat_Pa,
		double rho_l_kgm3, double isotherm_par[]);
    double (*vol_T_pwpsatRho)(double p_Pa, double w_kgkg,
		double (*p_sat_T_Pa)(double T_K, double p_sat_par[]),
		double (*rho_l_T_kgm3)(double T_K, double rho_l_par[]), 
		double (*dp_sat_dT_PaK)(double T_K, double p_sat_par[]),
		double (*drho_l_dT_kgm3K)(double T_K, double rho_l_par[]),
		double isotherm_par[], double p_sat_par[], double rho_l_par[]);
		
    double (*vol_dw_dp_pTpsatRho)(double p_Pa, double T_K, double p_sat_Pa,
		double rho_l_kgm3, double isotherm_par[]);
    double (*vol_dw_dT_pTpsatRho)(double p_Pa, double T_K, double p_sat_Pa,
		double rh_lo_kgm3, double dp_sat_dT_PaK, double drho_l_dT_kgm3K,
		double isotherm_par[]);		
    double (*vol_dp_dw_wTpsatRho)(double w_kgkg, double T_K, double p_sat_Pa,
		double rho_l_kgm3, double isotherm_par[]);
    double (*vol_dp_dT_wTpsatRho)(double w_kgkg, double T_K, double p_sat_Pa,
		double rho_l_kgm3, double dp_sat_dT_PaK, double drho_l_dT_kgm3K,
		double isotherm_par[]);
} Isotherm;


///////////////////////////////////////
// Definition of function prototypes //
///////////////////////////////////////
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
Isotherm *newIsotherm(const char *isotherm_type, double parameters[]);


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
void delIsotherm(Isotherm *isotherm);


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
void init_surFunctions(Isotherm *isotherm);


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
void init_volFunctions(Isotherm *isotherm);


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
	Isotherm *isotherm, Refrigerant *refrigerant);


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
	Isotherm *isotherm, Refrigerant *refrigerant);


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
	Isotherm *isotherm, Refrigerant *refrigerant);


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
	Isotherm *isotherm, Refrigerant *refrigerant);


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
	Isotherm *isotherm, Refrigerant *refrigerant);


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
	Isotherm *isotherm, Refrigerant *refrigerant);
	
	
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
	Isotherm *isotherm, Refrigerant *refrigerant);
	
	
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
	Isotherm *isotherm, Refrigerant *refrigerant);
	
	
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
	Isotherm *isotherm, Refrigerant *refrigerant);
	
	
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
	Isotherm *isotherm, Refrigerant *refrigerant);

#endif
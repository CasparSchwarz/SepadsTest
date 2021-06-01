

#include <cstdio>
#include <windows.h>

#include "def_usrmod.hpp"
#include "fmi2TypesPlatform.h"

using namespace std;

#define  NMOS   3
#define  NP     14
#define  NRC    70
#define  NRCE   70.0

// STAGE SETUP
#define	NXD_0	91
#define	NXA_0	0
#define	NU_0	9
#define	NPR_0	0
#define	NY_0	2

#define	NXD_1	91
#define	NXA_1	0
#define	NU_1	9
#define	NPR_1	0
#define	NY_1	2

#define	NXD_2	91
#define	NXA_2	0
#define	NU_2	9
#define	NPR_2	0
#define	NY_2	2



// CONSTRAINT SETUP
#define	NRD_S_0	1
#define	NRDE_S_0	0
#define	NRD_I_0	0
#define	NRDE_I_0	0
#define	NRD_E_0	0
#define	NRDE_E_0	0
#define	NRD_ALL_0	0
#define	NRDE_ALL_0	0

#define	NRD_S_1	3
#define	NRDE_S_1	0
#define	NRD_I_1	0
#define	NRDE_I_1	0
#define	NRD_E_1	0
#define	NRDE_E_1	0
#define	NRD_ALL_1	0
#define	NRDE_ALL_1	0

#define	NRD_S_2	1
#define	NRDE_S_2	0
#define	NRD_I_2	0
#define	NRDE_I_2	0
#define	NRD_E_2	1
#define	NRDE_E_2	0
#define	NRD_ALL_2	0
#define	NRDE_ALL_2	0



/****************** Copy from fmi2FunctionTypes.h *********************************************************/
// including fmi2FunctionTypes.h did not work


/* Type definitions */
typedef enum {
    fmi2OK,
    fmi2Warning,
    fmi2Discard,
    fmi2Error,
    fmi2Fatal,
    fmi2Pending
} fmi2Status;

typedef enum {
    fmi2ModelExchange,
    fmi2CoSimulation
} fmi2Type;

typedef enum {
    fmi2DoStepStatus,
    fmi2PendingStatus,
    fmi2LastSuccessfulTime,
    fmi2Terminated
} fmi2StatusKind;

typedef void      (*fmi2CallbackLogger)        (fmi2ComponentEnvironment, fmi2String, fmi2Status, fmi2String, fmi2String, ...);
typedef void*     (*fmi2CallbackAllocateMemory)(size_t, size_t);
typedef void      (*fmi2CallbackFreeMemory)    (void*);
typedef void      (*fmi2StepFinished)          (fmi2ComponentEnvironment, fmi2Status);

typedef struct {
   const fmi2CallbackLogger         logger;
   const fmi2CallbackAllocateMemory allocateMemory;
   const fmi2CallbackFreeMemory     freeMemory;
   const fmi2StepFinished           stepFinished;
   const fmi2ComponentEnvironment   componentEnvironment;
} fmi2CallbackFunctions;

typedef struct {
	 fmi2Boolean newDiscreteStatesNeeded;
   fmi2Boolean terminateSimulation;
   fmi2Boolean nominalsOfContinuousStatesChanged;
   fmi2Boolean valuesOfContinuousStatesChanged;
   fmi2Boolean nextEventTimeDefined;
   fmi2Real    nextEventTime;
} fmi2EventInfo;

/*********************************************************************************************************/

HINSTANCE hInstLibrary;

typedef fmi2Component (*_fmi2Instantiate)(fmi2String instanceName, fmi2Type fmuType, fmi2String fmuGUID, fmi2String fmuResourceLocation, const fmi2CallbackFunctions* functions, fmi2Boolean visible, fmi2Boolean loggingOn);
typedef fmi2Status    (*_fmi2SetupExperiment)(fmi2Component c, fmi2Boolean toleranceDefined, fmi2Real tolerance, fmi2Real startTime, fmi2Boolean stopTimeDefined, fmi2Real stopTime);
typedef fmi2Status    (*_fmi2EnterInitializationMode)(fmi2Component c);
typedef fmi2Status    (*_fmi2ExitInitializationMode)(fmi2Component c);
typedef fmi2Status    (*_fmi2SetReal)(fmi2Component c, const fmi2ValueReference vr[], size_t nvr, const fmi2Real value[]);
typedef fmi2Status	  (*_fmi2GetReal)(fmi2Component c, const fmi2ValueReference vr[], size_t nvr, fmi2Real value[]);
typedef fmi2Status    (*_fmi2EnterContinuousTimeMode)(fmi2Component c);
typedef fmi2Status    (*_fmi2EnterEventMode)(fmi2Component c);
typedef fmi2Status    (*_fmi2NewDiscreteStates)(fmi2Component c, fmi2EventInfo* fmi2eventInfo);
typedef fmi2Status    (*_fmi2SetTime)(fmi2Component c, fmi2Real time);
typedef fmi2Status    (*_fmi2SetContinuousStates)(fmi2Component c, const fmi2Real x[], size_t nx);
typedef fmi2Status    (*_fmi2GetDerivatives)(fmi2Component c, fmi2Real derivatives[], size_t nx);

_fmi2Instantiate             fmi2Instantiate;
_fmi2SetupExperiment         fmi2SetupExperiment;
_fmi2EnterInitializationMode fmi2EnterInitializationMode;
_fmi2ExitInitializationMode  fmi2ExitInitializationMode;
_fmi2SetReal                 fmi2SetReal;
_fmi2GetReal				 fmi2GetReal;
_fmi2EnterContinuousTimeMode fmi2EnterContinuousTimeMode;
_fmi2EnterEventMode          fmi2EnterEventMode;
_fmi2NewDiscreteStates       fmi2NewDiscreteStates;
_fmi2SetTime                 fmi2SetTime;
_fmi2SetContinuousStates     fmi2SetContinuousStates;
_fmi2GetDerivatives          fmi2GetDerivatives;

static void fmuLogger (fmi2ComponentEnvironment componentEnvironment,
  fmi2String instanceName,
  fmi2Status status,
  fmi2String category,
  fmi2String message, ...) 
{
    if (status > fmi2OK)
    { 
        printf(message);
        printf("\n");
    };
}

fmi2CallbackFunctions callbacks = {&fmuLogger, &calloc, &free, NULL, NULL}; 

fmi2Component fmu;

// Value references
const fmi2ValueReference uRef_0[NU_0] = {352321536, 352321537, 352321538, 352321539, 352321540, 352321541, 352321542, 352321543, 352321544};
const fmi2ValueReference yRef_0[NY_0] = {67108864, 67108865};
const fmi2ValueReference xRef_0[NXD_0] = {33554432, 33554433, 33554434, 33554435, 33554436, 33554437, 33554438, 33554439, 33554440, 33554441, 33554442, 33554443, 33554444, 33554445, 33554446, 33554447, 33554448, 33554449, 33554450, 33554451, 33554452, 33554453, 33554454, 33554455, 33554456, 33554457, 33554458, 33554459, 33554460, 33554461, 33554462, 33554463, 33554464, 33554465, 33554466, 33554467, 33554468, 33554469, 33554470, 33554471, 33554472, 33554473, 33554474, 33554475, 33554476, 33554477, 33554478, 33554479, 33554480, 33554481, 33554482, 33554483, 33554484, 33554485, 33554486, 33554487, 33554488, 33554489, 33554490, 33554491, 33554492, 33554493, 33554494, 33554495, 33554496, 33554497, 33554498, 33554499, 33554500, 33554501, 33554502, 33554503, 33554504, 33554505, 33554506, 33554507, 33554508, 33554509, 33554510, 33554511, 33554512, 33554513, 33554514, 33554515, 33554516, 33554517, 33554518, 33554519, 33554520, 33554521, 33554522};
const fmi2ValueReference xdRef_0[NXD_0] = {587202560, 587202561, 587202562, 587202563, 587202564, 587202565, 587202566, 587202567, 587202568, 587202569, 587202570, 587202571, 587202572, 587202573, 587202574, 587202575, 587202576, 587202577, 587202578, 587202579, 587202580, 587202581, 587202582, 587202583, 587202584, 587202585, 587202586, 587202587, 587202588, 587202589, 587202590, 587202591, 587202592, 587202593, 587202594, 587202595, 587202596, 587202597, 587202598, 587202599, 587202600, 587202601, 587202602, 587202603, 587202604, 587202605, 587202606, 587202607, 587202608, 587202609, 587202610, 587202611, 587202612, 587202613, 587202614, 587202615, 587202616, 587202617, 587202618, 587202619, 587202620, 587202621, 587202622, 587202623, 587202624, 587202625, 587202626, 587202627, 587202628, 587202629, 587202630, 587202631, 587202632, 587202633, 587202634, 587202635, 587202636, 587202637, 587202638, 587202639, 587202640, 587202641, 587202642, 587202643, 587202644, 587202645, 587202646, 587202647, 587202648, 587202649, 587202650};
const fmi2ValueReference uRef_1[NU_1] = {352321536, 352321537, 352321538, 352321539, 352321540, 352321541, 352321542, 352321543, 352321544};
const fmi2ValueReference yRef_1[NY_1] = {67108864, 67108865};
const fmi2ValueReference xRef_1[NXD_1] = {33554432, 33554433, 33554434, 33554435, 33554436, 33554437, 33554438, 33554439, 33554440, 33554441, 33554442, 33554443, 33554444, 33554445, 33554446, 33554447, 33554448, 33554449, 33554450, 33554451, 33554452, 33554453, 33554454, 33554455, 33554456, 33554457, 33554458, 33554459, 33554460, 33554461, 33554462, 33554463, 33554464, 33554465, 33554466, 33554467, 33554468, 33554469, 33554470, 33554471, 33554472, 33554473, 33554474, 33554475, 33554476, 33554477, 33554478, 33554479, 33554480, 33554481, 33554482, 33554483, 33554484, 33554485, 33554486, 33554487, 33554488, 33554489, 33554490, 33554491, 33554492, 33554493, 33554494, 33554495, 33554496, 33554497, 33554498, 33554499, 33554500, 33554501, 33554502, 33554503, 33554504, 33554505, 33554506, 33554507, 33554508, 33554509, 33554510, 33554511, 33554512, 33554513, 33554514, 33554515, 33554516, 33554517, 33554518, 33554519, 33554520, 33554521, 33554522};
const fmi2ValueReference xdRef_1[NXD_1] = {587202560, 587202561, 587202562, 587202563, 587202564, 587202565, 587202566, 587202567, 587202568, 587202569, 587202570, 587202571, 587202572, 587202573, 587202574, 587202575, 587202576, 587202577, 587202578, 587202579, 587202580, 587202581, 587202582, 587202583, 587202584, 587202585, 587202586, 587202587, 587202588, 587202589, 587202590, 587202591, 587202592, 587202593, 587202594, 587202595, 587202596, 587202597, 587202598, 587202599, 587202600, 587202601, 587202602, 587202603, 587202604, 587202605, 587202606, 587202607, 587202608, 587202609, 587202610, 587202611, 587202612, 587202613, 587202614, 587202615, 587202616, 587202617, 587202618, 587202619, 587202620, 587202621, 587202622, 587202623, 587202624, 587202625, 587202626, 587202627, 587202628, 587202629, 587202630, 587202631, 587202632, 587202633, 587202634, 587202635, 587202636, 587202637, 587202638, 587202639, 587202640, 587202641, 587202642, 587202643, 587202644, 587202645, 587202646, 587202647, 587202648, 587202649, 587202650};
const fmi2ValueReference uRef_2[NU_2] = {352321536, 352321537, 352321538, 352321539, 352321540, 352321541, 352321542, 352321543, 352321544};
const fmi2ValueReference yRef_2[NY_2] = {67108864, 67108865};
const fmi2ValueReference xRef_2[NXD_2] = {33554432, 33554433, 33554434, 33554435, 33554436, 33554437, 33554438, 33554439, 33554440, 33554441, 33554442, 33554443, 33554444, 33554445, 33554446, 33554447, 33554448, 33554449, 33554450, 33554451, 33554452, 33554453, 33554454, 33554455, 33554456, 33554457, 33554458, 33554459, 33554460, 33554461, 33554462, 33554463, 33554464, 33554465, 33554466, 33554467, 33554468, 33554469, 33554470, 33554471, 33554472, 33554473, 33554474, 33554475, 33554476, 33554477, 33554478, 33554479, 33554480, 33554481, 33554482, 33554483, 33554484, 33554485, 33554486, 33554487, 33554488, 33554489, 33554490, 33554491, 33554492, 33554493, 33554494, 33554495, 33554496, 33554497, 33554498, 33554499, 33554500, 33554501, 33554502, 33554503, 33554504, 33554505, 33554506, 33554507, 33554508, 33554509, 33554510, 33554511, 33554512, 33554513, 33554514, 33554515, 33554516, 33554517, 33554518, 33554519, 33554520, 33554521, 33554522};
const fmi2ValueReference xdRef_2[NXD_2] = {587202560, 587202561, 587202562, 587202563, 587202564, 587202565, 587202566, 587202567, 587202568, 587202569, 587202570, 587202571, 587202572, 587202573, 587202574, 587202575, 587202576, 587202577, 587202578, 587202579, 587202580, 587202581, 587202582, 587202583, 587202584, 587202585, 587202586, 587202587, 587202588, 587202589, 587202590, 587202591, 587202592, 587202593, 587202594, 587202595, 587202596, 587202597, 587202598, 587202599, 587202600, 587202601, 587202602, 587202603, 587202604, 587202605, 587202606, 587202607, 587202608, 587202609, 587202610, 587202611, 587202612, 587202613, 587202614, 587202615, 587202616, 587202617, 587202618, 587202619, 587202620, 587202621, 587202622, 587202623, 587202624, 587202625, 587202626, 587202627, 587202628, 587202629, 587202630, 587202631, 587202632, 587202633, 587202634, 587202635, 587202636, 587202637, 587202638, 587202639, 587202640, 587202641, 587202642, 587202643, 587202644, 587202645, 587202646, 587202647, 587202648, 587202649, 587202650};
const fmi2ValueReference pRef[NP] = {16777216, 16777217, 16777218, 16777219, 16777221, 16777222, 16777223, 16777224, 16777225, 16777226, 16777228, 16777229, 16777230, 16777231};


/*********************** MUSCOD *****************************************************************************************/

static void mfcn_2(double *ts, double *sd, double *sa,
	double *p, double *pr, double *mval, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = MFCN_DPND(*ts,*sd,0,0,0);
		return;
	}
	*mval = (-sd[90] / *ts)*1.0;
}



static void ffcn_0(double *t, double *xd, double *xa, double *u,
	double *p, double *rhs, double *rwh, long *iwh, InfoPtr *info)
{
	// Set Time
	fmi2SetTime(fmu, *t);
	// Set Inputs
	fmi2SetReal(fmu, uRef_0, NU_0, u);
	// Set Parameters
	fmi2SetReal(fmu, pRef, NP, p);
	// Set States
	fmi2SetContinuousStates(fmu, xd, NXD_0);
	// Get Derivatives
	fmi2GetDerivatives(fmu, rhs, NXD_0);
}

static void ffcn_1(double *t, double *xd, double *xa, double *u,
	double *p, double *rhs, double *rwh, long *iwh, InfoPtr *info)
{
	// Set Time
	fmi2SetTime(fmu, *t);
	// Set Inputs
	fmi2SetReal(fmu, uRef_1, NU_1, u);
	// Set Parameters
	fmi2SetReal(fmu, pRef, NP, p);
	// Set States
	fmi2SetContinuousStates(fmu, xd, NXD_1);
	// Get Derivatives
	fmi2GetDerivatives(fmu, rhs, NXD_1);
}

static void ffcn_2(double *t, double *xd, double *xa, double *u,
	double *p, double *rhs, double *rwh, long *iwh, InfoPtr *info)
{
	// Set Time
	fmi2SetTime(fmu, *t);
	// Set Inputs
	fmi2SetReal(fmu, uRef_2, NU_2, u);
	// Set Parameters
	fmi2SetReal(fmu, pRef, NP, p);
	// Set States
	fmi2SetContinuousStates(fmu, xd, NXD_2);
	// Get Derivatives
	fmi2GetDerivatives(fmu, rhs, NXD_2);
}



static void rdfcn_S_0(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,0,0,0,*p,0);
		return;
	}

  /* equality constraints */

  /* inequality constraints */
  res[0] = ((0.475-p[11]*p[12])/(p[11]-1))-0.0009;
}

static void rdfcn_S_1(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,*sd,0,0,0,0);
		return;
	}

  /* equality constraints */

  /* inequality constraints */
  res[0] = sd[33]-383.15;
  res[1] = sd[43]-383.15;
  res[2] = sd[44]-383.15;
}

static void rdfcn_S_2(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,*sd,0,0,0,0);
		return;
	}

  /* equality constraints */

  /* inequality constraints */
  res[0] = sd[43]-383.15;
}

static void rdfcn_E_2(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,*sd,0,0,*p,0);
		return;
	}

  /* equality constraints */

  /* inequality constraints */
  res[0] = -(sd[85]+sd[87])/(sd[78]+sd[84]+sd[86])-p[0];
}



static void rcfcn0(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,*sd,0,0,0,0);
		return;
	}
	res[0] = sd[0];
	res[1] = sd[1];
	res[2] = sd[2];
	res[3] = sd[3];
	res[4] = sd[4];
	res[5] = sd[5];
	res[6] = sd[6];
	res[7] = sd[7];
	res[8] = sd[8];
	res[9] = sd[9];
	res[10] = sd[10];
	res[11] = sd[11];
	res[12] = sd[12];
	res[13] = sd[13];
	res[14] = sd[14];
	res[15] = sd[15];
	res[16] = sd[16];
	res[17] = sd[17];
	res[18] = sd[18];
	res[19] = sd[19];
	res[20] = sd[20];
	res[21] = sd[21];
	res[22] = sd[22];
	res[23] = sd[23];
	res[24] = sd[68];
	res[25] = sd[69];
	res[26] = sd[24];
	res[27] = sd[25];
	res[28] = sd[26];
	res[29] = sd[27];
	res[30] = sd[28];
	res[31] = sd[29];
	res[32] = sd[30];
	res[33] = sd[31];
	res[34] = sd[32];
	res[35] = sd[33];
	res[36] = sd[34];
	res[37] = sd[35];
	res[38] = sd[36];
	res[39] = sd[37];
	res[40] = sd[38];
	res[41] = sd[39];
	res[42] = sd[40];
	res[43] = sd[41];
	res[44] = sd[42];
	res[45] = sd[43];
	res[46] = sd[44];
	res[47] = sd[45];
	res[48] = -(sd[46]);
	res[49] = -(sd[47]);
	res[50] = -(sd[48]);
	res[51] = -(sd[49]);
	res[52] = -(sd[50]);
	res[53] = -(sd[51]);
	res[54] = -(sd[52]);
	res[55] = -(sd[53]);
	res[56] = -(sd[54]);
	res[57] = -(sd[55]);
	res[58] = -(sd[56]);
	res[59] = -(sd[57]);
	res[60] = -(sd[58]);
	res[61] = -(sd[59]);
	res[62] = -(sd[60]);
	res[63] = -(sd[61]);
	res[64] = -(sd[62]);
	res[65] = -(sd[63]);
	res[66] = -(sd[64]);
	res[67] = -(sd[65]);
	res[68] = -(sd[66]);
	res[69] = -(sd[67]);

}

static void rcfcn1(double *ts, double *sd, double *sa, double *u,
	double *p, double *pr, double *res, long *dpnd, InfoPtr *info)
{
	if (*dpnd) {
		*dpnd = RFCN_DPND(0,*sd,0,0,0,0);
		return;
	}
	res[0] = -(sd[0]);
	res[1] = -(sd[1]);
	res[2] = -(sd[2]);
	res[3] = -(sd[3]);
	res[4] = -(sd[4]);
	res[5] = -(sd[5]);
	res[6] = -(sd[6]);
	res[7] = -(sd[7]);
	res[8] = -(sd[8]);
	res[9] = -(sd[9]);
	res[10] = -(sd[10]);
	res[11] = -(sd[11]);
	res[12] = -(sd[12]);
	res[13] = -(sd[13]);
	res[14] = -(sd[14]);
	res[15] = -(sd[15]);
	res[16] = -(sd[16]);
	res[17] = -(sd[17]);
	res[18] = -(sd[18]);
	res[19] = -(sd[19]);
	res[20] = -(sd[20]);
	res[21] = -(sd[21]);
	res[22] = -(sd[22]);
	res[23] = -(sd[23]);
	res[24] = -(sd[68]);
	res[25] = -(sd[69]);
	res[26] = -(sd[46]);
	res[27] = -(sd[47]);
	res[28] = -(sd[48]);
	res[29] = -(sd[49]);
	res[30] = -(sd[50]);
	res[31] = -(sd[51]);
	res[32] = -(sd[52]);
	res[33] = -(sd[53]);
	res[34] = -(sd[54]);
	res[35] = -(sd[55]);
	res[36] = -(sd[56]);
	res[37] = -(sd[57]);
	res[38] = -(sd[58]);
	res[39] = -(sd[59]);
	res[40] = -(sd[60]);
	res[41] = -(sd[61]);
	res[42] = -(sd[62]);
	res[43] = -(sd[63]);
	res[44] = -(sd[64]);
	res[45] = -(sd[65]);
	res[46] = -(sd[66]);
	res[47] = -(sd[67]);
	res[48] = sd[24];
	res[49] = sd[25];
	res[50] = sd[26];
	res[51] = sd[27];
	res[52] = sd[28];
	res[53] = sd[29];
	res[54] = sd[30];
	res[55] = sd[31];
	res[56] = sd[32];
	res[57] = sd[33];
	res[58] = sd[34];
	res[59] = sd[35];
	res[60] = sd[36];
	res[61] = sd[37];
	res[62] = sd[38];
	res[63] = sd[39];
	res[64] = sd[40];
	res[65] = sd[41];
	res[66] = sd[42];
	res[67] = sd[43];
	res[68] = sd[44];
	res[69] = sd[45];

}



extern "C" void def_model(void);
  void def_model(void)
{
    def_mdims(NMOS, NP, NRC, NRCE);
	def_mstage(0, NXD_0, NXA_0, NU_0, NULL, NULL, 0, 0, 0, NULL, ffcn_0, NULL, NULL, NULL);
	def_mstage(1, NXD_1, NXA_1, NU_1, NULL, NULL, 0, 0, 0, NULL, ffcn_1, NULL, NULL, NULL);
	def_mstage(2, NXD_2, NXA_2, NU_2, mfcn_2, NULL, 0, 0, 0, NULL, ffcn_2, NULL, NULL, NULL);
	
    def_mpc(0, "s", NPR_0, NRD_S_0, NRDE_S_0, rdfcn_S_0, NULL);
	def_mpc(1, "s", NPR_1, NRD_S_1, NRDE_S_1, rdfcn_S_1, NULL);
	def_mpc(2, "s", NPR_2, NRD_S_2, NRDE_S_2, rdfcn_S_2, NULL);
	def_mpc(2, "e", NPR_2, NRD_E_2, NRDE_E_2, rdfcn_E_2, rcfcn1);
	
    def_mpc(0, "s", 0, 0, 0, NULL, rcfcn0);
	//def_mpc(2, "e", 0, 0, 0, NULL, rcfcn1);
	
    

/*********************** FMI *****************************************************************************************/

    // load DLL
    HINSTANCE hInstLibrary = LoadLibrary("D:\\Engelpracht\\transheat\\TransHeat\\Optimization\\Paper2021_AdHT_RecoverySchemes\\25_90_90_110\\04-HMR\\05-PFexall_AD_SC_VAds_ScalesAndBounds\\binaries\\win64\\HMR_SG123_5_5_10.dll");    	
    if (hInstLibrary)
    {
      printf(" .dll loaded. \n");
    }
    else
    {
      printf(" Error loading FMU .dll. \n");
      return;
    }    
    fmi2Instantiate             = (_fmi2Instantiate)             GetProcAddress(hInstLibrary, "fmi2Instantiate");
    if (!fmi2Instantiate)             printf(" Did not find function fmi2Instantiate() in loaded FMU dll. \n");
    fmi2SetupExperiment         = (_fmi2SetupExperiment)         GetProcAddress(hInstLibrary, "fmi2SetupExperiment");
    if (!fmi2SetupExperiment)         printf(" Did not find function fmi2SetupExperiment() in loaded FMU dll. \n");    
    fmi2EnterInitializationMode = (_fmi2EnterInitializationMode) GetProcAddress(hInstLibrary, "fmi2EnterInitializationMode");
    if (!fmi2EnterInitializationMode) printf(" Did not find function fmi2EnterInitializationMode() in loaded FMU dll. \n");
    fmi2ExitInitializationMode  = (_fmi2ExitInitializationMode)  GetProcAddress(hInstLibrary, "fmi2ExitInitializationMode");
    if (!fmi2ExitInitializationMode)  printf(" Did not find function fmi2ExitInitializationMode() in loaded FMU dll. \n");
    fmi2SetReal                 = (_fmi2SetReal)                 GetProcAddress(hInstLibrary, "fmi2SetReal");
    if (!fmi2SetReal)                 printf(" Did not find function fmi2SetReal() in loaded FMU dll. \n");
	fmi2GetReal					= (_fmi2GetReal)				 GetProcAddress(hInstLibrary, "fmi2GetReal");
	if (!fmi2GetReal)				  printf(" Did not find function fmi2GetReal() in loaded FMU dll. \n");
    fmi2EnterContinuousTimeMode = (_fmi2EnterContinuousTimeMode) GetProcAddress(hInstLibrary, "fmi2EnterContinuousTimeMode");
    if (!fmi2EnterContinuousTimeMode) printf(" Did not find function fmi2EnterContinuousTimeMode() in loaded FMU dll. \n");
    fmi2EnterEventMode          = (_fmi2EnterEventMode) GetProcAddress(hInstLibrary, "fmi2EnterEventMode");
    if (!fmi2EnterEventMode)          printf(" Did not find function fmi2EnterEventMode() in loaded FMU dll. \n");
    fmi2NewDiscreteStates       = (_fmi2NewDiscreteStates)       GetProcAddress(hInstLibrary, "fmi2NewDiscreteStates");
    if (!fmi2NewDiscreteStates)       printf(" Did not find function fmi2NewDiscreteStates() in loaded FMU dll. \n");
    fmi2SetTime                 = (_fmi2SetTime)                 GetProcAddress(hInstLibrary, "fmi2SetTime");
    if (!fmi2SetTime)                 printf(" Did not find function fmi2SetTime() in loaded FMU dll. \n");
    fmi2SetContinuousStates     = (_fmi2SetContinuousStates)     GetProcAddress(hInstLibrary, "fmi2SetContinuousStates");
    if (!fmi2SetContinuousStates)     printf(" Did not find function fmi2SetContinuousStates() in loaded FMU dll. \n");
    fmi2GetDerivatives          = (_fmi2GetDerivatives)          GetProcAddress(hInstLibrary, "fmi2GetDerivatives");
    if (!fmi2GetDerivatives)          printf(" Did not find function fmi2GetDerivatives() in loaded FMU dll. \n");


    const char* instanceName = "fmu";
    const char* GUID = "{14f11be2-fd99-4070-9935-f31d8da1d0bc}";
    const char* resourceLocation = "";

    // Instantiate fmu
    fmu = fmi2Instantiate(instanceName, fmi2ModelExchange, GUID, resourceLocation, &callbacks, fmi2False, fmi2False);
    if (!fmu){
      printf("\n fmu instantiation failed! \n");} 
    else {
      printf("\n fmu instantiated. \n");}

    // Set Time
    //status = fmiSetTime(fmu, 0.0);

    fmi2Status status;

    status = fmi2SetupExperiment(fmu, fmi2False, 1e-10, 0.0, fmi2False, 0.0);
    if (status > fmi2Warning) printf("Setup Experiment failed!\n");

    status = fmi2EnterInitializationMode(fmu);
    if (status > fmi2Warning) printf("Enter Initialization Mode failed!\n");   

    // Set inputs
	const fmi2Real uInit_0[NU_0] = {0.0, 1.0, 0.0, 363.15, 0.0, 0.0, 1.0, 363.15, 0.0};
	status = fmi2SetReal(fmu, uRef_0, NU_0, uInit_0);
	if (status > fmi2Warning) printf("Set inputs failed!\n");

	
	
	// Get outputs
	// here we need to define the outputs that we want to read from the fmu
	// status = fmi2GetReal(fmu, outRef, NY, values)
	// if (status > fmi2Warning) printf("Get outputs failed!\n")

    status = fmi2ExitInitializationMode(fmu);
    if (status > fmi2Warning) printf("Exit Initialization Mode failed!\n");   
    
    fmi2EventInfo eventInfo;
    status = fmi2NewDiscreteStates(fmu, &eventInfo);
    // while Schleife mit eventInfo.newDiscreteStatesNeeded??

    status = fmi2EnterContinuousTimeMode(fmu);
    if (status > fmi2Warning) printf("Enter Continuous Time Mode failed!\n");

}


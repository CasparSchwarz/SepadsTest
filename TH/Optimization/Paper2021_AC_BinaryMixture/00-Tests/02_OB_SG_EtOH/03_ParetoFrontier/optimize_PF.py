# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import moba_muscod as momu
import numpy as np
import pandas as pd
import pickle


#%% Basic variables
#
T_low = 273.15 + 10
T_med = 273.15 + 30
T_high = 273.15 + 90


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/TransHeat_Applications_Paper2021_0AC_0BinaryMixture_MUSCOD_OneBedChiller_0SG_0EtOH_0MUSCOD.fmu')

#Found input variables:
#
#u0:  T_input_ads
#
#Found parameters:
#
#p0:  T_low
#p1:  T_med
#p2:  V_flow_evp
#p3:  V_flow_ads
#p4:  V_flow_cond
#p5:  m_sorbent
#p6:  alphaA_evp
#p7:  alphaA_adsorber
#p8:  alphaA_cond
#p9:  D_des
#p10:  D_ads
#p11:  COP_min
#p12:  oneBedAdsorptionChiller.evpGeometry.length
#p13:  oneBedAdsorptionChiller.adsorberGeometry.length_hx
#p14:  oneBedAdsorptionChiller.condGeometry.length
#p15:  oneBedAdsorptionChiller.condenser.use_stateLimiter
#p16:  oneBedAdsorptionChiller.condenser.dh_VLE
#p17:  oneBedAdsorptionChiller.condenser.tube.liquidCell[1].heatTransfer.coilDiameter
#p18:  oneBedAdsorptionChiller.condenser.tube.liquidCell[2].heatTransfer.coilDiameter
#p19:  oneBedAdsorptionChiller.condenser.tube.liquidCell[3].heatTransfer.coilDiameter
#p20:  oneBedAdsorptionChiller.condenser.tube.liquidCell[4].heatTransfer.coilDiameter
#p21:  oneBedAdsorptionChiller.condenser.tube.liquidCell[5].heatTransfer.coilDiameter
#p22:  oneBedAdsorptionChiller.condenser.tube.liquidCell[6].heatTransfer.coilDiameter
#p23:  oneBedAdsorptionChiller.condenser.tube.liquidCell[7].heatTransfer.coilDiameter
#p24:  oneBedAdsorptionChiller.condenser.tube.liquidCell[8].heatTransfer.coilDiameter
#p25:  oneBedAdsorptionChiller.condenser.tube.liquidCell[9].heatTransfer.coilDiameter
#p26:  oneBedAdsorptionChiller.condenser.tube.liquidCell[10].heatTransfer.coilDiameter
#p27:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p28:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair.use_CharCurveLimiter
#p29:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair.A_min
#p30:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p31:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_AEqu.use_CharCurveLimiter
#p32:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_AEqu.A_min
#p33:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p34:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_AEqu.use_CharCurveLimiter
#p35:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_AEqu.A_min
#p36:  oneBedAdsorptionChiller.evaporator.use_stateLimiter
#p37:  oneBedAdsorptionChiller.evaporator.dh_VLE
#
#Found differential states:
#
#x0:  oneBedAdsorptionChiller.condenser.tube.wallCell[1].T
#x1:  oneBedAdsorptionChiller.condenser.tube.wallCell[2].T
#x2:  oneBedAdsorptionChiller.condenser.tube.wallCell[3].T
#x3:  oneBedAdsorptionChiller.condenser.tube.wallCell[4].T
#x4:  oneBedAdsorptionChiller.condenser.tube.wallCell[5].T
#x5:  oneBedAdsorptionChiller.condenser.tube.wallCell[6].T
#x6:  oneBedAdsorptionChiller.condenser.tube.wallCell[7].T
#x7:  oneBedAdsorptionChiller.condenser.tube.wallCell[8].T
#x8:  oneBedAdsorptionChiller.condenser.tube.wallCell[9].T
#x9:  oneBedAdsorptionChiller.condenser.tube.wallCell[10].T
#x10:  oneBedAdsorptionChiller.condenser.tube.liquidCell[1].T
#x11:  oneBedAdsorptionChiller.condenser.tube.liquidCell[2].T
#x12:  oneBedAdsorptionChiller.condenser.tube.liquidCell[3].T
#x13:  oneBedAdsorptionChiller.condenser.tube.liquidCell[4].T
#x14:  oneBedAdsorptionChiller.condenser.tube.liquidCell[5].T
#x15:  oneBedAdsorptionChiller.condenser.tube.liquidCell[6].T
#x16:  oneBedAdsorptionChiller.condenser.tube.liquidCell[7].T
#x17:  oneBedAdsorptionChiller.condenser.tube.liquidCell[8].T
#x18:  oneBedAdsorptionChiller.condenser.tube.liquidCell[9].T
#x19:  oneBedAdsorptionChiller.condenser.tube.liquidCell[10].T
#x20:  oneBedAdsorptionChiller.condenser.phaseSeparator.T
#x21:  oneBedAdsorptionChiller.condenser.phaseSeparator.d
#x22:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[1].T
#x23:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[2].T
#x24:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[3].T
#x25:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[4].T
#x26:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[5].T
#x27:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[6].T
#x28:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[7].T
#x29:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[8].T
#x30:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[9].T
#x31:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[10].T
#x32:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[11].T
#x33:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[12].T
#x34:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[13].T
#x35:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[14].T
#x36:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[15].T
#x37:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[16].T
#x38:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[17].T
#x39:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[18].T
#x40:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[19].T
#x41:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[20].T
#x42:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[1].T
#x43:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[2].T
#x44:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[3].T
#x45:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[4].T
#x46:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[5].T
#x47:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[6].T
#x48:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[7].T
#x49:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[8].T
#x50:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[9].T
#x51:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[10].T
#x52:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[11].T
#x53:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[12].T
#x54:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[13].T
#x55:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[14].T
#x56:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[15].T
#x57:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[16].T
#x58:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[17].T
#x59:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[18].T
#x60:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[19].T
#x61:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[20].T
#x62:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].T
#x63:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].x
#x64:  oneBedAdsorptionChiller.evaporator.tube.wallCell[1].T
#x65:  oneBedAdsorptionChiller.evaporator.tube.wallCell[2].T
#x66:  oneBedAdsorptionChiller.evaporator.tube.wallCell[3].T
#x67:  oneBedAdsorptionChiller.evaporator.tube.wallCell[4].T
#x68:  oneBedAdsorptionChiller.evaporator.tube.wallCell[5].T
#x69:  oneBedAdsorptionChiller.evaporator.tube.wallCell[6].T
#x70:  oneBedAdsorptionChiller.evaporator.tube.wallCell[7].T
#x71:  oneBedAdsorptionChiller.evaporator.tube.wallCell[8].T
#x72:  oneBedAdsorptionChiller.evaporator.tube.wallCell[9].T
#x73:  oneBedAdsorptionChiller.evaporator.tube.wallCell[10].T
#x74:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[1].T
#x75:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[2].T
#x76:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[3].T
#x77:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[4].T
#x78:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[5].T
#x79:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[6].T
#x80:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[7].T
#x81:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[8].T
#x82:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[9].T
#x83:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[10].T
#x84:  oneBedAdsorptionChiller.evaporator.phaseSeparator.T
#x85:  oneBedAdsorptionChiller.evaporator.phaseSeparator.d
#x86:  Q_E
#x87:  Q_A
#x88:  Q_C
#x89:  Q_A_input
#x90:  Q_E_SCP_sor
#x91:  Q_E_SCP_sor_ads
#x92:  Q_E_SCP_sor_ads_evp_cond
#
#Found output variables:
#
#y0:  Q_flow_E
#y1:  Q_flow_A
#y2:  Q_flow_C
#y3:  Q_flow_A_input


# %% State variables
#
x0=np.ones(93)

x0[0:10] = T_med        # Wandtemperatur Kondensator
x0[10:20] = T_med       # Fluidtemperatur Kondensator
x0[20] = T_med          # VLE-Temperatur Kondensator
#x0[21] = 125            # VLE-Dichte Kondensator
x0[21] = 200            # VLE-Dichte Kondensator

x0[22:42] = T_med       # Wandtemperatur Adsorber 1
x0[42:62] = T_med       # Fluidtemperatur Adsorber 1
x0[62] = T_med          # Sorbenstemperatur Adsorber 1
x0[63] = 0.05           # Beladung Adsorber 1

x0[64:74] = T_low       # Wandtemperatur Verdampfer
x0[74:84] = T_low       # Fluidtemperatur Verdampfer
x0[84] = T_low          # VLE-Temperatur Verdampfer
x0[85] = 100            # VLE-Dichte Verdampfer

x0[86:93] = 0           # Energien
     

xLB=np.ones(93)

xLB[0:10] = T_med-15    # Wandtemperatur Kondensator
xLB[10:20] = T_med-15   # Fluidtemperatur Kondensator
xLB[20] = T_med-15      # VLE-Temperatur Kondensator
#xLB[21] = 5             # VLE-Dichte Kondensator
xLB[21] = 50             # VLE-Dichte Kondensator

xLB[22:42] = T_med-15   # Wandtemperatur Adsorber 1
xLB[42:62] = T_med-15   # Fluidtemperatur Adsorber 1
xLB[62] = T_med-15      # Sorbenstemperatur Adsorber 1
xLB[63] = 0.025         # Beladung Adsorber 1

xLB[67:74] = max(T_low-30,160.15)   # Wandtemperatur Verdampfer
xLB[74:84] = max(T_low-30,160.15)   # Fluidtemperatur Verdampfer
xLB[84] = max(T_low-30,160.15)      # VLE-Temperatur Verdampfer
xLB[85] = 15           # VLE-Dichte Verdampfer

xLB[86:93] = -1e20      # Energien
     

xUB=np.ones(93)

xUB[0:10] = T_med+30    # Wandtemperatur Kondensator
xUB[10:20] = T_med+30   # Fluidtemperatur Kondensator
xUB[20] = T_med+30      # VLE-Temperatur Kondensator
xUB[21] = 400           # VLE-Dichte Kondensator

xUB[22:42] = T_high+30  # Wandtemperatur Adsorber 1
xUB[42:62] = T_high+30  # Fluidtemperatur Adsorber 1
xUB[62] = T_high+30     # Sorbenstemperatur Adsorber 1
xUB[63] = 0.4           # Beladung Adsorber 1

xUB[64:74] = T_low+30   # Wandtemperatur Verdampfer
xUB[74:84] = T_low+30   # Fluidtemperatur Verdampfer
xUB[84] = T_low+30      # VLE-Temperatur Verdampfer
xUB[85] = 300           # VLE-Dichte Verdampfer

xUB[86:93] = 1e20       # Energien
     

xScale=np.ones(93)

xScale[0:10] = T_med                # Wandtemperatur Kondensator
xScale[10:20] = T_med               # Fluidtemperatur Kondensator
xScale[20] = T_med                  # VLE-Temperatur Kondensator
xScale[21] = 200                    # VLE-Dichte Kondensator

xScale[22:42] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[42:62] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[62] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[63] = 0.15                   # Beladung Adsorber 1

xScale[64:74] = T_low               # Wandtemperatur Verdampfer
xScale[74:84] = T_low               # Fluidtemperatur Verdampfer
xScale[84] = T_low                  # VLE-Temperatur Verdampfer
xScale[85] = 150                    # VLE-Dichte Verdampfer

xScale[86:93] = 2e5                 # Energien
     
 

xFixed=np.zeros(93,dtype=bool)
#xFixed[0:93] = 1
xFixed[86:93] = 1                   # Energien


# %% Parameters - Not used yet
#
ocp.selectParameters(['COP_min',
                      'T_low',
                      'T_med',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond'])

cop_min = 0.1

p0=np.array([cop_min, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pLB=np.array([0, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pUB=np.array([1, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pScale=np.array([0.5, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])

pFixed=np.zeros(6,dtype=bool)
pFixed[0:6] = 1


# %% Inputs: 
# Input Adsorbertemperatur 1
#
uLB=np.array([T_med])
uUB=np.array([T_high])
uFixed=np.ones(1)


# %% Stage 1 - Adsorber 1 adsorbiert
#
u0 = np.array([T_med])
uScale = np.array([T_med])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=50, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2 - Adsorber 1 desorbiert und Adsorber 2 adsorbiert
#
ocp.addStage()

u1 = np.array([T_high])
uScale1 = np.array([T_high])
xFixed1=np.zeros(93,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=50, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=1)

	      
# %% Set up constrains for optimisation problem
# Achtung bei der CPP-Datei: Es darf pro stage immer nur jeweils eine 's' oder
# 'e' oder ... -constraint geben! Bsp.:
#
#   Constraint(Stage, Wo, Keine Ahnung, Anzahl Constraints Punkt S, Anzahl Constraints Endpunkt,  Decoupled-Constraints, Coupled-Constraints)
#   def_mpc(0, "s", NPR_0, NRD_S_0, NRDE_S_0, rdfcn_S_0, rcfcn0);
#	def_mpc(1, "s", NPR_1, NRD_S_1, NRDE_S_1, rdfcn_S_1, NULL);
#	def_mpc(2, "s", NPR_2, NRD_S_2, NRDE_S_2, rdfcn_S_2, NULL);
#	
#	def_mpc(2, "e", 0, 0, 0, NULL, rcfcn1);
#
#
# ==> ==> ==> Pro "Wo" (also e, s, ...) darf pro Stage nur eine Funktion definiert werden!
# ==> ==> ==> Ggf. hart in der cpp ändern! Und umschreiben!
#
# Cycle steady state
#
css=np.zeros([86],dtype=int)
css[0:86]=np.linspace(0,85,num=86,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

# Pareto-Kurve: Mindest-COP, der erreicht werden muss
#
ocp.addConstraint(constr='x86/x89>p0', shootingNode='e', stageIndex=1)


# Cost function: Maximiere Nutzleistung
#
ocp.setCostFunction(mval  = '-x90 / *ts', stageIndex=1) # SCP_sor Modelica
#ocp.setCostFunction(mval  = '-x86/x89', stageIndex=1) # COP Modelica


#%% Estimate start values
#
#result = ocp.estimateSettings()


#%% Optimisation
#
# Setup for Pareto Frontier
#
#ocp.loadSettings(resultAsStart="all")
#ocp.config.pstart[5]=cop_min

# Solving
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 150
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'
#results=ocp.solve(writeDAT=True, writeCPP=True, compileCPP=True)

COP_min = 0.1100
COP_max = 0.2100
COP_RANGE = np.arange(COP_min, COP_max, 0.0050)

Columns = ['T_low',
           'T_med',
           'T_high',
           'tau',
           'tau1',
           'tau2',
           'COP_min',
           'COP',
           'SHP_sor',
           'SHP_sor_ads',
           'SHP_sor_ads_evp_cond',]

df_results = pd.DataFrame(index=np.arange(COP_RANGE.size), columns=Columns)
df_results = df_results.fillna(0)


# %% Optimise control of AdHT
#
for ind, val in enumerate(COP_RANGE):
    # Optimise AdHT
    #
    ocp.loadSettings(resultAsStart="all")
    ocp.config.pstart[0] = val
#    ocp.config.stagesList[0].dstart[0,21] = 200
#    ocp.config.stagesList[0].dstart[1,21] = 200
#    ocp.config.stagesList[1].dstart[0,21] = 200
#    ocp.config.stagesList[1].dstart[1,21] = 200
#    results = ocp.solve(writeDAT=True, writeCPP=True, compileCPP=True)
#    results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
    results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=False)
    
    tau_1 = results.time[1][0]
    tau_2 = results.time[-1][0] - results.time[-2][0]
    tau = tau_1 + tau_2
    
    COP_min = val
    
    COP = results.sd[-1][86] / (results.sd[-1][89])
    SHP_sor = results.sd[-1][90] / tau
    SHP_sor_ads = results.sd[-1][91] / tau
    SHP_sor_ads_evp_cond = results.sd[-1][92] / tau
    
    # Stora data in data frame
    #
    df_results.loc[ind, 'T_low'] = T_low
    df_results.loc[ind, 'T_med'] = T_med
    df_results.loc[ind, 'T_high'] = T_high
    df_results.loc[ind, 'tau'] = tau
    df_results.loc[ind, 'tau1'] = tau_1
    df_results.loc[ind, 'tau2'] = tau_2
    df_results.loc[ind, 'COP_min'] = COP_min
    df_results.loc[ind, 'COP'] = COP
    df_results.loc[ind, 'SHP_sor'] = SHP_sor
    df_results.loc[ind, 'SHP_sor_ads'] = SHP_sor_ads
    df_results.loc[ind, 'SHP_sor_ads_evp_cond'] = SHP_sor_ads_evp_cond
    
    # Save data
    #
    pickle.dump(df_results, open("ParetoFrontier.pkl", "wb"))
    tmp_name = 'ParetoFrontier__' + str(round(val,4)) + '.mat'
    ocp.exportResultToMatlab(tmp_name)
    

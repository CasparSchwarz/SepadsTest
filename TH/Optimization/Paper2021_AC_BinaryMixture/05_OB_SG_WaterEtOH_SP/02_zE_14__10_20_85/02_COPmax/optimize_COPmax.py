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


#%% Basic variables
#
T_low = 273.15 + 10
T_med = 273.15 + 20
T_high = 273.15 + 85


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/TransHeat_Applications_Paper2021_0AC_0BinaryMixture_MUSCOD_OneBedChiller_0SG_0WaterEtOH_0MUSCOD.fmu')

#Found input variables:
#
#u0:  T_input_ads
#
#Found parameters:
#
#p0:  COP_min
#p1:  x_error
#p2:  x_comp2_set
#p3:  x_comp2_min
#p4:  T_low
#p5:  T_med
#p6:  V_flow_evp
#p7:  V_flow_ads
#p8:  V_flow_cond
#p9:  m_sorbent
#p10:  alphaA_evp
#p11:  alphaA_adsorber
#p12:  alphaA_cond
#p13:  D_des_comp1
#p14:  D_ads_comp1
#p15:  oneBedAdsorptionChiller.evpGeometry.length
#p16:  oneBedAdsorptionChiller.adsorberGeometry.length_hx
#p17:  oneBedAdsorptionChiller.condGeometry.length
#p18:  oneBedAdsorptionChiller.condenser.tube.liquidCell[1].heatTransfer.coilDiameter
#p19:  oneBedAdsorptionChiller.condenser.tube.liquidCell[2].heatTransfer.coilDiameter
#p20:  oneBedAdsorptionChiller.condenser.tube.liquidCell[3].heatTransfer.coilDiameter
#p21:  oneBedAdsorptionChiller.condenser.tube.liquidCell[4].heatTransfer.coilDiameter
#p22:  oneBedAdsorptionChiller.condenser.tube.liquidCell[5].heatTransfer.coilDiameter
#p23:  oneBedAdsorptionChiller.condenser.tube.liquidCell[6].heatTransfer.coilDiameter
#p24:  oneBedAdsorptionChiller.condenser.tube.liquidCell[7].heatTransfer.coilDiameter
#p25:  oneBedAdsorptionChiller.condenser.tube.liquidCell[8].heatTransfer.coilDiameter
#p26:  oneBedAdsorptionChiller.condenser.tube.liquidCell[9].heatTransfer.coilDiameter
#p27:  oneBedAdsorptionChiller.condenser.tube.liquidCell[10].heatTransfer.coilDiameter
#p28:  oneBedAdsorptionChiller.condenser.phaseSeperator.flash_calculation.component1_liq.interpolateTransportProperties
#p29:  oneBedAdsorptionChiller.condenser.phaseSeperator.flash_calculation.component2_liq.interpolateTransportProperties
#p30:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair_comp1.dT
#p31:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair_comp1.adsorpt.interpolateTransportProperties
#p32:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair_comp2.dT
#p33:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].workingPair_comp2.adsorpt.interpolateTransportProperties
#p34:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_comp1_AEqu.dT
#p35:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_comp1_AEqu.adsorpt.interpolateTransportProperties
#p36:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_comp2_AEqu.dT
#p37:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_A[1].workingPair_comp2_AEqu.adsorpt.interpolateTransportProperties
#p38:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_comp1_AEqu.dT
#p39:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_comp1_AEqu.adsorpt.interpolateTransportProperties
#p40:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_comp2_AEqu.dT
#p41:  oneBedAdsorptionChiller.adsorberBed.massTransferDiffusion_B[1].workingPair_comp2_AEqu.adsorpt.interpolateTransportProperties
#p42:  oneBedAdsorptionChiller.evaporator.phaseSeperator.flash_calculation.component1_liq.interpolateTransportProperties
#p43:  oneBedAdsorptionChiller.evaporator.phaseSeperator.flash_calculation.component2_liq.interpolateTransportProperties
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
#x20:  oneBedAdsorptionChiller.condenser.phaseSeperator.z_i[1]
#x21:  oneBedAdsorptionChiller.condenser.phaseSeperator.v_m
#x22:  oneBedAdsorptionChiller.condenser.phaseSeperator.u_m
#x23:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[1].T
#x24:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[2].T
#x25:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[3].T
#x26:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[4].T
#x27:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[5].T
#x28:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[6].T
#x29:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[7].T
#x30:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[8].T
#x31:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[9].T
#x32:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[10].T
#x33:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[11].T
#x34:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[12].T
#x35:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[13].T
#x36:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[14].T
#x37:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[15].T
#x38:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[16].T
#x39:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[17].T
#x40:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[18].T
#x41:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[19].T
#x42:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell[20].T
#x43:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[1].T
#x44:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[2].T
#x45:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[3].T
#x46:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[4].T
#x47:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[5].T
#x48:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[6].T
#x49:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[7].T
#x50:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[8].T
#x51:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[9].T
#x52:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[10].T
#x53:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[11].T
#x54:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[12].T
#x55:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[13].T
#x56:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[14].T
#x57:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[15].T
#x58:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[16].T
#x59:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[17].T
#x60:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[18].T
#x61:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[19].T
#x62:  oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidCell[20].T
#x63:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].T
#x64:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].x[1]
#x65:  oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].x[2]
#x66:  oneBedAdsorptionChiller.evaporator.tube.wallCell[1].T
#x67:  oneBedAdsorptionChiller.evaporator.tube.wallCell[2].T
#x68:  oneBedAdsorptionChiller.evaporator.tube.wallCell[3].T
#x69:  oneBedAdsorptionChiller.evaporator.tube.wallCell[4].T
#x70:  oneBedAdsorptionChiller.evaporator.tube.wallCell[5].T
#x71:  oneBedAdsorptionChiller.evaporator.tube.wallCell[6].T
#x72:  oneBedAdsorptionChiller.evaporator.tube.wallCell[7].T
#x73:  oneBedAdsorptionChiller.evaporator.tube.wallCell[8].T
#x74:  oneBedAdsorptionChiller.evaporator.tube.wallCell[9].T
#x75:  oneBedAdsorptionChiller.evaporator.tube.wallCell[10].T
#x76:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[1].T
#x77:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[2].T
#x78:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[3].T
#x79:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[4].T
#x80:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[5].T
#x81:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[6].T
#x82:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[7].T
#x83:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[8].T
#x84:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[9].T
#x85:  oneBedAdsorptionChiller.evaporator.tube.liquidCell[10].T
#x86:  oneBedAdsorptionChiller.evaporator.phaseSeperator.z_i[1]
#x87:  oneBedAdsorptionChiller.evaporator.phaseSeperator.v_m
#x88:  oneBedAdsorptionChiller.evaporator.phaseSeperator.u_m
#x89:  Q_E
#x90:  Q_A
#x91:  Q_C
#x92:  Q_A_input
#x93:  Q_E_SCP_sor
#x94:  Q_E_SCP_sor_ads
#x95:  Q_E_SCP_sor_ads_evp_cond
#x96:  der_x_comp_2_num
#x97:  der_x_comp_2_evap_num
#x98:  der_x_comp_2_cond_num
#x99:  der_x_comp_2_flag_num
#x100:  der_x_comp_2_evap_flag_num
#x101:  der_x_comp_2_cond_flag_num
#
#Found output variables:
#
#y0:  Q_flow_E
#y1:  Q_flow_A
#y2:  Q_flow_C
#y3:  Q_flow_A_input


# %% State variables
#
x0=np.ones(102)

x0[0:10] = T_med        # Wandtemperatur Kondensator
x0[10:20] = T_med       # Fluidtemperatur Kondensator
x0[20] = 0.78           # Gesamter Molanteil Wasser (z_e) Kondensator
x0[21] = 0.0001         # Molares Volumen Kondensator
x0[22] = 4000           # Molare innere Energie Kondensator


x0[23:43] = T_med       # Wandtemperatur Adsorber 1
x0[43:63] = T_med       # Fluidtemperatur Adsorber 1
x0[63] = T_med          # Sorbenstemperatur Adsorber 1
x0[64] = 0.1            # Beladung Wasser Adsorber 1
x0[65] = 0.1            # Beladung Ethanol Adsorber 1

x0[66:76] = T_low       # Wandtemperatur Verdampfer
x0[76:86] = T_low       # Fluidtemperatur Verdampfer
x0[86] = 0.78           # Gesamter Molanteil Wasser (z_e) Verdampfer
x0[87] = 0.0001         # Molares Volumen Verdampfer
x0[88] = 2800           # Molare innere Energie Verdampfer

x0[89:102] = 0           # Energien, Zusammensetzungen
     

xLB=np.ones(102)

xLB[0:10] = T_med-15    # Wandtemperatur Kondensator
xLB[10:20] = T_med-15   # Fluidtemperatur Kondensator
xLB[20] = 0.70          # Gesamter Molanteil Wasser (z_e) Kondensator
xLB[21] = 0.00001       # Molares Volumen Kondensator
xLB[22] = 250           # Molare innere Energie Kondensator

xLB[23:43] = T_med-15   # Wandtemperatur Adsorber 1
xLB[43:63] = T_med-15   # Fluidtemperatur Adsorber 1
xLB[63] = T_med-15      # Sorbenstemperatur Adsorber 1
xLB[64] = 0.001         # Beladung Wasser Adsorber 1
xLB[65] = 0.001         # Beladung Ethanol Adsorber 1

xLB[66:76] = max(T_low-15,274.15)   # Wandtemperatur Verdampfer
xLB[76:86] = max(T_low-15,274.15)   # Fluidtemperatur Verdampfer
xLB[86] = 0.70          # Gesamter Molanteil Wasser (z_e) Verdampfer
xLB[87] = 0.00001       # Molares Volumen Verdampfer
xLB[88] = 150           # Molare innere Energie Verdampfer

xLB[89:102] = -1e20      # Energien, Zusammensetzungen
     

xUB=np.ones(102)

xUB[0:10] = T_med+30    # Wandtemperatur Kondensator
xUB[10:20] = T_med+30   # Fluidtemperatur Kondensator
xUB[20] = 0.95          # Gesamter Molanteil Wasser (z_e) Kondensator
xUB[21] = 0.0005        # Molares Volumen Kondensator
xUB[22] = 8000          # Molare innere Energie Kondensator

xUB[23:43] = T_high+30  # Wandtemperatur Adsorber 1
xUB[43:63] = T_high+30  # Fluidtemperatur Adsorber 1
xUB[63] = T_high+30     # Sorbenstemperatur Adsorber 1
xUB[64] = 0.4           # Beladung Wasser Adsorber 1
xUB[65] = 0.4           # Beladung Ethanol Adsorber 1

xUB[66:76] = T_low+30   # Wandtemperatur Verdampfer
xUB[76:86] = T_low+30   # Fluidtemperatur Verdampfer
xUB[86] = 0.95          # Gesamter Molanteil Wasser (z_e) Verdampfer
xUB[87] = 0.0005        # Molares Volumen Verdampfer
xUB[88] = 8000          # Molare innere Energie Verdampfer

xUB[89:102] = 1e20       # Energien, Zusammensetzungen
     

xScale=np.ones(102)

xScale[0:10] = T_med                # Wandtemperatur Kondensator
xScale[10:20] = T_med               # Fluidtemperatur Kondensator
xScale[20] = 0.85                   # Gesamter Molanteil Wasser (z_e) Kondensator
xScale[21] = 0.0002                 # Molares Volumen Kondensator
xScale[22] = 4000                   # Molare innere Energie Kondensator

xScale[23:43] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[43:63] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[63] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[64] = 0.15                   # Beladung Wasser Adsorber 1
xScale[65] = 0.15                   # Beladung Ethanol Adsorber 1

xScale[66:76] = T_low               # Wandtemperatur Verdampfer
xScale[76:86] = T_low               # Fluidtemperatur Verdampfer
xScale[86] = 0.85                   # Gesamter Molanteil Wasser (z_e) Verdampfer
xScale[87] = 0.00005                # Molares Volumen Verdampfer
xScale[88] = 1000                   # Molare innere Energie Verdampfer

xScale[89:102] = 2e5                 # Energien, Zusammensetzungen
     
 

xFixed=np.zeros(102,dtype=bool)
#xFixed[0:93] = 1
xFixed[89:102] = 1                   # Energien, Zusammensetzungen


# %% Parameters - Not used yet
#
ocp.selectParameters(['COP_min',
                      'x_error',
                      'x_comp2_set',
                      'x_comp2_min',
                      'T_low',
                      'T_med',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond'])

cop_min = 0.1

p0=np.array([cop_min, 0.0001, 0.14 , 0.08375, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pLB=np.array([0, 0, 0, 0, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pUB=np.array([1, 1, 1, 1, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pScale=np.array([0.5, 0.0001, 0.2, 0.2, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])

pFixed=np.zeros(9,dtype=bool)
pFixed[0:9] = 1

#Minimum mole fraction of second component in liquid phases to ensure antifreeze:
#0.023925 @ -2.5 °C | 0.04807 @ -5 °C | 0.0661 @ -7.5 °C | 0.08375 @ -10 °C |
#0.10424 @ -12.5 °C | 0.11363 @ -15 °C | 0.12951 @ -17.5 °C | 0.14354 @ -20 °C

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
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.0500, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2 - Adsorber 1 desorbiert und Adsorber 2 adsorbiert
#
ocp.addStage()

u1 = np.array([T_high])
uScale1 = np.array([T_high])
xFixed1=np.zeros(102,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.0500, uScale=uScale1, stageIndex=1)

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
css=np.zeros([89],dtype=int)
css[0:89]=np.linspace(0,88,num=89,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

# Fixer gesamter Molanteil Ethanol
#
ocp.addConstraint(constr='x99 <= p1', shootingNode='s', stageIndex=0)
ocp.addConstraint(constr='x99 <= p1', shootingNode='s', stageIndex=1)

# Cost function: Maximiere Nutzleistung
#
#ocp.setCostFunction(mval  = '-x89 / *ts', stageIndex=1) # SCP_sor Modelica
ocp.setCostFunction(mval  = '-x89/x92', stageIndex=1) # COP Modelica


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
results=ocp.solve(writeDAT=True, writeCPP=True, compileCPP=True)
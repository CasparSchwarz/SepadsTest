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
T_low = 273.15 + 25
T_med = 273.15 + 85
T_high = 273.15 + 115

DT_pinch = 1

optimize_COP_min = False
cop_min = 0.3

optimize_volumeFlowRates = False
optimize_scales = True
optimize_adsorber = True

optimize_pareto_frontier = False
pareto_cop_min = 0.3000
pareto_cop_max = 0.4000
pareto_cop_max_optimized = 0.4254

costFunction_COP = True
costFunction_COP_ex = False
costFunction_SHP_sor = False
costFunction_SHP_sor_ads = False
costFunction_SHP_sor_ads_evp_cond = False

c_scale = 0.05

name = 'OneBedAdHT_4Phases_SG_Water'


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/'+name+'.fmu')

#Found input variables:
#
#u0:  openEvaporator
#u1:  openCondenser
#u2:  T_input_ads
#u3:  V_input_ads
#
#Found parameters:
#
#p0:  use_LanzerathAdsorber
#p1:  COP_min
#p2:  T_low
#p3:  T_med
#p4:  T_hot
#p5:  V_flow_evp
#p6:  V_flow_ads
#p7:  V_flow_cond
#p8:  scale_cond
#p9:  scale_evap
#p10:  l_tube_wFins
#p11:  n_fin_outer
#p12:  t_fin_outer
#p13:  h_fin_outer
#p14:  adsorberGeometryLanzerath.length_hx
#p15:  rho_bulk
#p16:  d_sorbent
#p17:  alpha
#p18:  alphaA_evp
#p19:  alphaA_cond
#p20:  D_des
#p21:  D_ads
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
#x90:  Q_A_use
#x91:  Q_A_SHP_sor
#x92:  Q_A_SHP_sor_ads
#x93:  Q_A_SHP_sor_ads_evp_cond
#x94:  E_E
#x95:  E_A
#x96:  E_C
#x97:  E_A_input
#x98:  E_A_use
#
#Found output variables:
#
#y0:  Q_flow_E
#y1:  Q_flow_A
#y2:  Q_flow_C
#y3:  Q_flow_A_input
#y4:  Q_flow_A_use
#y5:  E_flow_E
#y6:  E_flow_A
#y7:  E_flow_C
#y8:  E_flow_A_input
#y9:  E_flow_A_use
#y10:  CPUtime
#y11:  EventCounter


# %% State variables
#
x0=np.ones(99)

x0[0:10] = T_low        # Wandtemperatur Kondensator
x0[10:20] = T_low       # Fluidtemperatur Kondensator
x0[20] = T_low          # VLE-Temperatur Kondensator
x0[21] = 150            # VLE-Dichte Kondensator

x0[22:42] = T_med       # Wandtemperatur Adsorber 1
x0[42:62] = T_med       # Fluidtemperatur Adsorber 1
x0[62] = T_med          # Sorbenstemperatur Adsorber 1
x0[63] = 0.05           # Beladung Adsorber 1

x0[64:74] = T_med       # Wandtemperatur Verdampfer
x0[74:84] = T_med       # Fluidtemperatur Verdampfer
x0[84] = T_med          # VLE-Temperatur Verdampfer
x0[85] = 500            # VLE-Dichte Verdampfer

x0[86:99] = 0           # Energien
     

xLB=np.ones(99)

xLB[0:10] = max(T_low-50,274.15)    # Wandtemperatur Kondensator
xLB[10:20] = max(T_low-50,274.15)   # Fluidtemperatur Kondensator
xLB[20] = max(T_low-50,274.15)      # VLE-Temperatur Kondensator
xLB[21] = 25                        # VLE-Dichte Kondensator

xLB[22:42] = max(T_med-50,274.15)   # Wandtemperatur Adsorber 1
xLB[42:62] = max(T_med-50,274.15)   # Fluidtemperatur Adsorber 1
xLB[62] = max(T_med-50,274.15)      # Sorbenstemperatur Adsorber 1
xLB[63] = 0.025                     # Beladung Adsorber 1

xLB[67:74] = max(T_med-50,274.15)   # Wandtemperatur Verdampfer
xLB[74:84] = max(T_med-50,274.15)   # Fluidtemperatur Verdampfer
xLB[84] = max(T_med-50,274.15)      # VLE-Temperatur Verdampfer
xLB[85] = 50                        # VLE-Dichte Verdampfer

xLB[86:99] = -1e20                  # Energien
     

xUB=np.ones(99)

xUB[0:10] = T_low+50    # Wandtemperatur Kondensator
xUB[10:20] = T_low+50   # Fluidtemperatur Kondensator
xUB[20] = T_low+50      # VLE-Temperatur Kondensator
xUB[21] = 800           # VLE-Dichte Kondensator

xUB[22:42] = T_high+50  # Wandtemperatur Adsorber 1
xUB[42:62] = T_high+50  # Fluidtemperatur Adsorber 1
xUB[62] = T_high+50     # Sorbenstemperatur Adsorber 1
xUB[63] = 0.4           # Beladung Adsorber 1

xUB[64:74] = T_med+50   # Wandtemperatur Verdampfer
xUB[74:84] = T_med+50   # Fluidtemperatur Verdampfer
xUB[84] = T_med+50      # VLE-Temperatur Verdampfer
xUB[85] = 950           # VLE-Dichte Verdampfer

xUB[86:99] = 1e20       # Energien
     

xScale=np.ones(99)

xScale[0:10] = T_low                # Wandtemperatur Kondensator
xScale[10:20] = T_low               # Fluidtemperatur Kondensator
xScale[20] = T_low                  # VLE-Temperatur Kondensator
xScale[21] = 300                    # VLE-Dichte Kondensator

xScale[22:42] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[42:62] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[62] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[63] = 0.15                   # Beladung Adsorber 1

xScale[64:74] = T_med               # Wandtemperatur Verdampfer
xScale[74:84] = T_med               # Fluidtemperatur Verdampfer
xScale[84] = T_med                  # VLE-Temperatur Verdampfer
xScale[85] = 500                    # VLE-Dichte Verdampfer

xScale[86:99] = 2e5                 # Energien
      

xFixed=np.zeros(99,dtype=bool)
xFixed[86:99] = 1                   # Energien


# %% Parameters
#
ocp.selectParameters(['use_LanzerathAdsorber',
                      'COP_min',
                      'T_low',
                      'T_med',
                      'T_hot',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond',
                      'scale_cond',
                      'scale_evap',
                      'l_tube_wFins',
                      'n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer',
                      'd_sorbent'])

p0=np.array([1, cop_min, T_low, T_med, T_high, 11.5/60/1000, 10/60/1000, 6.7/60/1000, 1, 1, 0.475, 25, 0.12/1000, 7.5/1000, 0.9/1000])
pLB=np.array([0, cop_min, T_low, T_med, T_high, 1/60/1000, 1/60/1000, 1/60/1000, 0.1, 0.1, 0.475, 25, 0.12/1000, 1/1000, 0.9/1000])
pUB=np.array([1, cop_min, T_low, T_med, T_high, 20/60/1000, 20/60/1000, 20/60/1000, 25, 25, 0.475, 700, 2.5/1000, 25/1000, 0.9/1000])
pScale=np.array([1, cop_min, T_low, T_med, T_high, 11.5/60/1000, 10/60/1000, 6.7/60/1000, 0.25, 0.25, 0.475, 100, 0.25/1000, 5/1000, 0.9/1000])

pFixed=np.zeros(15,dtype=bool)
pFixed[0:15] = 1

# Check kind of optimization problem
#
if optimize_volumeFlowRates:
    pFixed[5] = 0
    pFixed[6] = 0
    pFixed[7] = 0

if optimize_scales:
    pFixed[8] = 0
    pFixed[9] = 0
    
if optimize_adsorber:
    p0[0] = 0
    
    pFixed[11] = 0
    pFixed[12] = 0
    pFixed[13] = 0


# %% Inputs: 
# Inputs sind Verdampferventil, Kondensatorventil, 
#             Adsorbereintrittstemperatur, Adsorbervolumenstrom
#
uLB=np.array([0, 0, T_med, 0])
uUB=np.array([1, 1, T_high, 1])
uFixed=np.ones(4)


# %% Stage 1 - Vordesorption
#
u0 = np.array([1, 0, T_med, 0])
uScale = np.array([1, 0, T_med, 0])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=25,
                   hlbound=5, hubound=2500,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2 - Nutzphase
#
ocp.addStage()

u1 = np.array([1, 0, T_high, 1])
uScale1 = np.array([1, 0, T_high, 1])
xFixed1=np.zeros(99,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=1)


# %% Stage 3 - Vordesorption
#
ocp.addStage()

u2 = np.array([0, 1, T_med, 0])
uScale2 = np.array([0, 1, T_med, 0])
xFixed2=np.zeros(99,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=2)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=2)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=2)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale2, stageIndex=2)

ocp.setTimeHorizon(nmsi=1, hstart=25,
                   hlbound=5, hubound=2500,
                   hscale=500, hFixed=False, stageIndex=2)


# %% Stage 4 - Desorption
#
ocp.addStage()

u3 = np.array([0, 1, T_med, 1])
uScale3 = np.array([0, 1, T_med, 1])
xFixed3=np.zeros(99,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed3,
                     pInit=p0, pFixed=pFixed,
                     uInit=u3, uFixed=uFixed, stageIndex=3)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=3)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=3)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale3, stageIndex=3)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=3)

	   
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

######################
# Cycle steady state #
######################
#
css=np.zeros([86],dtype=int)
css[0:86]=np.linspace(0,85,num=86,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

#####################
# Adsorbergeometrie #
#####################
#
# Sorptionsmittel muss zwischen die Finnen passen
#
if optimize_adsorber:
    ocp.addConstraint(constr='((p10-p11*p12)/(p11-1))>=p14', shootingNode='s', stageIndex=0)

################
# Aufheizphase #
################
#
# Sorbens- und Wand-Temperaturen müssen größer als T_Nutz sein
# --> Nur Aufheizung mit Adsorptionenthalpie: Sehr wichtig !
#
ocp.addConstraint(constr='x41>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=1)  # Letzte Wandzelle
ocp.addConstraint(constr='x62>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=1)  # Letzte Sorbenszelle

#############
# Nutzphase #
#############
#
# Wärmeträger-Temperatur in letzter Wärmeübertragerzelle muss größer als T_Nutz
# sein --> Sollte MUSCOD selbst sehen: Physikalisch anders nicht möglich !
#
#ocp.addConstraint(constr='x61>='+str(T_high), shootingNode='s', stageIndex=2)           # Letzte Fluidzelle

# Pinch, um Phase nicht unendlich lang werden zu lassen (Numerik)
# --> Würde nur bei COP_max auftreten, ist aber nicht notwendig !
#
#ocp.addConstraint(constr='x62>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=2)  # Letzte Sorbenszelle

#################
# Vordesorption #
#################
#
# Sicherstellen, dass sensible Energie für Desorption genutzt wird
# --> Kreiterium analog zur Aufheizphase: Theoretisch nicht notwendig, da
#     MUSCOD das sehen sollte ('Hilfestellung' + minimale Lösungseinschränkung)
#
ocp.addConstraint(constr='x41<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=3)  # Letzte Wandzelle
ocp.addConstraint(constr='x62<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=3)  # Letzte Sorbenszelle

##############
# Desorption #
##############
#
# Pinch um Phase nicht unendlich lang werden zu lassen (Numerik)
# --> Würde nur bei COP_max auftreten, ist aber nicht notwendig !
#
#ocp.addConstraint(constr='x62<='+str(T_med-DT_pinch), shootingNode='e', stageIndex=3)  # Letzte Sorbenszelle

######################
# Mindest-COP/COP_ex #
######################
#
# Mindest-COP, der erreicht werden muss (epsilon-constraint method)
#
if (optimize_COP_min or optimize_pareto_frontier) and costFunction_COP:
    ocp.addConstraint(constr='x90/(x89+x86)>p1', shootingNode='e', stageIndex=3)

# Mindest-COP_ex, der erreicht werden muss (epsilon-constraint method)
#
if (optimize_COP_min or optimize_pareto_frontier) and costFunction_COP_ex:
    ocp.addConstraint(constr='x98/(x97+x94)>p1', shootingNode='e', stageIndex=3)

#################
# Cost function #
#################
#
if costFunction_COP and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = '-x90/(x89+x86)', stageIndex=3)     # COP Modelica
if costFunction_COP_ex and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = '-x98/(x97+x94)', stageIndex=3)     # COP_ex Modelica
if costFunction_SHP_sor:
    ocp.setCostFunction(mval  = '-x91 / *ts', stageIndex=3)         # SHP_sor Modelica
if costFunction_SHP_sor_ads:
    ocp.setCostFunction(mval  = '-x92 / *ts', stageIndex=3)         # SHP_sor_ads Modelica
if costFunction_SHP_sor_ads_evp_cond:
    ocp.setCostFunction(mval  = '-x93 / *ts', stageIndex=3)         # SHP_sor_ads_evp_cond Modelica


#%% Optimisation
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 250
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'

# Correct CPP-file if necessary
#
highestStageIndex = 3
ocp.writeCPP()

if ((optimize_COP_min or optimize_pareto_frontier) and costFunction_COP) or \
    ((optimize_COP_min or optimize_pareto_frontier) and costFunction_COP_ex):    
    with open(name+'.cpp', 'r') as file:
        filedate = file.read()
        
    filedate = \
        filedate.replace('def_mpc('+str(highestStageIndex)+\
                                  ', "e", 0, 0, 0, NULL, rcfcn1);', 
                         '//def_mpc('+str(highestStageIndex)+\
                         ', "e", 0, 0, 0, NULL, rcfcn1);')
    filedate = \
        filedate.replace('def_mpc('+str(highestStageIndex)+\
                                  ', "e", NPR_'+str(highestStageIndex)+\
                                  ', NRD_E_'+str(highestStageIndex)+\
                                  ', NRDE_E_'+str(highestStageIndex)+\
                                  ', rdfcn_E_'+str(highestStageIndex)+\
                                  ', NULL);', 
                         'def_mpc('+str(highestStageIndex)+\
                         ', "e", NPR_'+str(highestStageIndex)+\
                         ', NRD_E_'+str(highestStageIndex)+\
                         ', NRDE_E_'+str(highestStageIndex)+\
                         ', rdfcn_E_'+str(highestStageIndex)+\
                         ', rcfcn1);')
    
    with open(name+'.cpp', 'w') as file:
        file.write(filedate)
    
if not optimize_pareto_frontier:
    # Solve problem
    #
    results=ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
    
    # Calculate phase times
    #
    tau_ph = results.time[1][0]
    tau_use = results.time[3][0] - results.time[1][0]
    tau_predes = results.time[5][0] - results.time[3][0]
    tau_des = results.time[7][0] - results.time[5][0]
    tau = tau_ph + tau_use + tau_predes + tau_des   
        
    # Get volume flow rates
    #
    if optimize_volumeFlowRates:
        V_flow_cond = results.p[2]
        V_flow_ads = results.p[1]
        V_flow_evap = results.p[0]
    else:
        V_flow_cond = p0[7]
        V_flow_ads = p0[6]
        V_flow_evap = p0[5]
    
    # Get scaling
    #
    if optimize_volumeFlowRates and optimize_scales:
        scale_cond = results.p[3]
        scale_evap = results.p[4]
    elif optimize_scales:
        scale_cond = results.p[0]
        scale_evap = results.p[1]        
    else:
        scale_cond = p0[8]
        scale_evap = p0[9]     
    
    # Get adsorber desing
    #
    if optimize_volumeFlowRates and optimize_scales and optimize_adsorber:
        n_fin = results.p[5]
        t_fin = results.p[6]
        h_fin = results.p[7]
    elif optimize_volumeFlowRates and optimize_adsorber:
        n_fin = results.p[3]
        t_fin = results.p[4]
        h_fin = results.p[5]        
    elif optimize_scales and optimize_adsorber:
        n_fin = results.p[2]
        t_fin = results.p[3]
        h_fin = results.p[4]        
    elif optimize_adsorber:
        n_fin = results.p[0]
        t_fin = results.p[1]
        h_fin = results.p[2]        
    else:
        n_fin = p0[11]
        t_fin = p0[12]
        h_fin = p0[13]        
    
    # Print main results
    #
    print('\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
    print('Tiefe Temperatur: ' + str(T_low-273.15) + ' °C.')
    print('Mittlere Temperatur: ' + str(T_med-273.15) + ' °C.')
    print('Hohe Temperatur: ' + str(T_high-273.15) + ' °C.')
        
    print('\nVolumenstrom Kondensator: ' + str(V_flow_cond*60*1000) + ' l/min.')
    print('Volumenstrom Adsorber: ' + str(V_flow_ads*60*1000) + ' l/min.')
    print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
    
    if optimize_adsorber:
        print('\nFinnenanzahl: ' + str(n_fin) + '.')
        print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
        print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
    
    print('\nSkalierung Kondensator: ' + str(scale_cond))
    print('Skalierung Verdampfer: ' + str(scale_evap))
        
    print('\nAufheizzeit: ' + str(tau_ph) + ' s.')
    print('Nutzzeit: ' + str(tau_use) + ' s.')
    print('Vordesorptionszeit: ' + str(tau_predes) + ' s.')
    print('Desorptionszeit: ' + str(tau_des) + ' s.')
    print('Zykluszeit: ' + str(tau) + ' s.')   
    
    print('\nCOP: ' + str(results.sd[-1][90] / (results.sd[-1][89] + results.sd[-1][86])) + ' J/J.')
    print('COP_ex: ' + str(results.sd[-1][98] / (results.sd[-1][97] + results.sd[-1][94])) + ' J/J.')
    print('SHP_sor: ' + str(results.sd[-1][91] / tau) + ' W/kg.')
    print('SHP_sor_ads: ' + str(results.sd[-1][92] / tau) + ' W/kg.')
    print('SHP_sor_ads_evp_cond: ' + str(results.sd[-1][93] / tau) + ' W/kg.')
    print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

else:
    # Data frame to store results
    #
    COP_min = pareto_cop_min
    COP_max = pareto_cop_max
    COP_RANGE = np.arange(COP_min, COP_max, 0.0050)
    COP_RANGE = np.append(COP_RANGE, pareto_cop_max_optimized)
    
    Columns = ['T_low',
               'T_med',
               'T_high',
               'V_flow_cond',
               'V_flow_ads',
               'V_flow_evp',
               'n_fin',
               't_fin',
               'h_fin',
               'scale_cond',
               'scale_evp',
               'tau',
               'tau_ph',
               'tau_use',
               'tau_predes',
               'tau_des',
               'COP_min',
               'COP',
               'COP_ex',
               'SHP_sor',
               'SHP_sor_ads',
               'SHP_sor_ads_evp_cond']
    
    df_results = pd.DataFrame(index=np.arange(COP_RANGE.size), columns=Columns)
    df_results = df_results.fillna(0)
    
    # Optimize Pareto frontier using epsilon-constraint method
    #
    for ind, val in enumerate(COP_RANGE):
        # Optimize AdHT
        #
        if ind == 0:
            ocp.config.pstart[1] = val
            results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
            
        else:
            ocp.loadSettings(resultAsStart="all")
            ocp.config.pstart[1] = val        
            results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=False)
        
        # Calculate phase times
        #
        tau_ph = results.time[1][0]
        tau_use = results.time[3][0] - results.time[1][0]
        tau_predes = results.time[5][0] - results.time[3][0]
        tau_des = results.time[7][0] - results.time[5][0]
        tau = tau_ph + tau_use + tau_predes + tau_des   
        
        # Calculate KPIs
        #
        COP_min = val
        
        COP = results.sd[-1][90] / (results.sd[-1][89] + results.sd[-1][86])
        COP_ex = results.sd[-1][98] / (results.sd[-1][97] + results.sd[-1][94])
        SHP_sor = results.sd[-1][91] / tau
        SHP_sor_ads = results.sd[-1][92] / tau
        SHP_sor_ads_evp_cond = results.sd[-1][93] / tau
            
        # Get volume flow rates
        #
        if optimize_volumeFlowRates:
            V_flow_cond = results.p[2]
            V_flow_ads = results.p[1]
            V_flow_evap = results.p[0]
        else:
            V_flow_cond = p0[7]
            V_flow_ads = p0[6]
            V_flow_evap = p0[5]
        
        # Get scaling
        #
        if optimize_volumeFlowRates and optimize_scales:
            scale_cond = results.p[3]
            scale_evap = results.p[4]
        elif optimize_scales:
            scale_cond = results.p[0]
            scale_evap = results.p[1]        
        else:
            scale_cond = p0[8]
            scale_evap = p0[9]     
        
        # Get adsorber desing
        #
        if optimize_volumeFlowRates and optimize_scales and optimize_adsorber:
            n_fin = results.p[5]
            t_fin = results.p[6]
            h_fin = results.p[7]
        elif optimize_volumeFlowRates and optimize_adsorber:
            n_fin = results.p[3]
            t_fin = results.p[4]
            h_fin = results.p[5]        
        elif optimize_scales and optimize_adsorber:
            n_fin = results.p[2]
            t_fin = results.p[3]
            h_fin = results.p[4]        
        elif optimize_adsorber:
            n_fin = results.p[0]
            t_fin = results.p[1]
            h_fin = results.p[2]        
        else:
            n_fin = p0[11]
            t_fin = p0[12]
            h_fin = p0[13]        
        
        # Stora data in data frame
        #
        df_results.loc[ind, 'T_low'] = T_low
        df_results.loc[ind, 'T_med'] = T_med
        df_results.loc[ind, 'T_high'] = T_high
        df_results.loc[ind, 'V_flow_cond'] = V_flow_cond
        df_results.loc[ind, 'V_flow_ads'] = V_flow_ads
        df_results.loc[ind, 'V_flow_evp'] = V_flow_evap
        df_results.loc[ind, 'n_fin'] = n_fin
        df_results.loc[ind, 't_fin'] = t_fin
        df_results.loc[ind, 'h_fin'] = h_fin
        df_results.loc[ind, 'scale_cond'] = scale_cond
        df_results.loc[ind, 'scale_evp'] = scale_evap
        df_results.loc[ind, 'tau'] = tau
        df_results.loc[ind, 'tau_ph'] = tau_ph
        df_results.loc[ind, 'tau_use'] = tau_use
        df_results.loc[ind, 'tau_predes'] = tau_predes
        df_results.loc[ind, 'tau_des'] = tau_des
        df_results.loc[ind, 'COP_min'] = COP_min
        df_results.loc[ind, 'COP'] = COP
        df_results.loc[ind, 'COP_ex'] = COP_ex
        df_results.loc[ind, 'SHP_sor'] = SHP_sor
        df_results.loc[ind, 'SHP_sor_ads'] = SHP_sor_ads
        df_results.loc[ind, 'SHP_sor_ads_evp_cond'] = SHP_sor_ads_evp_cond
        
        # Save data
        #
        pickle.dump(df_results, open("ParetoFrontier.pkl", "wb"))
        tmp_name = 'ParetoFrontier__' + str(round(val,4)) + '.mat'
        ocp.exportResultToMatlab(tmp_name)
        
        # Print some results
        #
        print('\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
        print('Tiefe Temperatur: ' + str(T_low-273.15) + ' °C.')
        print('Mittlere Temperatur: ' + str(T_med-273.15) + ' °C.')
        print('Hohe Temperatur: ' + str(T_high-273.15) + ' °C.')
            
        print('\nVolumenstrom Kondensator: ' + str(V_flow_cond*60*1000) + ' l/min.')
        print('Volumenstrom Adsorber: ' + str(V_flow_ads*60*1000) + ' l/min.')
        print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
        
        if optimize_adsorber:
            print('\nFinnenanzahl: ' + str(n_fin) + '.')
            print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
            print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
        
        print('\nSkalierung Kondensator: ' + str(scale_cond))
        print('Skalierung Verdampfer: ' + str(scale_evap))
            
        print('\nAufheizzeit: ' + str(tau_ph) + ' s.')
        print('Nutzzeit: ' + str(tau_use) + ' s.')
        print('Vordesorptionszeit: ' + str(tau_predes) + ' s.')
        print('Desorptionszeit: ' + str(tau_des) + ' s.')
        print('Zykluszeit: ' + str(tau) + ' s.')   
        
        print('\nCOP: ' + str(results.sd[-1][90] / (results.sd[-1][89] + results.sd[-1][86])) + ' J/J.')
        print('COP_ex: ' + str(results.sd[-1][98] / (results.sd[-1][97] + results.sd[-1][94])) + ' J/J.')
        print('SHP_sor: ' + str(results.sd[-1][91] / tau) + ' W/kg.')
        print('SHP_sor_ads: ' + str(results.sd[-1][92] / tau) + ' W/kg.')
        print('SHP_sor_ads_evp_cond: ' + str(results.sd[-1][93] / tau) + ' W/kg.')
        print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

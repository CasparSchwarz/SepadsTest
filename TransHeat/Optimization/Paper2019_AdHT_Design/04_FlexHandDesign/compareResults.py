# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import matplotlib.pyplot as plt
import pickle

#%% Load data
#
PF_Modelica = pickle.load(open( "Modelica_PF.pkl", "rb" ) )
IPF_Modelica = pickle.load(open( "Modelica_IPF.pkl", "rb" ) )
PF_TIL = pickle.load(open( "TIL_PF.pkl", "rb" ) )
IPF_TIL = pickle.load(open( "TIL_IPF.pkl", "rb" ) )

#%% Plot data
#
fig, (ax1, ax2) = plt.subplots(2, 1)

ax1.plot(-IPF_Modelica['COP'].values[:-2], 
         -IPF_Modelica['SHP_sor_hx_fl'][:-2].values, 
         'k',
         label='IPF - Modelica')
ax1.plot(-IPF_TIL['COP'].values[:-1], 
         -IPF_TIL['SHP_sor_hx_fl'].values[:-1],
         'b',
         label='IPF - TIL')
ax1.plot(-PF_Modelica['COP'].values[:-3], 
         -PF_Modelica['SHP_sor_hx_fl'].values[:-3],
         c='k',
         ls='-.',
         label='FHP - TIL')
ax1.plot(-PF_TIL['COP'].values[:-1], 
         -PF_TIL['SHP_sor_hx_fl'].values[:-1],
         c='b',
         ls='-.',
         label='FHP - TIL')

ax2.plot(-IPF_Modelica['COP'].values[:-2], 
         1/IPF_Modelica['k_to_C_sor'][:-2].values, 
         'k',
         label='IPF - Modelica')
ax2.plot(-IPF_TIL['COP'].values[:-1], 
         1/IPF_TIL['k_to_C_sor'].values[:-1],
         'b',
         label='IPF - TIL')
ax2.plot(-PF_Modelica['COP'].values[:-3], 
         1/PF_Modelica['k_to_C_sor'].values[:-3],
         c='k',
         ls='-.',
         label='FHP - TIL')
ax2.plot(-PF_TIL['COP'].values[:-1], 
         1/PF_TIL['k_to_C_sor'].values[:-1],
         c='b',
         ls='-.',
         label='FHP - TIL')

ax1.set_xlabel('COP')
ax1.set_ylabel('SHP_all')
ax1.legend()

ax2.set_xlabel('COP')
ax2.set_ylabel('tau_hx')
ax2.legend()

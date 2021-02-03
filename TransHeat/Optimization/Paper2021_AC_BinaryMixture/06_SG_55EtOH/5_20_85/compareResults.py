# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import pickle


#%% Functions
#
def fill_dataframe(DF, DATA):
    # Iterate through list and write values to data frame
    #
    index = 0
    
    for _, val in enumerate(DATA):
        for _, res in enumerate(val):
            
            DF.loc[index, 'COP'] = res[0][0]
            DF.loc[index, 'SCP_sor'] = res[0][1]
            
            index += 1
            
    return DF
        

def pareto_frontier(x_p, y_p, max_x=True, max_y=True):
    """
    pareto_frontier
    ===============

    Function that calculates the pareto frontier of 2D data points.

    Parameters
    ----------
    x_p: list-like
        List containing x data points
    x_p: list-like
        List containing y data points
    max_x: boolean
        Boolean indicating if maximum x data points are required
    max_y: boolean
        Boolean indicating if maximum y data points are required

    Results
    -------
    p_front_x: list-like
        List containing x data points of pareto frontier
    p_front_y: list-like
        List containing y data points of pareto frontier

    """

    # Create sorted list containing data points
    #
    d_list = sorted([[x_p[i], y_p[i]] for i in range(len(x_p))], reverse=max_x)
    p_front = [d_list[0]]

    # Check if fruther y data points are bigger or smaller than last one
    #
    for pair in d_list[1:]:
        if max_y:
            if pair[1] >= p_front[-1][1]:
                p_front.append(pair)
        else:
            if pair[1] <= p_front[-1][1]:
                p_front.append(pair)

    # Save pareto data points
    #
    p_front_x = [pair[0] for pair in p_front]
    p_front_y = [pair[1] for pair in p_front]

    return p_front_x, p_front_y


#%% Load data
#
PF_10_20_85_100_600 = pickle.load(open( "COP_SCP_100_600.pkl", "rb" ) )
PF_10_20_85_605_1100 = pickle.load(open( "COP_SCP_605_1100.pkl", "rb" ) )
PF_10_20_85_1105_1600 = pickle.load(open( "COP_SCP_1105_1600.pkl", "rb" ) )
PF_10_20_85_1605_2100 = pickle.load(open( "COP_SCP_1605_2100.pkl", "rb" ) )


#%% Combine data
#
NO_ENTRIES = len(PF_10_20_85_100_600) + len(PF_10_20_85_605_1100) + \
             len(PF_10_20_85_1105_1600) + len(PF_10_20_85_1605_2100)
             
DF= pd.DataFrame(np.nan, 
                 index=[val for val in range(0, NO_ENTRIES, 1)],
                 columns=['COP', 'SCP_sor'])

DF = fill_dataframe(DF,
                    [PF_10_20_85_100_600,
                     PF_10_20_85_605_1100,
                     PF_10_20_85_1105_1600,
                     PF_10_20_85_1605_2100])

PF = pareto_frontier(DF['COP'].values, DF['SCP_sor'].values)

    
#%% Plot data
#
fig, (ax1) = plt.subplots(1, 1)

ax1.plot(PF[0], 
         PF[1], 
         'k',
         label='5/20/85 - H2O&EtOH - 25-mol%')

ax1.set_xlabel('COP')
ax1.set_ylabel('SCP_all')
ax1.legend()
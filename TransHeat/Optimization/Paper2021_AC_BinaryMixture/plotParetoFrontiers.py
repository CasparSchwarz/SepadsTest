# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import matplotlib
import matplotlib.pyplot as plt
from matplotlib import rc
import numpy as np
import pandas as pd
import pickle


#%% Functions
#
# RWTH colors
#
def set_rwth_color(name, brightness=100):
    """
    set_color
    =========

    Return color according to RWTH Aachen University corporate design.

    Parameters
    ----------
    name: string
        String indicating name of color
    brightness: float
        Brightness of color, i.e. 10, 25, 50, 75, 100 %

    Results
    -------
    color: string
        Hex-code of color

    """

    if name == 'blue':
        if brightness == 100:
            return '#00549F'
        elif brightness == 75:
            return '#407FB7'
        elif brightness == 50:
            return '#8EBAE5'
        elif brightness == 25:
            return '#C7DDF2'
        else:
            return '#E8F1FA'

    elif name == 'black':
        if brightness == 100:
            return '#000000'
        elif brightness == 75:
            return '#646567'
        elif brightness == 50:
            return '#9C9E9F'
        elif brightness == 25:
            return '#CFD1D2'
        else:
            return '#ECEDED'

    elif name == 'magenta':
        if brightness == 100:
            return '#E30066'
        elif brightness == 75:
            return '#E96088'
        elif brightness == 50:
            return '#F19EB1'
        elif brightness == 25:
            return '#F9D2DA'
        else:
            return '#FDEEF0'

    elif name == 'yellow':
        if brightness == 100:
            return '#FFED00'
        elif brightness == 75:
            return '#FFF055'
        elif brightness == 50:
            return '#FFF59B'
        elif brightness == 25:
            return '#FFFAD1'
        else:
            return '#FFFDEE'

    elif name == 'petrol':
        if brightness == 100:
            return '#006165'
        elif brightness == 75:
            return '#2D7F83'
        elif brightness == 50:
            return '#7DA4A7'
        elif brightness == 25:
            return '#BFD0D1'
        else:
            return '#E6ECEC'

    elif name == 'cyan':
        if brightness == 100:
            return '#0098A1'
        elif brightness == 75:
            return '#00B1B7'
        elif brightness == 50:
            return '#89CCCF'
        elif brightness == 25:
            return '#CAE7E7'
        else:
            return '#EBF6F6'

    elif name == 'green':
        if brightness == 100:
            return '#57AB27'
        elif brightness == 75:
            return '#8DC060'
        elif brightness == 50:
            return '#B8D698'
        elif brightness == 25:
            return '#DDEBCE'
        else:
            return '#F2F7EC'

    elif name == 'maygreen':
        if brightness == 100:
            return '#BDCD00'
        elif brightness == 75:
            return '#D0D95C'
        elif brightness == 50:
            return '#E0E69A'
        elif brightness == 25:
            return '#F0F3D0'
        else:
            return '#F9FAED'

    elif name == 'orange':
        if brightness == 100:
            return '#F6A800'
        elif brightness == 75:
            return '#FABE50'
        elif brightness == 50:
            return '#FDD48F'
        elif brightness == 25:
            return '#FEEAC9'
        else:
            return '#FFF7EA'

    elif name == 'red':
        if brightness == 100:
            return '#CC071E'
        elif brightness == 75:
            return '#D85C41'
        elif brightness == 50:
            return '#E69679'
        elif brightness == 25:
            return '#F3CDBB'
        else:
            return '#FAEBE3'

    elif name == 'bordeaux':
        if brightness == 100:
            return '#A11035'
        elif brightness == 75:
            return '#B65256'
        elif brightness == 50:
            return '#CD8B87'
        elif brightness == 25:
            return '#E5C5C0'
        else:
            return '#F5E8E5'

    elif name == 'purple':
        if brightness == 100:
            return '#612158'
        elif brightness == 75:
            return '#834E75'
        elif brightness == 50:
            return '#A8859E'
        elif brightness == 25:
            return '#D2C0CD'
        else:
            return '#EDE5EA'

    elif name == 'lilac':
        if brightness == 100:
            return '#7A6FAC'
        elif brightness == 75:
            return '#9B91C1'
        elif brightness == 50:
            return '#BCB5D7'
        elif brightness == 25:
            return '#DEDAEB'
        else:
            return '#F2F0F7'

    else:
        print('Color not known. Use black instead.')
        return '#000000'

# Data frame with COPs and SCPs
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

# Pareto Frontier
#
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

# List with pareto frontier
#
def list_pareto_frontier(DATA_LIST):
    DF = pd.DataFrame(np.nan,
                      index=[val for val in range(0,
                                                  sum(np.array([len(item) for item in DATA_LIST])),
                                                  1)],
                      columns=['COP', 'SCP_sor'])

    DF = fill_dataframe(DF, DATA_LIST)

    return pareto_frontier(DF['COP'].values, DF['SCP_sor'].values)


#%% Load data
#
H2O__5_20_85 = [pickle.load(open("01_SG_H2O\\Python\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\5_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\5_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\5_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]

H2O__10_20_85 = [pickle.load(open("01_SG_H2O\\Python\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                pickle.load(open("01_SG_H2O\\Python\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


EtOH__5_20_85 = [pickle.load(open("02_SG_EtOH\\Python\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                 pickle.load(open("02_SG_EtOH\\Python\\5_20_85\\COP_SCP_605_1100.pkl", "rb" ))]

EtOH__10_20_85 = [pickle.load(open("02_SG_EtOH\\Python\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                 pickle.load(open("02_SG_EtOH\\Python\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                 pickle.load(open("02_SG_EtOH\\Python\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                 pickle.load(open("02_SG_EtOH\\Python\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


H2O_10EtOH__5_20_85 = [pickle.load(open("03_SG_10EtOH\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                       pickle.load(open("03_SG_10EtOH\\5_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                       pickle.load(open("03_SG_10EtOH\\5_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                       pickle.load(open("03_SG_10EtOH\\5_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]

H2O_10EtOH__10_20_85 = [pickle.load(open("03_SG_10EtOH\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                        pickle.load(open("03_SG_10EtOH\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                        pickle.load(open("03_SG_10EtOH\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                        pickle.load(open("03_SG_10EtOH\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


H2O_25EtOH__5_20_85 = [pickle.load(open("04_SG_25EtOH\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                       pickle.load(open("04_SG_25EtOH\\5_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                       pickle.load(open("04_SG_25EtOH\\5_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                       pickle.load(open("04_SG_25EtOH\\5_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]

H2O_25EtOH__10_20_85 = [pickle.load(open("04_SG_25EtOH\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                        pickle.load(open("04_SG_25EtOH\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                        pickle.load(open("04_SG_25EtOH\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                        pickle.load(open("04_SG_25EtOH\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


H2O_40EtOH__5_20_85 = [pickle.load(open("05_SG_40EtOH\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                       pickle.load(open("05_SG_40EtOH\\5_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                       pickle.load(open("05_SG_40EtOH\\5_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                       pickle.load(open("05_SG_40EtOH\\5_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]

H2O_40EtOH__10_20_85 = [pickle.load(open("05_SG_40EtOH\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                        pickle.load(open("05_SG_40EtOH\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                        pickle.load(open("05_SG_40EtOH\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                        pickle.load(open("05_SG_40EtOH\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


H2O_55EtOH__5_20_85 = [pickle.load(open("06_SG_55EtOH\\5_20_85\\COP_SCP_100_600.pkl", "rb" )),
                       pickle.load(open("06_SG_55EtOH\\5_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                       pickle.load(open("06_SG_55EtOH\\5_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                       pickle.load(open("06_SG_55EtOH\\5_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]

H2O_55EtOH__10_20_85 = [pickle.load(open("06_SG_55EtOH\\10_20_85\\COP_SCP_100_600.pkl", "rb" )),
                        pickle.load(open("06_SG_55EtOH\\10_20_85\\COP_SCP_605_1100.pkl", "rb" )),
                        pickle.load(open("06_SG_55EtOH\\10_20_85\\COP_SCP_1105_1600.pkl", "rb" )),
                        pickle.load(open("06_SG_55EtOH\\10_20_85\\COP_SCP_1605_2100.pkl", "rb" ))]


#%% Combine data
#
PF__H2O__5_20_85 = list_pareto_frontier(H2O__5_20_85)
PF__EtOH__5_20_85 = list_pareto_frontier(EtOH__5_20_85)
PF__10EtOH__5_20_85 = list_pareto_frontier(H2O_10EtOH__5_20_85)
PF__25EtOH__5_20_85 = list_pareto_frontier(H2O_25EtOH__5_20_85)
PF__40EtOH__5_20_85 = list_pareto_frontier(H2O_40EtOH__5_20_85)
PF__45EtOH__5_20_85 = list_pareto_frontier(H2O_55EtOH__5_20_85)

PF__H2O__10_20_85 = list_pareto_frontier(H2O__10_20_85)
PF__EtOH__10_20_85 = list_pareto_frontier(EtOH__10_20_85)
PF__10EtOH__10_20_85 = list_pareto_frontier(H2O_10EtOH__10_20_85)
PF__25EtOH__10_20_85 = list_pareto_frontier(H2O_25EtOH__10_20_85)
PF__40EtOH__10_20_85 = list_pareto_frontier(H2O_40EtOH__10_20_85)
PF__55EtOH__10_20_85 = list_pareto_frontier(H2O_55EtOH__10_20_85)


#%% Plot data
#
fig, (ax1, ax2) = plt.subplots(1, 2, sharey=True, figsize=(15/2.54, 15/2.54))

# Plot data
#
ax1.plot(PF__H2O__10_20_85[0],
         PF__H2O__10_20_85[1],
         c=set_rwth_color('blue'),
         ls='-',
         label='H2O')

ax1.plot(PF__EtOH__10_20_85[0],
         PF__EtOH__10_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')

ax1.plot(PF__10EtOH__10_20_85[0],
         PF__10EtOH__10_20_85[1],
         c=set_rwth_color('green'),
         ls='--',
         label='H2O & 10-mol% EtOH')

ax1.plot(PF__25EtOH__10_20_85[0],
         PF__25EtOH__10_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

ax1.plot(PF__40EtOH__10_20_85[0],
         PF__40EtOH__10_20_85[1],
         c=set_rwth_color('black'),
         ls='-',
         label='H2O & 40-mol% EtOH')

ax1.plot(PF__55EtOH__10_20_85[0],
         PF__55EtOH__10_20_85[1],
         c=set_rwth_color('yellow'),
         ls='--',
         label='H2O & 55-mol% EtOH')


ax2.plot(PF__H2O__5_20_85[0],
         PF__H2O__5_20_85[1],
         c=set_rwth_color('blue'),
         ls='-',
         label='H2O')

ax2.plot(PF__EtOH__5_20_85[0],
         PF__EtOH__5_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')

ax2.plot(PF__10EtOH__5_20_85[0],
         PF__10EtOH__5_20_85[1],
         c=set_rwth_color('green'),
         ls='--',
         label='H2O & 10-mol% EtOH')

ax2.plot(PF__25EtOH__5_20_85[0],
         PF__25EtOH__5_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

ax2.plot(PF__40EtOH__5_20_85[0],
         PF__40EtOH__5_20_85[1],
         c=set_rwth_color('black'),
         ls='-',
         label='H2O & 40-mol% EtOH')

ax2.plot(PF__55EtOH__10_20_85[0],
         PF__55EtOH__10_20_85[1],
         c=set_rwth_color('yellow'),
         ls='--',
         label='H2O & 55-mol% EtOH')

# Plot setup
#
ax1.spines['top'].set_visible(False)
ax1.spines['right'].set_visible(False)
ax1.spines['left'].set_linewidth(0.5)
ax1.spines['bottom'].set_linewidth(0.5)
ax1.set_xlim(0, 0.7)
ax1.set_ylim(0, 375)
ax1.xaxis.set_tick_params(width=0.5)
ax1.yaxis.set_tick_params(width=0.5)

ax1.set_xlabel(r'COP / W W$^{-1} \longrightarrow$')
ax1.set_ylabel(r'SCP / W kg$^{-1} \longrightarrow$')
#ax1.legend(bbox_to_anchor=(0.05,0.25), loc='lower left',
#           labelspacing  = 0.05,
#           frameon=False)

ax2.spines['top'].set_visible(False)
ax2.spines['right'].set_visible(False)
ax2.spines['left'].set_linewidth(0.5)
ax2.spines['bottom'].set_linewidth(0.5)
ax2.set_xlim(0, 0.7)
ax2.set_ylim(0, 375)
ax2.xaxis.set_tick_params(width=0.5)
ax2.yaxis.set_tick_params(width=0.5)

ax2.set_xlabel(r'COP / W W$^{-1} \longrightarrow$')
ax2.legend(bbox_to_anchor=(0.05,0.75), loc='lower left',
           labelspacing  = 0.05,
           frameon=False)

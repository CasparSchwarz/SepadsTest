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


#%% Load data
#
H2O__5_20_85 = pickle.load(open("01_SG_H2O\\Python\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O__10_20_85 = pickle.load(open("01_SG_H2O\\Python\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


EtOH__M5_20_85 = pickle.load(open("02_SG_EtOH\\Python\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
EtOH__0_20_85 = pickle.load(open("02_SG_EtOH\\Python\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
EtOH__5_20_85 = pickle.load(open("02_SG_EtOH\\Python\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
EtOH__10_20_85 = pickle.load(open("02_SG_EtOH\\Python\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


H2O_5EtOH__M5_20_85 = pickle.load(open("07_SG_5EtOH\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_5EtOH__0_20_85 = pickle.load(open("07_SG_5EtOH\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_5EtOH__5_20_85 = pickle.load(open("07_SG_5EtOH\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_5EtOH__10_20_85 = pickle.load(open("07_SG_5EtOH\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


H2O_10EtOH__M5_20_85 = pickle.load(open("03_SG_10EtOH\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_10EtOH__0_20_85 = pickle.load(open("03_SG_10EtOH\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_10EtOH__5_20_85 = pickle.load(open("03_SG_10EtOH\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_10EtOH__10_20_85 = pickle.load(open("03_SG_10EtOH\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


H2O_15EtOH__M5_20_85 = pickle.load(open("05_SG_15EtOH\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_15EtOH__0_20_85 = pickle.load(open("05_SG_15EtOH\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_15EtOH__5_20_85 = pickle.load(open("05_SG_15EtOH\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_15EtOH__10_20_85 = pickle.load(open("05_SG_15EtOH\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


H2O_20EtOH__M5_20_85 = pickle.load(open("06_SG_20EtOH\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_20EtOH__0_20_85 = pickle.load(open("06_SG_20EtOH\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_20EtOH__5_20_85 = pickle.load(open("06_SG_20EtOH\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_20EtOH__10_20_85 = pickle.load(open("06_SG_20EtOH\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


H2O_25EtOH__10_20_85 = pickle.load(open("04_SG_25EtOH\\10_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_25EtOH__5_20_85 = pickle.load(open("04_SG_25EtOH\\5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_25EtOH__0_20_85 = pickle.load(open("04_SG_25EtOH\\0_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))
H2O_25EtOH__M5_20_85 = pickle.load(open("04_SG_25EtOH\\M5_20_85_SAA_1_SC1_1_SC2_1\\DataFrame_CSS.pkl", "rb" ))


#%% Combine data
#
PF__EtOH__M5_20_85 = pareto_frontier(EtOH__M5_20_85['COP'].values, EtOH__M5_20_85['SCP_sor'].values)
PF__5EtOH__M5_20_85 = pareto_frontier(H2O_5EtOH__M5_20_85['COP'].values, H2O_5EtOH__M5_20_85['SCP_sor'].values)
PF__10EtOH__M5_20_85 = pareto_frontier(H2O_10EtOH__M5_20_85['COP'].values, H2O_10EtOH__M5_20_85['SCP_sor'].values)
PF__15EtOH__M5_20_85 = pareto_frontier(H2O_15EtOH__M5_20_85['COP'].values, H2O_15EtOH__M5_20_85['SCP_sor'].values)
PF__20EtOH__M5_20_85 = pareto_frontier(H2O_20EtOH__M5_20_85['COP'].values, H2O_20EtOH__M5_20_85['SCP_sor'].values)
PF__25EtOH__M5_20_85 = pareto_frontier(H2O_25EtOH__M5_20_85['COP'].values, H2O_25EtOH__M5_20_85['SCP_sor'].values)

PF__EtOH__0_20_85 = pareto_frontier(EtOH__0_20_85['COP'].values, EtOH__0_20_85['SCP_sor'].values)
PF__5EtOH__0_20_85 = pareto_frontier(H2O_5EtOH__0_20_85['COP'].values, H2O_5EtOH__0_20_85['SCP_sor'].values)
PF__10EtOH__0_20_85 = pareto_frontier(H2O_10EtOH__0_20_85['COP'].values, H2O_10EtOH__0_20_85['SCP_sor'].values)
PF__15EtOH__0_20_85 = pareto_frontier(H2O_15EtOH__0_20_85['COP'].values, H2O_15EtOH__0_20_85['SCP_sor'].values)
PF__20EtOH__0_20_85 = pareto_frontier(H2O_20EtOH__0_20_85['COP'].values, H2O_20EtOH__0_20_85['SCP_sor'].values)
PF__25EtOH__0_20_85 = pareto_frontier(H2O_25EtOH__0_20_85['COP'].values, H2O_25EtOH__0_20_85['SCP_sor'].values)

PF__H2O__5_20_85 = pareto_frontier(H2O__5_20_85['COP'].values, H2O__5_20_85['SCP_sor'].values)
PF__EtOH__5_20_85 = pareto_frontier(EtOH__5_20_85['COP'].values, EtOH__5_20_85['SCP_sor'].values)
PF__5EtOH__5_20_85 = pareto_frontier(H2O_5EtOH__5_20_85['COP'].values, H2O_5EtOH__5_20_85['SCP_sor'].values)
PF__10EtOH__5_20_85 = pareto_frontier(H2O_10EtOH__5_20_85['COP'].values, H2O_10EtOH__5_20_85['SCP_sor'].values)
PF__15EtOH__5_20_85 = pareto_frontier(H2O_15EtOH__5_20_85['COP'].values, H2O_15EtOH__5_20_85['SCP_sor'].values)
PF__20EtOH__5_20_85 = pareto_frontier(H2O_20EtOH__5_20_85['COP'].values, H2O_20EtOH__5_20_85['SCP_sor'].values)
PF__25EtOH__5_20_85 = pareto_frontier(H2O_25EtOH__5_20_85['COP'].values, H2O_25EtOH__5_20_85['SCP_sor'].values)

PF__H2O__10_20_85 = pareto_frontier(H2O__10_20_85['COP'].values, H2O__10_20_85['SCP_sor'].values)
PF__EtOH__10_20_85 = pareto_frontier(EtOH__10_20_85['COP'].values, EtOH__10_20_85['SCP_sor'].values)
PF__5EtOH__10_20_85 = pareto_frontier(H2O_5EtOH__10_20_85['COP'].values, H2O_5EtOH__10_20_85['SCP_sor'].values)
PF__10EtOH__10_20_85 = pareto_frontier(H2O_10EtOH__10_20_85['COP'].values, H2O_10EtOH__10_20_85['SCP_sor'].values)
PF__15EtOH__10_20_85 = pareto_frontier(H2O_15EtOH__10_20_85['COP'].values, H2O_15EtOH__10_20_85['SCP_sor'].values)
PF__20EtOH__10_20_85 = pareto_frontier(H2O_20EtOH__10_20_85['COP'].values, H2O_20EtOH__10_20_85['SCP_sor'].values)
PF__25EtOH__10_20_85 = pareto_frontier(H2O_25EtOH__10_20_85['COP'].values, H2O_25EtOH__10_20_85['SCP_sor'].values)


#%% Plot data
#
fig, ((ax1, ax2), (ax3, ax4)) = plt.subplots(2, 2, sharex=True, sharey=True, figsize=(25/2.54, 30/2.54))

# Plot data
#
ax1.text(0.025,350,'10 | 20 | 85 °C')

ax1.plot(PF__H2O__10_20_85[0],
         PF__H2O__10_20_85[1],
         c=set_rwth_color('blue'),
         ls='-',
         label='H2O')

ax1.plot(PF__5EtOH__10_20_85[0],
         PF__5EtOH__10_20_85[1],
         c=set_rwth_color('orange'),
         ls='--',
         label='H2O & 5-mol% EtOH')

ax1.plot(PF__10EtOH__10_20_85[0],
         PF__10EtOH__10_20_85[1],
         c=set_rwth_color('green'),
         ls='--',
         label='H2O & 10-mol% EtOH')

ax1.plot(PF__15EtOH__10_20_85[0],
         PF__15EtOH__10_20_85[1],
         c=set_rwth_color('black'),
         ls='-.',
         label='H2O & 15-mol% EtOH')

ax1.plot(PF__20EtOH__10_20_85[0],
         PF__20EtOH__10_20_85[1],
         c=set_rwth_color('yellow'),
         ls='-',
         label='H2O & 20-mol% EtOH')


ax1.plot(PF__25EtOH__10_20_85[0],
         PF__25EtOH__10_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

#ax1.plot(PF__85EtOH__10_20_85[0],
#         PF__85EtOH__10_20_85[1],
#         c=set_rwth_color('maygreen'),
#         ls=':',
#         label='H2O & 85-mol% EtOH')
#
ax1.plot(PF__EtOH__10_20_85[0],
         PF__EtOH__10_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')


ax2.text(0.025,350,'5 | 20 | 85 °C')

ax2.plot(PF__H2O__5_20_85[0],
         PF__H2O__5_20_85[1],
         c=set_rwth_color('blue'),
         ls='-',
         label='H2O')

ax2.plot(PF__5EtOH__5_20_85[0],
         PF__5EtOH__5_20_85[1],
         c=set_rwth_color('orange'),
         ls='--',
         label='H2O & 5-mol% EtOH')

ax2.plot(PF__10EtOH__5_20_85[0],
         PF__10EtOH__5_20_85[1],
         c=set_rwth_color('green'),
         ls='--',
         label='H2O & 10-mol% EtOH')

ax2.plot(PF__15EtOH__5_20_85[0],
         PF__15EtOH__5_20_85[1],
         c=set_rwth_color('black'),
         ls='-.',
         label='H2O & 15-mol% EtOH')

ax2.plot(PF__20EtOH__5_20_85[0],
         PF__20EtOH__5_20_85[1],
         c=set_rwth_color('yellow'),
         ls='-',
         label='H2O & 20-mol% EtOH')

ax2.plot(PF__25EtOH__5_20_85[0],
         PF__25EtOH__5_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

ax2.plot(PF__EtOH__5_20_85[0],
         PF__EtOH__5_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')


ax3.text(0.025,350,'0 | 20 | 85 °C')

ax3.plot(PF__5EtOH__0_20_85[0],
         PF__5EtOH__0_20_85[1],
         c=set_rwth_color('orange'),
         marker="X",
         markersize=5,
         markeredgecolor=set_rwth_color('red'),
         markevery=10,
         ls='--',
         label='H2O & 5-mol% EtOH')

ax3.plot(PF__10EtOH__0_20_85[0],
         PF__10EtOH__0_20_85[1],
         c=set_rwth_color('green'),
         ls='--',
         label='H2O & 10-mol% EtOH')

ax3.plot(PF__15EtOH__0_20_85[0],
         PF__15EtOH__0_20_85[1],
         c=set_rwth_color('black'),
         ls='-.',
         label='H2O & 15-mol% EtOH')

ax3.plot(PF__20EtOH__0_20_85[0],
         PF__20EtOH__0_20_85[1],
         c=set_rwth_color('yellow'),
         ls='-',
         label='H2O & 20-mol% EtOH')

ax3.plot(PF__25EtOH__0_20_85[0],
         PF__25EtOH__0_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

ax3.plot(PF__EtOH__0_20_85[0],
         PF__EtOH__0_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')


ax4.text(0.025,350,'-5 | 20 | 85 °C')

ax4.plot(PF__5EtOH__M5_20_85[0],
         PF__5EtOH__M5_20_85[1],
         c=set_rwth_color('orange'),
         marker="X",
         markersize=5,
         markeredgecolor=set_rwth_color('red'),
         markevery=10,
         ls='--',
         label='H2O & 5-mol% EtOH')

ax4.plot(PF__10EtOH__M5_20_85[0],
         PF__10EtOH__M5_20_85[1],
         c=set_rwth_color('green'),
         marker="X",
         markersize=5,
         markeredgecolor=set_rwth_color('red'),
         markevery=10,
         ls='--',
         label='H2O & 10-mol% EtOH')

ax4.plot(PF__15EtOH__M5_20_85[0],
         PF__15EtOH__M5_20_85[1],
         c=set_rwth_color('black'),
         ls='-.',
         label='H2O & 15-mol% EtOH')

ax4.plot(PF__20EtOH__M5_20_85[0],
         PF__20EtOH__M5_20_85[1],
         c=set_rwth_color('yellow'),
         ls='-',
         label='H2O & 20-mol% EtOH')

ax4.plot(PF__25EtOH__M5_20_85[0],
         PF__25EtOH__M5_20_85[1],
         c=set_rwth_color('purple'),
         ls=':',
         label='H2O & 25-mol% EtOH')

ax4.plot(PF__EtOH__M5_20_85[0],
         PF__EtOH__M5_20_85[1],
         c=set_rwth_color('red'),
         ls='-.',
         label='EtOH')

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

ax1.set_ylabel(r'SCP / W kg$^{-1} \longrightarrow$')
ax1.legend(loc='lower right',
           labelspacing  = 0.05,
           frameon=False)

ax2.spines['top'].set_visible(False)
ax2.spines['right'].set_visible(False)
ax2.spines['left'].set_linewidth(0.5)
ax2.spines['bottom'].set_linewidth(0.5)
ax2.set_xlim(0, 0.7)
ax2.set_ylim(0, 375)
ax2.xaxis.set_tick_params(width=0.5)
ax2.yaxis.set_tick_params(width=0.5)

ax2.legend(loc='best',
           labelspacing  = 0.05,
           frameon=False)
ax3.spines['top'].set_visible(False)
ax3.spines['right'].set_visible(False)
ax3.spines['left'].set_linewidth(0.5)
ax3.spines['bottom'].set_linewidth(0.5)
ax3.set_xlim(0, 0.7)
ax3.set_ylim(0, 375)
ax3.xaxis.set_tick_params(width=0.5)
ax3.yaxis.set_tick_params(width=0.5)

ax3.set_xlabel(r'COP / W W$^{-1} \longrightarrow$')
ax3.set_ylabel(r'SCP / W kg$^{-1} \longrightarrow$')
ax3.legend(loc='best',
           labelspacing  = 0.05,
           frameon=False)

ax4.spines['top'].set_visible(False)
ax4.spines['right'].set_visible(False)
ax4.spines['left'].set_linewidth(0.5)
ax4.spines['bottom'].set_linewidth(0.5)
ax4.set_xlim(0, 0.7)
ax4.set_ylim(0, 375)
ax4.xaxis.set_tick_params(width=0.5)
ax4.yaxis.set_tick_params(width=0.5)

ax4.set_xlabel(r'COP / W W$^{-1} \longrightarrow$')
ax4.legend(loc='best',
           labelspacing  = 0.05,
           frameon=False)

# Tight layout
#
fontdict = {'family': 'Arial',
            'size': 10}
matplotlib.rc('font', **fontdict)

fig.align_ylabels()
fig.tight_layout()

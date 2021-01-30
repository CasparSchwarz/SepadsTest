# -*- coding: utf-8 -*-
"""
Created on Sat Jan 30 13:19:55 2021

@author: Mirko
"""

# %% Import relevant libraries
#
import matplotlib
import matplotlib.pyplot as plt
from matplotlib import rc
import numpy as np
import pandas as pd


# %% Definition of functions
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

# Isotherms
#
def pureComponentToth(p, T, c):
    # Calculate temperature dependent parameters
    #
    c1 = c[0] * (c[1] * np.exp(c[2] * (1 - c[3]/T))) * (c[4] * np.exp(c[5]/T))
    c2 = c[4] * np.exp(c[5]/T)
    c3 = c[6] + c[7] * (1 - c[3]/T)

    # Calculate loading
    #
    return (c1*p) / ((1 + (c2*p) ** c3) ** (1/c3))


# %% Parametrization and raw data
#
C_WASSER = [0.018015,
            22.54842241457792,
            -3.279692381400645,
            274,
            4.030856793652395e-11,
            5028.074785958699,
            1,
            7.212267157959195]

C_ETHANOL = [0.046068,
             13.9321418,
             0.107163327,
             274,
             9.99908103e-6,
             6521.87167,
             0.101370042,
             7.63194185e-7]

RAW_WASSER = pd.read_excel(open('Rohdaten_Silikagel_H2O_EtOH_Python.xlsx', 'rb'),
                           sheet_name='Wasser')

RAW_ETHANOL = pd.read_excel(open('Rohdaten_Silikagel_H2O_EtOH_Python.xlsx', 'rb'),
                            sheet_name='Ethanol')

# %% Plot data
#
fig, (ax0, ax1) = plt.subplots(ncols=2,
                               sharey=True,
                               figsize=(15/2.54, 12/2.54))

# Water
#
ax0.scatter(RAW_WASSER['p_Wasser'].values[:46]/100, RAW_WASSER['x_Wasser'].values[:46],
            marker='X', c=set_rwth_color('blue'), label='60 °C, Messung')
ax0.scatter(RAW_WASSER['p_Wasser'].values[46:]/100, RAW_WASSER['x_Wasser'].values[46:],
            marker='o', c=set_rwth_color('red'), label='70 °C, Messung')


p_tmp = np.array([val for val in range(int(round(min(RAW_WASSER['p_Wasser'].values[:46]))),
                                       int(round(max(RAW_WASSER['p_Wasser'].values[:46]))),
                                       100)])
x_tmp = np.array([pureComponentToth(val, 333.15, C_WASSER) for _, val in enumerate(p_tmp)])
ax0.plot(p_tmp/100, x_tmp,
         c=set_rwth_color('blue'), linewidth=2.5, label='60 °C, Toth')


p_tmp = np.array([val for val in range(int(round(min(RAW_WASSER['p_Wasser'].values[46:]))),
                                       int(round(max(RAW_WASSER['p_Wasser'].values[46:]))),
                                       100)])
x_tmp = np.array([pureComponentToth(val, 343.15, C_WASSER) for _, val in enumerate(p_tmp)])
ax0.plot(p_tmp/100, x_tmp,
         c=set_rwth_color('red'), linewidth=2.5, label='70 °C, Toth')

# Ethanol
#
ax1.scatter(RAW_ETHANOL['p_Ethanol'].values[50:]/100, RAW_ETHANOL['x_Ethanol'].values[50:],
            marker='o', c=set_rwth_color('orange'), label='40 °C, Messung')
ax1.scatter(RAW_ETHANOL['p_Ethanol'].values[31:50]/100, RAW_ETHANOL['x_Ethanol'].values[31:50],
            marker='o', c=set_rwth_color('black'), label='50 °C, Messung')
ax1.scatter(RAW_ETHANOL['p_Ethanol'].values[:12]/100, RAW_ETHANOL['x_Ethanol'].values[:12],
            marker='X', c=set_rwth_color('blue'), label='60 °C, Messung')
ax1.scatter(RAW_ETHANOL['p_Ethanol'].values[12:31]/100, RAW_ETHANOL['x_Ethanol'].values[12:31],
            marker='o', c=set_rwth_color('red'), label='70 °C, Messung')


p_tmp = np.array([val for val in range(int(round(min(RAW_ETHANOL['p_Ethanol'].values[50:]))),
                                        int(round(max(RAW_ETHANOL['p_Ethanol'].values[50:]))),
                                        100)])
x_tmp = np.array([pureComponentToth(val, 313.15, C_ETHANOL) for _, val in enumerate(p_tmp)])
ax1.plot(p_tmp/100, x_tmp,
          c=set_rwth_color('orange'), linewidth=2.5, label='40 °C, Toth')


p_tmp = np.array([val for val in range(int(round(min(RAW_ETHANOL['p_Ethanol'].values[31:50]))),
                                        int(round(max(RAW_ETHANOL['p_Ethanol'].values[31:50]))),
                                        100)])
x_tmp = np.array([pureComponentToth(val, 323.15, C_ETHANOL) for _, val in enumerate(p_tmp)])
ax1.plot(p_tmp/100, x_tmp,
          c=set_rwth_color('black'), linewidth=2.5, label='50 °C, Toth')


p_tmp = np.array([val for val in range(int(round(min(RAW_ETHANOL['p_Ethanol'].values[:12]))),
                                        int(round(max(RAW_ETHANOL['p_Ethanol'].values[:12]))),
                                        100)])
x_tmp = np.array([pureComponentToth(val, 333.15, C_ETHANOL) for _, val in enumerate(p_tmp)])
ax1.plot(p_tmp/100, x_tmp,
          c=set_rwth_color('blue'), linewidth=2.5, label='60 °C, Toth')


p_tmp = np.array([val for val in range(int(round(min(RAW_ETHANOL['p_Ethanol'].values[12:31]))),
                                        int(round(max(RAW_ETHANOL['p_Ethanol'].values[12:31]))),
                                        100)])
x_tmp = np.array([pureComponentToth(val, 343.15, C_ETHANOL) for _, val in enumerate(p_tmp)])
ax1.plot(p_tmp/100, x_tmp,
          c=set_rwth_color('red'), linewidth=2.5, label='70 °C, Toth')

# Setup axis
#
ax0.spines['top'].set_visible(False)
ax0.spines['right'].set_visible(False)
ax0.spines['left'].set_linewidth(0.5)
ax0.spines['bottom'].set_linewidth(0.5)
ax0.set_xlim(0, 750)
ax0.set_ylim(0, 0.25)
ax0.xaxis.set_tick_params(width=0.5)
ax0.yaxis.set_tick_params(width=0.5)

ax0.set_xlabel(r'Beladung x / kg kg$^{-1} \longrightarrow$')
ax0.set_ylabel(r'Druck p / mbar $\longrightarrow$')
ax0.legend(loc='lower right',
           labelspacing  = 0.05,
           frameon=False)

ax1.spines['top'].set_visible(False)
ax1.spines['right'].set_visible(False)
ax1.spines['left'].set_linewidth(0.5)
ax1.spines['bottom'].set_linewidth(0.5)
ax1.set_xlim(0, 750)
ax1.set_ylim(0, 0.25)
ax1.xaxis.set_tick_params(width=0.5)
ax1.yaxis.set_tick_params(width=0.5)

ax1.set_xlabel(r'Beladung x / kg kg$^{-1} \longrightarrow$')
ax1.legend(loc='lower right',
           labelspacing  = 0.05,
           frameon=False)

# Tight layout
#
fontdict = {'family': 'Arial',
            'size': 10}
matplotlib.rc('font', **fontdict)

fig.align_ylabels()
fig.tight_layout()

# -*- coding: utf-8 -*-
"""
Created on Tue Nov 24 20:35:04 2020

@author: Mirko
"""

# %% Import relevant libraries
#
import matplotlib.pyplot as plt
import numpy as np

from scipy.optimize import curve_fit


# %% Some random functions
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

# %% Import and prepare data
#
with np.load('IAST_H2O_CH3OH.npz', allow_pickle=True) as data:
    for var in data:
        exec('{} = data[var].tolist()'.format(var))

del data,var

p = np.asarray(p)
T = np.asarray(T)
y_water = np.asarray(y1)
y_ethanol = np.asarray(y2)

x_water = np.asarray(xH2O)
x_ethanol = np.asarray(xC2H6O)
n_water = x_water / 0.01801528 # np.asarray(qH2O)
n_ethanol = x_ethanol / 0.04607 # np.asarray(qC2H6O)

del y1, y2, qH2O, qC2H6O, xH2O, xC2H6O


# %% Define multicomponent isotherm functions
#
def isotherm_multi_langmuir_ind(X,
                                x_water_0, kappa_water, T_water_0, b_water_0, Q_water,
                                x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol):

    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b_water = b_water_0 * np.exp(Q_water / (R_gas * T))

    x_ethanol_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b_ethanol = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))

    # Calculate loadings
    #
    x_water = x_water_sat * b_water * p_water / \
        (1 + b_water * p_water + b_ethanol * p_ethanol) #* 0.01801528
    x_ethanol = x_ethanol_sat * b_ethanol * p_ethanol / \
        (1 + b_ethanol * p_ethanol + b_water * p_water) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol


def isotherm_multi_bilangmuir_ind(X,
                                  x_water_0_1, kappa_water1, T_water_0_1,
                                  x_water_0_2, kappa_water2, T_water_0_2,
                                  b_waterwater_0, Q_waterwater,
                                  b_waterethanol_0, Q_waterethanol,
                                  x_ethanol_0_1, kappa_ethanol1, T_ethanol_0_1,
                                  x_ethanol_0_2, kappa_ethanol2, T_ethanol_0_2,
                                  b_ethanolwater_0, Q_ethanolwater,
                                  b_ethanolethanol_0, Q_ethanolethanol):

    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat_1 = x_water_0_1 * np.exp(kappa_water1*(1-T_water_0_1/T))
    x_water_sat_2 = x_water_0_2 * np.exp(kappa_water2*(1-T_water_0_2/T))

    b_waterwater = b_waterwater_0 * np.exp(Q_waterwater / (R_gas * T))
    b_waterethanol = b_waterethanol_0 * np.exp(Q_waterethanol / (R_gas * T))

    x_ethanol_sat_1 = x_ethanol_0_1 * np.exp(kappa_ethanol1*(1-T_ethanol_0_1/T))
    x_ethanol_sat_2 = x_ethanol_0_2 * np.exp(kappa_ethanol2*(1-T_ethanol_0_2/T))

    b_ethanolwater = b_ethanolwater_0 * np.exp(Q_ethanolwater / (R_gas * T))
    b_ethanolethanol = b_ethanolethanol_0 * np.exp(Q_ethanolethanol / (R_gas * T))

    # Calculate loadings
    #
    x_water = (x_water_sat_1 * b_waterwater * p_water / (1 + b_waterwater * p_water +
                                                         b_waterethanol * p_ethanol) +
               x_water_sat_2 * b_waterethanol * p_water / (1 + b_ethanolwater * p_water +
                                                           b_ethanolethanol * p_ethanol)) #* 0.01801528

    x_ethanol = (x_ethanol_sat_1 * b_ethanolwater * p_ethanol / (1 + b_waterwater * p_water +
                                                                 b_waterethanol * p_ethanol) +
                 x_ethanol_sat_2 * b_ethanolethanol * p_ethanol / (1 + b_ethanolwater * p_water +
                                                                   b_ethanolethanol * p_ethanol)) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol


def isotherm_multi_toth_ind(X,
                            x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0,
                            alpha_water_0,
                            x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol,
                            t_ethanol_0, alpha_ethanol_0):

    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b_water = b_water_0 * np.exp(Q_water / (R_gas * T))
    t_water = t_water_0 + alpha_water_0 * (1 - T_water_0/T)

    x_ethanol_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b_ethanol = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))
    t_ethanol = t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/T)

    # Calculate loadings
    #
    x_water = x_water_sat * b_water * p_water / \
        (1 + (b_water * p_water + b_ethanol * p_ethanol) ** t_water) ** (1/t_water) #* 0.01801528
    x_ethanol = x_ethanol_sat * b_ethanol * p_ethanol / \
        (1 + (b_ethanol * p_ethanol + b_water * p_water) ** t_ethanol) ** (1/t_ethanol) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol


def isotherm_multi_sips_ind(X,
                            x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0,
                            alpha_water_0,
                            x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol,
                            t_ethanol_0, alpha_ethanol_0):

    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b_water = b_water_0 * np.exp(Q_water / (R_gas * T))
    t_water = t_water_0 + alpha_water_0 * (1 - T_water_0/T)

    x_ethanol_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b_ethanol = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))
    t_ethanol = t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/T)

    # Calculate loadings
    #
    x_water = x_water_sat * b_water * p_water ** (1/t_water) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.01801528
    x_ethanol = x_ethanol_sat * b_ethanol * p_ethanol ** (1/t_ethanol) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol

# %% Fit data
#
# Langmuir
#
# activated = np.array([1.0] * len(p))
# deactivated = np.array([0.0] * len(p))

# independent_data = (np.append(p, p), np.append(T, T), np.append(y_water, y_water),
#                     np.append(y_ethanol, y_ethanol), np.append(activated, deactivated),
#                      np.append(deactivated, activated))
# dependent_data =np.append(n_water, n_ethanol)

# p0 = 22, -3, 274, 4E-10, 5000, 13, 0.1, 274, 9E-6, 6500
# result_fit = curve_fit(isotherm_multi_langmuir_ind, independent_data, p0, dependent_data)

# x_water_0, kappa_water, T_water_0, b_water_0, Q_water, \
# x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol = result_fit[0]
# fitted_data = \
#     isotherm_multi_langmuir_ind(independent_data,
#                                 x_water_0, kappa_water, T_water_0, b_water_0, Q_water,
#                                 x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol)


# Toth
#
# activated = np.array([1.0] * len(p))
# deactivated = np.array([0.0] * len(p))

# independent_data = (np.append(p, p), np.append(T, T), np.append(y_water, y_water),
#                     np.append(y_ethanol, y_ethanol), np.append(activated, deactivated),
#                       np.append(deactivated, activated))
# dependent_data =np.append(n_water, n_ethanol)

# p0 = 0.0268803, 4.07066, -177.736, 5.25178e-10, 33705.7, 1.05599, 0.424085, 1.3044, 696.314, \
#     -5.36854, 0.0193777, -17788, 0.00152834, -0.000538531

# result_fit = curve_fit(isotherm_multi_toth_ind, independent_data, dependent_data, p0, maxfev=150000)

# x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0, alpha_water_0, \
# x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol, t_ethanol_0, alpha_ethanol_0 = \
# result_fit[0]
# fitted_data = \
#     isotherm_multi_toth_ind(independent_data,
#                             x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0,
#                             alpha_water_0,
#                             x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol,
#                             t_ethanol_0, alpha_ethanol_0)


# Bi-Langmuir
#
# activated = np.array([1.0] * len(p))
# deactivated = np.array([0.0] * len(p))

# independent_data = (np.append(p, p), np.append(T, T), np.append(y_water, y_water),
#                     np.append(y_ethanol, y_ethanol), np.append(activated, deactivated),
#                       np.append(deactivated, activated))
# dependent_data =np.append(n_water, n_ethanol)

# p0 = 22, -3, 274, 22, -3, 274, 4E-10, 5000, 4E-10, 5000, \
#      13, 0.1, 274, 13, 0.1, 274, 9E-6, 6500, 9E-6, 6500

# result_fit = curve_fit(isotherm_multi_bilangmuir_ind, independent_data, dependent_data, p0, maxfev=150000)

# x_water_0_1, kappa_water1, T_water_0_1, \
# x_water_0_2, kappa_water2, T_water_0_2, \
# b_waterwater_0, Q_waterwater, \
# b_waterethanol_0, Q_waterethanol, \
# x_ethanol_0_1, kappa_ethanol1, T_ethanol_0_1, \
# x_ethanol_0_2, kappa_ethanol2, T_ethanol_0_2, \
# b_ethanolwater_0, Q_ethanolwater, \
# b_ethanolethanol_0, Q_ethanolethanol = \
# result_fit[0]
# fitted_data = \
#     isotherm_multi_bilangmuir_ind(independent_data,
#                                   x_water_0_1, kappa_water1, T_water_0_1,
#                                   x_water_0_2, kappa_water2, T_water_0_2,
#                                   b_waterwater_0, Q_waterwater,
#                                   b_waterethanol_0, Q_waterethanol,
#                                   x_ethanol_0_1, kappa_ethanol1, T_ethanol_0_1,
#                                   x_ethanol_0_2, kappa_ethanol2, T_ethanol_0_2,
#                                   b_ethanolwater_0, Q_ethanolwater,
#                                   b_ethanolethanol_0, Q_ethanolethanol)


# Sips
#
activated = np.array([1.0] * len(p))
deactivated = np.array([0.0] * len(p))

independent_data = (np.append(p, p), np.append(T, T), np.append(y_water, y_water),
                    np.append(y_ethanol, y_ethanol), np.append(activated, deactivated),
                      np.append(deactivated, activated))
dependent_data =np.append(n_water, n_ethanol)

# p0 = 0.0268803, 4.07066, -177.736, 5.25178e-10, 33705.7, 1.05599, 0.424085, 1.3044, 696.314, \
#     -5.36854, 0.0193777, -17788, 0.00152834, -0.000538531
p0 = 0.306205, 1.321, -613.006, 3.88688e-15, 44598.4, 0.995689, -0.177002, 0.0256145, 2.85266, \
    -246.483, 0.0143259, 1280.53, 3.5898, -1.09037

result_fit = curve_fit(isotherm_multi_sips_ind, independent_data, dependent_data, p0, maxfev=150000)

x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0, alpha_water_0, \
x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol, t_ethanol_0, alpha_ethanol_0 = \
result_fit[0]
fitted_data = \
    isotherm_multi_sips_ind(independent_data,
                            x_water_0, kappa_water, T_water_0, b_water_0, Q_water, t_water_0,
                            alpha_water_0,
                            x_ethanol_0, kappa_ethanol, T_ethanol_0, b_ethanol_0, Q_ethanol,
                            t_ethanol_0, alpha_ethanol_0)

# %% Plot fit result
#
fig, (ax1, ax3, ax4, ax5) = plt.subplots(4, 1)

ax1.plot(dependent_data, label = "IAST data")
ax1.plot(fitted_data, label = "Fitted data")
ax1.legend()

# ax2.plot(dependent_dataendent_data-fitted_data)

ax3.plot(np.append(T, T))
ax4.plot(np.append(p, p))
ax5.plot(np.append(y_water, y_water))


# %% Compare fit results
#
p_unique = np.unique(p)
T_unique = np.unique(T)
y_water_unique = np.unique(y_water)

# Get indices
#
list_indices = [None] * len(y_water_unique)

for ind_y, val_y in enumerate(y_water_unique):
    for ind_T, val_T  in enumerate(T_unique):
        if ind_T == 0:
            tmp_list = [None] * len(T_unique)

        tmp_list[ind_T] = np.array(np.where(np.logical_and(y_water == val_y,
                                                           T==val_T))).flatten()

    list_indices[ind_y] = tmp_list

# Plot data
#
colors = [set_rwth_color('blue'),
          set_rwth_color('black'),
          set_rwth_color('magenta'),
          set_rwth_color('yellow'),
          set_rwth_color('petrol'),
          set_rwth_color('cyan'),
          set_rwth_color('green'),
          set_rwth_color('maygreen'),
          set_rwth_color('orange'),
          set_rwth_color('red'),
          set_rwth_color('bordeaux'),
          set_rwth_color('purple'),
          set_rwth_color('lilac')]

for ind_y, val_y in enumerate(y_water_unique):
    # Create new figure for each molar fraction of water and iteratre over temperatures
    #

    fig, (ax1, ax2, ax3) = plt.subplots(3, 1, sharex=True)

    for ind_T, val_T  in enumerate(T_unique):
        # Get data
        #
        tmp_indices = list_indices[ind_y][ind_T]

        x_water_calc = isotherm_multi_sips_ind((p[tmp_indices],
                                                T[tmp_indices],
                                                np.array([val_y] * len(tmp_indices)),
                                                np.array([1-val_y] * len(tmp_indices)),
                                                np.array([1.0] * len(tmp_indices)),
                                                np.array([0.0] * len(tmp_indices))),
                                               x_water_0, kappa_water, T_water_0,
                                               b_water_0, Q_water, t_water_0,
                                               alpha_water_0,
                                               x_ethanol_0, kappa_ethanol, T_ethanol_0,
                                               b_ethanol_0, Q_ethanol, t_ethanol_0,
                                               alpha_ethanol_0)

        x_ethanol_calc = isotherm_multi_sips_ind((p[tmp_indices],
                                                  T[tmp_indices],
                                                  np.array([val_y] * len(tmp_indices)),
                                                  np.array([1-val_y] * len(tmp_indices)),
                                                  np.array([0.0] * len(tmp_indices)),
                                                  np.array([1.0] * len(tmp_indices))),
                                                 x_water_0, kappa_water, T_water_0,
                                                 b_water_0, Q_water, t_water_0,
                                                 alpha_water_0,
                                                 x_ethanol_0, kappa_ethanol, T_ethanol_0,
                                                 b_ethanol_0, Q_ethanol, t_ethanol_0,
                                                 alpha_ethanol_0)

        # Plot data
        #
        ax1.plot(p[tmp_indices]/100,
                 x_water[tmp_indices] + x_ethanol[tmp_indices],
                 color=colors[ind_T],
                 label='IAST | T = ' +str(val_T-273.15)+' °C')
        ax1.plot(p[tmp_indices]/100,
                 x_water_calc*0.01801528 + x_ethanol_calc*0.04607,
                 color=colors[ind_T],
                 linestyle = '--',
                 label='Sips | T = ' +str(val_T-273.15)+' °C')

        ax2.plot(p[tmp_indices]/100,
                 x_water[tmp_indices],
                 color=colors[ind_T])
        ax2.plot(p[tmp_indices]/100,
                 x_water_calc*0.01801528,
                 color=colors[ind_T],
                 linestyle = '--')

        ax3.plot(p[tmp_indices]/100,
                 x_ethanol[tmp_indices],
                 color=colors[ind_T])
        ax3.plot(p[tmp_indices]/100,
                 x_ethanol_calc*0.04607,
                 color=colors[ind_T],
                 linestyle = '--')

        for ind, ax in enumerate([ax1, ax2, ax3]):
            if ind == 0:
                ax.set_ylabel(r'Gesamtbeladung in kg/kg')

            elif ind ==1:
                ax.set_ylabel(r'Wasserbeladung in kg/kg')

            else:
                ax.set_xlabel(r'Druck in mbar')
                ax.set_ylabel(r'Ethanolbeladung in kg/kg')


            ax.spines['top'].set_visible(False)
            ax.spines['right'].set_visible(False)
            ax.spines['left'].set_linewidth(0.5)
            ax.spines['bottom'].set_linewidth(0.5)
            ax.set_xlim(0, 500)
            ax.set_ylim(0, 0.4)
            ax.xaxis.set_tick_params(width=0.5)
            ax.yaxis.set_tick_params(width=0.5)

        ax1.legend(bbox_to_anchor=(1.05, 1), loc='upper left')

    fig.align_ylabels()
    fig.tight_layout()

   # plt.savefig("MolanteilWasser_"+str(np.round(val_y,2))+".pdf", dpi=150)

# %% Martens Daten
#
def isotherm_multi_sips(X, c):
    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    x_water_0 = c[0]
    kappa_water = c[1]
    T_water_0 = c[2]
    b_water_0 = c[3]
    Q_water = c[4]
    t_water_0 = c[5]
    alpha_water_0 = c[6]
    x_ethanol_0 = c[7]
    kappa_ethanol = c[8]
    T_ethanol_0 = c[9]
    b_ethanol_0 = c[10]
    Q_ethanol = c[11]
    t_ethanol_0 = c[12]
    alpha_ethanol_0 = c[13]

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b_water = b_water_0 * np.exp(Q_water / (R_gas * T))
    t_water = t_water_0 + alpha_water_0 * (1 - T_water_0/T)

    x_ethanol_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b_ethanol = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))
    t_ethanol = t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/T)

    # Calculate loadings
    #
    x_water = x_water_sat * b_water * p_water ** (1/t_water) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.01801528
    x_ethanol = x_ethanol_sat * b_ethanol * p_ethanol ** (1/t_ethanol) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol

p = [1270.741176,
976.3065096,
9575.110848,
9705.957225,
8003.004408,
9157.439516,
6557.751251,
9339.998484,
7431.581549,
1712.695691]
T = [382.7871131,
352.7095171,
343.3069671,
300.487439,
336.5413214,
329.5437411,
388.6941669,
376.5542236,
366.5014144,
355.2525679]
y = [0.814723686,
0.913375856,
0.278498219,
0.964888535,
0.957166948,
0.141886339,
0.79220733,
0.035711679,
0.678735155,
0.39222702]

c_multisips = [0.30620863359646,
               1.3209805655838,
               -613.01592541995,
               3.8916073213789e-15,
               44595.074352637,
               0.99571012086038,
               -0.17700763275615,
               0.02564329029352,
               2.8514085417568,
               -246.60639301369,
               0.014369921390881,
               1272.3649815857,
               3.5908436839053,
               -1.090719057443]

x_wasser = [None] * len(T)
x_ethanol = [None] * len(T)

for ind, val_t in enumerate(T):

    x_wasser[ind] = isotherm_multi_sips((p[ind], val_t, y[ind], 1-y[ind], 1, 0), c_multisips) * 0.01801528
    x_ethanol[ind] = isotherm_multi_sips((p[ind], val_t, y[ind], 1-y[ind], 0, 1), c_multisips) * 0.04607


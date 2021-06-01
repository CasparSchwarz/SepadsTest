# -*- coding: utf-8 -*-
"""
Created on Wed Nov 25 18:14:00 2020

@author: Mirko
"""

# %% Import relevant libraries
#
import CoolProp as CP
import matplotlib.pyplot as plt
import numpy as np


# %% Definition of functions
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


def pureComponentToth(p, T, c):
    # Calculate temperature dependent parameters
    #
    c1 = c[0] * (c[1] * np.exp(c[2] * (1 - c[3]/T))) * (c[4] * np.exp(c[5]/T))
    c2 = c[4] * np.exp(c[5]/T)
    c3 = c[6] + c[7] * (1 - c[3]/T)

    # Calculate loading
    #
    return (c1*p) / ((1 + (c2*p) ** c3) ** (1/c3))


def pureComponentToth_inverse(x, T, c):
    # Calculate temperature dependent parameters
    #
    c1 = c[0] * (c[1] * np.exp(c[2] * (1 - c[3]/T))) * (c[4] * np.exp(c[5]/T))
    c2 = c[4] * np.exp(c[5]/T)
    c3 = c[6] + c[7] * (1 - c[3]/T)

    # Calculate pressure
    #
    return x / ((c1 ** c3-(c2*x) ** c3) ** (1/c3))


def pureComponentToth_dp(p, T, c):
    # Calculate temperature dependent parameters
    #
    c1 = c[0] * (c[1] * np.exp(c[2] * (1 - c[3]/T))) * (c[4] * np.exp(c[5]/T))
    c2 = c[4] * np.exp(c[5]/T)
    c3 = c[6] + c[7] * (1 - c[3]/T)

    # Calculate derivative of loading w.r.t. pressure
    #
    return c1 * ((1 + (c2*p) ** c3) ** (-1/c3 - 1))


def pureComponentToth_dT(p, T, c):
    # Calculate temperature dependent parameters
    #
    c1 = c[0] * (c[1] * np.exp(c[2] * (1 - c[3]/T))) * (c[4] * np.exp(c[5]/T))
    c2 = c[4] * np.exp(c[5]/T)
    c3 = c[6] + c[7] * (1 - c[3]/T)

    dc1_dT = -c[0]*c[1]*c[4] * (c[5] - c[2]*c[3]) * np.exp(c[2] * (1 - c[3]/T) + c[5]/T) / T ** 2
    dc2_dT = -c[4]*c[5] * np.exp(c[5]/T) / T ** 2
    dc3_dT = c[7]*c[3] / T ** 2

    # Calculate derivative of loading w.r.t. temperature
    #
    dx_dc1 = (p) / ((1 + (c2*p) ** c3) ** (1/c3))
    dx_dc2 = (-c1*p) / (c2) * (c2*p) ** c3 * ((1 + (c2*p) ** c3) ** (-1/c3 - 1))
    dx_dc3 = (c1*p) / ((1 + (c2*p) ** c3) ** (1/c3)) * \
        (np.log(1 + (c2*p) ** c3) / c3 ** 2 - ((c2*p) ** c3 * np.log(c2*p)) / ((1 + (c2*p) ** c3) * c3))

    return dx_dc1 * dc1_dT + dx_dc2 * dc2_dT + dx_dc3 * dc3_dT


def adsorptionEnthalpyClausiusClapeyron(dx_dp, dx_dT, p, T, c):
    # Calculate adsorption enthalpy
    #
    R_gas = 8.31446261815324

    if p<1e-8:
        return 0
    else:
        return -R_gas * T**2 / p * dx_dT(p, T, c) / dx_dp(p, T, c)


def adsorptionEnthalpyClausiusClapeyron_num(func_x, func_p, p, T, c, dT = 1e-4):
    # Calculate adsorption enthalpy
    #
    R_gas = 8.31446261815324

    x = func_x(p, T, c)

    p_mDT = func_p(x, (1-dT)*T, c)
    p_pDT = func_p(x, (1+dT)*T, c)

    return -R_gas*np.log(p_mDT/p_pDT) / (1/((1-dT)*T) - 1/((1+dT)*T))


def adsorptionEnthalpyMultiSips(p, T, y1, c):
    # Convert isotherm parameters
    #
    p = max(p, 1e-3)
    y1 = max(min(y1,0.9999), 1e-4)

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

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x1_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b1 = b_water_0 * np.exp(Q_water / (R_gas * T))
    t1 = t_water_0 + alpha_water_0 * (1 - T_water_0/T)

    x2_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b2 = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))
    t2 = t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/T)

    # Calculate derivatives of temperature-dependent parameters w.r.t. temperature
    #
    x1_sat_dT = kappa_water * T_water_0 / T ** 2 * x1_sat
    b1_dT = -Q_water / (R_gas * T ** 2) * b1
    t1_dT = alpha_water_0 * T_water_0 / T ** 2

    x2_sat_dT = kappa_ethanol * T_ethanol_0 / T ** 2 * x2_sat
    b2_dT = -Q_ethanol / (R_gas * T ** 2) * b2
    t2_dT = alpha_ethanol_0 * T_ethanol_0 / T ** 2

    # print('\nXXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS START:')
    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # dT=1e-6

    # print('x1_sat_dT_ana: ' + str(x1_sat_dT))
    # print('x1_sat_dT_num: ' + str(((x_water_0 * np.exp(kappa_water*(1-T_water_0/((T+dT))))) -\
    #                                 (x_water_0 * np.exp(kappa_water*(1-T_water_0/((T-dT)))))) /\
    #                               (2*dT)))

    # print('\nb1_dT_ana: ' + str(b1_dT))
    # print('b1_dT_num: ' + str(((b_water_0 * np.exp(Q_water / (R_gas * (T+dT)))) -\
    #                           (b_water_0 * np.exp(Q_water / (R_gas * (T-dT))))) /\
    #                               (2*dT)))

    # print('\nt1_dT_ana: ' + str(t1_dT))
    # print('t1_dT_num: ' + str(((t_water_0 + alpha_water_0 * (1 - T_water_0/(T+dT))) -\
    #                             (t_water_0 + alpha_water_0 * (1 - T_water_0/(T-dT)))) /\
    #                           (2*dT)))

    # print('\nx2_sat_dT_ana: ' + str(x2_sat_dT))
    # print('x2_sat_dT_num: ' + str(((x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/(T+dT)))) -\
    #                                 (x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/(T-dT))))) /\
    #                               (2*dT)))

    # print('\nb2_dT_ana: ' + str(b2_dT))
    # print('b2_dT_num: ' + str(((b_ethanol_0 * np.exp(Q_ethanol / (R_gas * (T+dT))))-\
    #                               (b_ethanol_0 * np.exp(Q_ethanol / (R_gas * (T-dT))))) /\
    #                             (2*dT)))

    # print('\nt2_dT_ana: ' + str(t2_dT))
    # print('t2_dT_num: ' + str(((t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/(T+dT))) -\
    #                             (t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/(T-dT)))) /\
    #                           (2*dT)))
    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS ENDE:')
    # print('XXXXXXXXXXXXXXXXXXXXXX\n')

    # Calculate partial derivatives of component 1 (here: water)
    #
    dn1_dn1sat = b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2))
    dn1_db1 = x1_sat * (y1*p) ** (1/t1) * (1 + b2 * ((1-y1)*p) ** (1/t2)) / \
        (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2
    dn1_db2 = -b1 * x1_sat * ((1-y1)*p) ** (1/t2) * (y1*p) ** (1/t1) / \
        (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2
    dn1_dt1 = -b1 * x1_sat * (y1*p) ** (1/t1) * (1 + b2 * ((1-y1)*p) ** (1/t2)) * np.log(y1*p) / \
        ((1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2 * t1 ** 2)
    dn1_dt2 = b1 * b2 * x1_sat * np.log((1-y1)*p) * ((1-y1)*p) ** (1/t2) * (y1*p) ** (1/t1) / \
        ((1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2 * t2 ** 2)

    dn1_dp = b1 * x1_sat * (y1*p) ** (1/t1) * ((b2*t2 - b2*t1) * ((1-y1)*p) ** (1/t2) + t2) / \
        (t1 * t2 * p * (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2)
    dn1_dT = dn1_dn1sat*x1_sat_dT + dn1_db1*b1_dT + dn1_db2*b2_dT + \
        dn1_dt1*t1_dT + dn1_dt2*t2_dT
    dn1_dy1 = b1 * x1_sat * (y1*p) ** (1/t1) * (((b2*t2 - b2*t1) * ((1-y1)*p) ** (1/t2) + t2) *
                                                y1 - b2 * t2 * ((1-y1)*p) ** (1/t2) - t2) / \
        (t1 * t2 * (y1-1) * y1 * (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2)

    # print('\nXXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS START:')
    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # # dp=0.1
    # # dy=1e-4
    # dT=1e-4

    # print('\ndn1_dn1sat_ana: ' + str(dn1_dn1sat))
    # print('dn1_dn1sat_num: ' + str(((((x1_sat+1e-4) *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)))) -\
    #                                 (((x1_sat-1e-4) *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2))))) /\
    #                                (2e-4)))

    # print('\ndn1_db1_ana: ' + str(dn1_db1))
    # print('dn1_db1_num: ' + str((((x1_sat *  (b1+1e-12) * (y1*p) ** (1/t1) / (1 + (b1+1e-12) * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)))) -\
    #                              ((x1_sat *  (b1-1e-12) * (y1*p) ** (1/t1) / (1 + (b1-1e-12) * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2))))) /\
    #                             (2e-12)))

    # print('\ndn1_db2_ana: ' + str(dn1_db2))
    # print('dn1_db2_num: ' + str((((x1_sat *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + (b2+1e-6) * ((1-y1)*p) ** (1/t2)))) -\
    #                              ((x1_sat *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + (b2-1e-6) * ((1-y1)*p) ** (1/t2))))) / \
    #                             (2e-6)))

    # print('\ndn1_dt1_ana: ' + str(dn1_dt1))
    # print('dn1_dt1_num: ' + str((((x1_sat *  b1 * (y1*p) ** (1/(t1+1e-4)) / (1 + b1 * (y1*p) ** (1/(t1+1e-4)) + b2 * ((1-y1)*p) ** (1/t2)))) -\
    #                              ((x1_sat *  b1 * (y1*p) ** (1/(t1-1e-4)) / (1 + b1 * (y1*p) ** (1/(t1-1e-4)) + b2 * ((1-y1)*p) ** (1/t2))))) /\
    #                             (2e-4)))

    # print('\ndn1_dt2_ana: ' + str(dn1_dt2))
    # print('dn1_dt2_num: ' + str((((x1_sat *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/(t2+1e-4))))) -\
    #                              ((x1_sat *  b1 * (y1*p) ** (1/t1) / (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/(t2-1e-4)))))) /\
    #                             (2e-4)))
    # # print('dn1_dp_ana: ' + str(dn1_dp))
    # # print('dn1_dp_num: ' + str((isotherm_multi_sips((p+dp, T, y1, 1-y1, 1, 0), c) -\
    # #                             isotherm_multi_sips((p-dp, T, y1, 1-y1, 1, 0), c)) / (2*dp)))

    # # print('\ndn1_dy1_ana: ' + str(dn1_dy1))
    # # print('dn1_dy1_num: ' + str((isotherm_multi_sips((p, T, y1+dy, 1-(y1+dy), 1, 0), c) -\
    # #                               isotherm_multi_sips((p, T, y1-dy, 1-(y1-dy), 1, 0), c)) / \
    # #                             (2*dy)))


    # print('\ndn1_dT_ana: ' + str(dn1_dT))
    # print('dn1_dT_num: ' + str((isotherm_multi_sips((p, T+dT, y1, 1-y1, 1, 0), c) -\
    #                             isotherm_multi_sips((p, T-dT, y1, 1-y1, 1, 0), c)) / (2*dT)))
    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS ENDE:')
    # print('XXXXXXXXXXXXXXXXXXXXXX\n')

    # Calculate partial derivatives of component 2 (here: ethanol)
    #
    dn2_dn2sat = b2 * ((1-y1)*p) ** (1/t2) / \
        (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2))
    dn2_db1 = -b2 * x2_sat * ((1-y1)*p) ** (1/t2) * (y1*p) ** (1/t1) / \
        (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2
    dn2_db2 = x2_sat * ((1-y1)*p) ** (1/t2) * (1 + b1 * (y1*p) ** (1/t1)) / \
        (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2
    dn2_dt1 = b1 * b2 * x2_sat * ((1-y1)*p) ** (1/t2) * (y1*p) ** (1/t1) * np.log(y1*p) / \
        ((1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2 * t1 ** 2)
    dn2_dt2 = -b2 * x2_sat * np.log((1-y1)*p) * ((1-y1)*p) ** (1/t2) * (1 + b1 * (y1*p) ** (1/t1)) / \
        ((1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2 * t2 ** 2)

    dn2_dp = -b2 * x2_sat * ((1-y1)*p) ** (1/t2) * ((b1*t2-b1*t1) * (y1*p) ** (1/t1) - t1) / \
        (t1 * t2 * p * (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2)
    dn2_dT = dn2_dn2sat*x2_sat_dT + dn2_db1*b1_dT + dn2_db2*b2_dT + \
        dn2_dt1*t1_dT + dn2_dt2*t2_dT
    dn2_dy1 = -b2 * x2_sat * ((1-y1)*p) ** (1/t2) * ((y1*p) ** (1/t1) * ((b1*t2 - b1*t1) * y1 -
                                                                         b1*t2) - t1*y1) / \
        (t1 * t2 * (y1-1) * y1 * (1 + b1 * (y1*p) ** (1/t1) + b2 * ((1-y1)*p) ** (1/t2)) ** 2)

    # print('\nXXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS START:')
    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # dp=0.1
    # dy=1e-4
    # dT=1e-6

    # print('dn2_dp_ana: ' + str(dn2_dp))
    # print('dn2_dp_num: ' + str((isotherm_multi_sips((p+dp, T, y1, 1-y1, 0, 1), c) -\
    #                             isotherm_multi_sips((p-dp, T, y1, 1-y1, 0, 1), c)) / (2*dp)))

    # print('\ndn2_dy1_ana: ' + str(dn2_dy1))
    # print('dn2_dy1_num: ' + str((isotherm_multi_sips((p, T, y1+dy, 1-(y1+dy), 0, 1), c) -\
    #                               isotherm_multi_sips((p, T, y1-dy, 1-(y1-dy), 0, 1), c)) / \
    #                             (2*dy)))

    # print('\ndn2_dT_ana: ' + str(dn2_dT))
    # print('dn2_dT_num: ' + str((isotherm_multi_sips((p, T+dT, y1, 1-y1, 0, 1), c) -\
    #                             isotherm_multi_sips((p, T-dT, y1, 1-y1, 0, 1), c)) / (2*dT)))

    # print('XXXXXXXXXXXXXXXXXXXXXX')
    # print('ABLEITUNGSTESTS ENDE:')
    # print('XXXXXXXXXXXXXXXXXXXXXX\n')

    # Calculate adsorption enthalpy
    #
    if y1 > 1e-4:
        Dh_ads1 = R_gas * T ** 2 * \
            ((1/p * (dn1_dT*dn2_dy1 - dn1_dy1*dn2_dT) +
             1/y1 * (dn1_dp*dn2_dT - dn1_dT*dn2_dp)) / (dn1_dy1*dn2_dp - dn1_dp*dn2_dy1))
    else:
        Dh_ads1 = 0

    if 1-y1 > 1e-4:
        Dh_ads2 = R_gas * T ** 2 * \
            ((1/p * (dn1_dT*dn2_dy1 - dn1_dy1*dn2_dT) -
             1/(1-y1) * (dn1_dp*dn2_dT - dn1_dT*dn2_dp)) / (dn1_dy1*dn2_dp - dn1_dp*dn2_dy1))
    else:
        Dh_ads2 = 0

    return [Dh_ads1, Dh_ads2]

# %% Ableitungstester
#
p = 100
T = 313.15
y = 0.65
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

x_wasser = isotherm_multi_sips((p, T, y, 1-y, 1, 0), c_multisips) * 0.01801528
x_ethanol = isotherm_multi_sips((p, T, y, 1-y, 0, 1), c_multisips) * 0.04607

print('Beladungen:')
print('Wasser: ' + str(x_wasser) + ' kg/kg')
print('Ethanol: ' + str(x_ethanol) + ' kg/kg')

DH = adsorptionEnthalpyMultiSips(p, T, y, c_multisips)

print('Adsorptionsenthalpien:')
print('Wasser: ' + str(DH[0] / 0.01801528 / (1e3)) + ' kJ/kg')
print('Ethanol: ' + str(DH[1] / 0.04607 / (1e3)) + ' kJ/kg')

# %% Tester
#
# Isotherm models
#
c_water = [0.018015,
           22.54842241457792,
           -3.279692381400645,
           274,
           4.030856793652395e-11,
           5028.074785958699,
           1,
           7.212267157959195]

c_ethanol = [0.046068,
             13.9321418,
             0.107163327,
             274,
             9.99908103e-6,
             6521.87167,
             0.101370042,
             7.63194185e-7]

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


# Plot pure component adsorption enthalpy
#
T = [283.15, 323.15, 363.15]
y_water = [0, 0.2, 0.4, 0.6, 0.8, 1]


for ind_y, val_y in enumerate(y_water):
    # Generate plot for each molar fraction of water in vapor phase
    #
    fig, ((ax5, ax6), (ax1, ax3),(ax2, ax4)) = plt.subplots(3, 2)

    for ind_T, val_T in enumerate(T):
        # Calculate adsorption equilibrium for both components
        #
        p = [i for i in range(10,
                              round(min(CP.CoolProp.PropsSI('P','T',val_T,'Q',0,'Water'),
                                        CP.CoolProp.PropsSI('P','T',val_T,'Q',0,'Ethanol'))-100),
                              10)]

        x_water = isotherm_multi_sips((p,
                                       np.array([val_T] * len(p)),
                                       np.array([val_y] * len(p)),
                                       np.array([1-val_y] * len(p)),
                                       np.array([1.0] * len(p)),
                                       np.array([0.0] * len(p))),
                                      c_multisips)
        x_ethanol = isotherm_multi_sips((p,
                                         np.array([val_T] * len(p)),
                                         np.array([val_y] * len(p)),
                                         np.array([1-val_y] * len(p)),
                                         np.array([0.0] * len(p)),
                                         np.array([1.0] * len(p))),
                                        c_multisips)


        # Calculate adsorption enthalpy of water for each temperature: Using pure component isotherms
        #
        dh_ads_w_pure = [adsorptionEnthalpyClausiusClapeyron(pureComponentToth_dp,
                                                      pureComponentToth_dT,
                                                      p_val*val_y,
                                                      val_T,
                                                      c_water) / 0.01801528 / (1e3) \
                  for _, p_val in enumerate(p)]

        ax1.plot(x_water*0.01801528,
                  dh_ads_w_pure,
                  label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")
        ax3.plot(np.array(p)*val_y/100,
                  dh_ads_w_pure,
                  label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")


        # Calculate adsorption enthalpy of water for each temperature: Using multi-component isotherms
        #
        dh_ads_w_multi = [adsorptionEnthalpyMultiSips(p_val, val_T, val_y, c_multisips)[0] /
                  0.01801528 / (1e3) for _, p_val in enumerate(p)]

        ax1.plot(x_water*0.01801528,
                  dh_ads_w_multi,
                  linestyle = '--',
                  label = "Multiisotherme | T = " + str(val_T-273.15) + " °C")
        ax3.plot(np.array(p)*val_y/100,
                  dh_ads_w_multi,
                  linestyle = '--',
                  label = "Multiisotherme | T = " + str(val_T-273.15) + " °C")


        # Calculate adsorption enthalpy of ethanol for each temperature: Using pure component isotherms
        #
        dh_ads_e_pure = [adsorptionEnthalpyClausiusClapeyron(pureComponentToth_dp,
                                                      pureComponentToth_dT,
                                                      p_val*(1-val_y),
                                                      val_T,
                                                      c_ethanol) / 0.04607 / (1e3) \
                  for _, p_val in enumerate(p)]

        ax2.plot(x_ethanol*0.04607,
                 dh_ads_e_pure,
                 label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")
        ax4.plot(np.array(p)*(1-val_y)/100,
                 dh_ads_e_pure,
                 label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")

        # Calculate adsorption enthalpy of water for each temperature: Using multi-component isotherms
        #
        dh_ads_e_multi = [adsorptionEnthalpyMultiSips(p_val, val_T, val_y, c_multisips)[1] /
                  0.04607 / (1e3) for _, p_val in enumerate(p)]

        ax2.plot(x_ethanol*0.04607,
                  dh_ads_e_multi,
                  linestyle = '--',
                  label = "Multiisotherme | T = " + str(val_T-273.15) + " °C")
        ax4.plot(np.array(p)*(1-val_y)/100,
                  dh_ads_e_multi,
                  linestyle = '--',
                  label = "Multiisotherme | T = " + str(val_T-273.15) + " °C")


        # Calculate overall adsorption isotherm
        #
        factor_w =np.array([ val / (val + x_ethanol[ind]) for ind, val in enumerate(x_water)])
        factor_e =np.array([ val / (val + x_water[ind]) for ind, val in enumerate(x_ethanol)])

        ax5.plot(x_water*0.01801528+x_ethanol*0.04607,
                  factor_w*np.array(dh_ads_w_pure)+factor_e*np.array(dh_ads_e_pure),
                  label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")
        # ax6.plot(np.array(p)/100,
        #           dh_ads_w_pure+dh_ads_e_pure,
        #           label = "Reinstoffisotherme | T = " + str(val_T-273.15) + " °C")

        # Adjust plot
        #
        ax1.legend()
        ax2.legend()

        ax1.set_xlabel(r'Wasserbeladung in kg/kg')
        ax1.set_ylabel(r'Adsorptionsenthalpie in kJ/kg')

        ax2.set_xlabel(r'Ethanolbeladung in kg/kg')
        ax2.set_ylabel(r'Adsorptionsenthalpie in kJ/kg')

        ax3.set_xlabel(r'Wasserpartialdruck in mbar')
        ax3.set_ylabel(r'Adsorptionsenthalpie in kJ/kg')

        ax4.set_xlabel(r'Ethanolpartialdruck in mbar')
        ax4.set_ylabel(r'Adsorptionsenthalpie in kJ/kg')

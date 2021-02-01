# -*- coding: utf-8 -*-
"""
Created on Fri Aug 23 15:59:13 2019

@author: engelpracht
"""

# %% Imports
#
import pickle
from dymola.dymola_interface import DymolaInterface


# %% Simulate Models
#
# Set pathes for dymola, working directory and result directory
#
path_dymola = "C:\\Program Files\\Dymola 2021\\bin64\\Dymola.exe"
path_working_directory = "D:\\Engelpracht\\02-Python\\SG_H2O_EtOH_25_1105_1600_5\\WD"
path_result_directors = "D:\\Engelpracht\\02-Python\\SG_H2O_EtOH_25_1105_1600_5\\RES"

# Define list containing Modelica libraries
#
list_dymola_libraries = ["C:\\Program Files (x86)\\TLK\\Modelica\\TILMedia 3.9.1\\package.moe",
                         "C:\\Program Files (x86)\\TLK\\Modelica\\TIL 3.9.1\\package.moe",
                         "D:\\Engelpracht\\01-Modelica\\01-Bib\\TransHeat6\\TransHeat\\package.mo"]

# Define Modelica model that shall be simulated
#
name_modelica_model = "TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester.TwoBedAdsorptionChiller_SG_H2O_25EtOH"
        
# Initiate Dymola interface to start dymola
#
dymola = DymolaInterface(path_dymola)
dymola.openModel(path=list_dymola_libraries[0])
dymola.openModel(path=list_dymola_libraries[1])
dymola.openModel(path=list_dymola_libraries[2])
dymola.translateModel(name_modelica_model)

dymola.cd(path_working_directory)

# Run simulations and store results
#
halfCycleTimes = [i for i in range(1105,1600,5)]
COP_SCP = [None] * len(halfCycleTimes)

for ind, val in enumerate(halfCycleTimes):
    print("Cycle time t_half = " + str(val) + " s")
    result = dymola.simulateExtendedModel(problem=name_modelica_model+"(cycleController.t_firstHalfe="+str(val)+",cycleController.T_low=278.15)",
                                          startTime=0,
                                          stopTime=(2*val)*31,
                                          method="Dassl",
                                          tolerance=0.0001,
                                          resultFile=path_result_directors + "\\" + "SG_H2O_25EtOH__"+str(val)+".mat",
                                          finalNames=['COP',
                                                      'SCP_sor'])
    
    # Save data
    #
    COP_SCP[ind] = [result[1], val]
    pickle.dump(COP_SCP, open("COP_SCP.pkl", "wb"))

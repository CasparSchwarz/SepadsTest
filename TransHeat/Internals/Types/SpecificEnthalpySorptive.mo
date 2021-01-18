within TransHeat.Internals.Types;
type SpecificEnthalpySorptive = enumeration(
    Media_pT
    "Media_pT - Use media model with states p_adsorpt and T_adsorpt",
    Media_VLE
    "Media_VLE - Use VLE media model with state T_adsorpt")
  "Type defining calculation approach for specific enthalpy of sorptive";

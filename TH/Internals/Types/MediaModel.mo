within TransHeat.Internals.Types;
type MediaModel = enumeration(
    Generic
    "Generic - No medium model defined",
    Modelica_VLE
    "Modelica - Two-phase media",
    Modelica_IG
    "Modelica - Ideal gases / gas mixutres",
    Modelica_IL
    "Modelica - Ideal liquids (i.e., incompressible)",
    TIL_VLE
    "TILMedia - Two-phase media",
    TIL_IG
    "TILMedia - Ideal gases / gas mixutres",
    TIL_IL
    "TILMedia - Ideal liquids (i.e., incompressible)",
    PSL_MF
    "ProcessLibrary - Multiflash fluids (i.e., pure fluids or mixtures)")
  "Type defining media models used in models of librara";

within TransHeat.Media.TILMediaDefinitions.Solids;
model TILMedia_DantasSteel_1
  "Wall material as used by Dantas (2011) for run 1-4"
  extends TILMedia.SolidTypes.BaseSolid(
    final d = 7280.0,
    final cp_nominal = 440.0,
    final lambda_nominal = 40.0);
equation
  cp=cp_nominal;
  lambda=lambda_nominal;
end TILMedia_DantasSteel_1;

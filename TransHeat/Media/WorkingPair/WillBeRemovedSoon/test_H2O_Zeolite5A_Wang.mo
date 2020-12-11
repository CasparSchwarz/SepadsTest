within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model test_H2O_Zeolite5A_Wang
  "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
  extends WillBeRemovedSoon.partialTester(redeclare final model WorkingPair =
        WillBeRemovedSoon.H2O_Zeolite5A_Wang, workingPair(use_state_pT=true,
        type_isotherm=Internals.Types.Isotherm.Inverse));

  annotation (experiment(StopTime=20));
end test_H2O_Zeolite5A_Wang;

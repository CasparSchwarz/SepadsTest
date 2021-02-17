within TransHeat.Media.VLE.Multiflash;
model MF_pTFlash
  extends Modelica.Icons.Example;

  parameter Integer debugLevel = 2;
  parameter Real T = 319.134521484375;      // temperature [K]
  parameter Real p = 139826.046875;         // pressure [Pa]
  parameter Integer nc=1;                   // number of components
  parameter Real[nc] nmolin = { 1};         // total moles of each component

  parameter Integer npMax = 2;              //max number of phases
  parameter Integer ncMax = 1;             //max number of components

  parameter String mflFile = "Water_PR.mfl";
  parameter String mflFilePath = Modelica.Utilities.Files.loadResource(
    "modelica://TransHeat//Resources//Media_VLE_Multiflash/");

  Integer np;                                      //number of phases at given T,p,nc and nmolin
  Real[npMax] nmolph;                              // molar fraction of each phase
  Real[npMax,nc] xi;                               //fraction of each component of each phase
  Real[npMax] h;                                   //enthalpy [J/mol]
  Real[npMax] vph;                                 //volume [m3/mol]
  ProcessLibrary.PSLMedia.Multiflash.MF mfObject=
      ProcessLibrary.PSLMedia.Multiflash.MF(
      debugLevel,
      mflFile,
      mflFilePath);

  Real u;
  Real v;

protected
   parameter Integer redirectorOutput= ProcessLibrary.PSLMedia.Multiflash.redirectModelicaFormatMessage();

algorithm

  (np,nmolph,xi) :=
    ProcessLibrary.PSLMedia.Multiflash.FlashWithMultipleOutput.calcPTFlashProperties(
    mfObject,
    T,
    p,
    nc,
    npMax,
    nmolin);

  h := ProcessLibrary.PSLMedia.Multiflash.PropertiesOnly.calculateEnthalpy(
    mfObject,
    T,
    p,
    nc,
    nmolin,
    npMax,
    np);

  vph := ProcessLibrary.PSLMedia.Multiflash.PropertiesOnly.calculateVolume(
    mfObject,
    T,
    p,
    nc,
    nmolin,
    npMax,
    np);

  u := (h[1] - p * vph[1])*nmolph[1] + (h[2] - p * vph[2])*nmolph[2];
  v := vph[1]*nmolph[1] + vph[2]*nmolph[2];

  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end MF_pTFlash;

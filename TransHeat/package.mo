within ;
package TransHeat "Package containing models of the project 'TransHeat' and other projects using closed adsorption systems"
  extends Internals.ClassTypes.ModelPackage;

annotation (uses(
    SorpLib(version="1"),
    ModelicaServices(version="3.2.3"),
    TIL(version="3.9.1"),
    TILMedia(version="3.9.1"),
    Modelica(version="3.2.3"),
    ProcessLibrary(version="3")));
end TransHeat;

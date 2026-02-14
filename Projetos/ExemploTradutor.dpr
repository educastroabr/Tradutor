program ExemploTradutor;

uses
  Vcl.Forms,
  UntFrmPrincipal in '..\Furmularios\UntFrmPrincipal.pas' {Form1},
  UntConstantes in '..\Classes\UntConstantes.pas',
  UntCustomExcecao in '..\Classes\UntCustomExcecao.pas',
  UntDialogMessage in '..\Classes\UntDialogMessage.pas',
  UntExcecao in '..\Classes\UntExcecao.pas',
  UntTipos in '..\Classes\UntTipos.pas',
  UntUtil in '..\Classes\UntUtil.pas',
  superdate in '..\Classes\superdate.pas',
  superobject in '..\Classes\superobject.pas',
  supertimezone in '..\Classes\supertimezone.pas',
  supertypes in '..\Classes\supertypes.pas',
  superxmlparser in '..\Classes\superxmlparser.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.

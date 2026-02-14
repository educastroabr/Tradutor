unit UntFrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  TForm1 = class(TForm)
    BitBtn1: TBitBtn;
    Memo1: TMemo;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  Winapi.ActiveX, UntExcecao, UntDialogMessage, UntTipos, UntConstantes, UntUtil;

{$R *.dfm}

procedure TForm1.BitBtn1Click(Sender: TObject);
Const
 cTexto ='"Hello  World"';
Var
 sTextoTraduzido : String;
begin
(************************************************************************************

  A API do Google Translate requer o uso de uma chave de API, que você pode obter em
  https://console.cloud.google.com/apis/dashboard

************************************************************************************)
  try
    CoInitialize(Nil);
    try
       Memo1.Lines.Clear;
       Memo1.Lines.Add('Without JSON (very ugly)');
       Memo1.Lines.Add('');
       sTextoTraduzido := Translate_JSONLess(cTexto, Autodetect, Spanish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONLess(cTexto, English, Chinese_Traditional);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONLess(cTexto, English, German);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONLess(cTexto, English, Danish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONLess(cTexto, English, Portuguese);
       Memo1.Lines.Add(sTextoTraduzido);
       Memo1.Lines.Add('');

       Memo1.Lines.Add('Using the superobject library');
       Memo1.Lines.Add('');
       sTextoTraduzido := Translate_JSONsuperobject(cTexto, Autodetect, Spanish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONsuperobject(cTexto, English, Chinese_Traditional);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONsuperobject(cTexto, English, German);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONsuperobject(cTexto, English, Danish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_JSONsuperobject(cTexto, English, Portuguese);
       Memo1.Lines.Add(sTextoTraduzido);
       Memo1.Lines.Add('');

       Memo1.Lines.Add('Using the DBXJSON unit');
       Memo1.Lines.Add('');
       sTextoTraduzido := Translate_DBXJSON(cTexto, Autodetect, Spanish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_DBXJSON(cTexto, English, Chinese_Traditional);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_DBXJSON(cTexto, English, German);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_DBXJSON(cTexto, English, Danish);
       Memo1.Lines.Add(sTextoTraduzido);
       sTextoTraduzido := Translate_DBXJSON(cTexto, English, Portuguese);
       Memo1.Lines.Add(sTextoTraduzido);
       Memo1.Lines.Add('');
    finally
      CoUninitialize;
    end;
  except
    on E: Exception do
      EExcecao.Excecao(Self,  E);
  end;
end;

end.

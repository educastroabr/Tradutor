unit UntUtil;

interface

uses
  UntTipos;


  /// <summary> Função para retornar valor verdadeiro ou falso de acordo com a condição </summary>
  function  iif(Condicao: Boolean; Verdadeiro, Falso: Variant): Variant;
  /// <summary> Função para retornar Data e Hora padrão </summary>
  function DataHora: TDateTime; overload;
  /// <summary> Função para retornar Data e Hora Web </summary>
  function DataHora(PServidorDateTime: TServidorDateTime): TDateTime; overload;
  /// <summary> Função para retornar o diretório </summary>
  function Diretorio(PDiretorio: TDiretorio = drExecutavel; PPasta: String = ''): String;
  /// <summary> Função para tradução utilizando DBXJSON </summary>
  function Translate_DBXJSON(const Text:String;Source,Dest:TGoogleLanguages):String;
  /// <summary> Função para tradução utilizando superobject </summary>
  function Translate_JSONsuperobject(const Text:String;Source,Dest:TGoogleLanguages):String;
  /// <summary> Função para tradução utilizando JSONLess </summary>
  function Translate_JSONLess(const Text:String;Source,Dest:TGoogleLanguages):String;

implementation

uses
  System.SysUtils, Vcl.Forms, IdSNTP, UntConstantes, msxml, Activex, HTTPApp, Variants,
  StrUtils, System.JSON, DBXJSON, superobject;

function iif(Condicao: Boolean; Verdadeiro, Falso: Variant): Variant;
begin
  if Condicao then
    Result := Verdadeiro
  else
    Result := Falso;
end;

function DataHora: TDateTime;
begin
  Result := DataHora(stWindows);
end;

function DataHora(PServidorDateTime: TServidorDateTime): TDateTime;
Var
  SNTP: TIdSNTP;
begin
  try
    SNTP := TIdSNTP.Create(Nil);
    try
      SNTP.Host   := ServidorDateTime[PServidorDateTime];
      SNTP.Active := True;
      Result      := SNTP.DateTime;
    except
      Result := Now;
    end;
  finally
    SNTP.Disconnect;
    FreeAndNil(SNTP);
  end;
end;

function Diretorio(PDiretorio: TDiretorio; PPasta: String): String;
var
  sPasta: String;
begin
  sPasta := PPasta;
  Result := EmptyStr;
  case PDiretorio of
    drLog: Result := ExtractFilePath(Application.ExeName) +
                     iif(Copy(ExtractFilePath(Application.ExeName),
                              Length(ExtractFilePath(Application.ExeName)), 1) = '\',
                              EmptyStr, '\') + 'Log\';
    drPadrao:
    begin
      if Trim(sPasta) = EmptyStr then
        sPasta := ExtractFilePath(Application.ExeName);
      Result := sPasta;
    end;
    drTemporario:
      begin
        if DirectoryExists(GetEnvironmentVariable('tmp')) = True then
          Result := GetEnvironmentVariable('TMP')
        else if DirectoryExists(GetEnvironmentVariable('temp')) = True then
          Result := GetEnvironmentVariable('TEMP')
        else
          Result := GetEnvironmentVariable('USERPROFILE');
      end;
    drExecutavel: Result := ExtractFilePath(Application.ExeName);
  end;
  Result := Result + iif(Copy(Result, Length(Result), 1) = '\', EmptyStr, '\') +
            iif(Trim(sPasta) = EmptyStr, EmptyStr,
                Trim(sPasta) + iif(Copy(Trim(sPasta), Length(Trim(sPasta)), 1) = '\', EmptyStr, '\'));
  if not DirectoryExists(Result) then
    ForceDirectories(Result);
end;

function Translate_DBXJSON(const Text:String;Source, Dest:TGoogleLanguages):String;
var
  XMLHTTPRequest: IXMLHTTPRequest;
  EncodedRequest: String;
  json          : TJSONObject;
  jPair         : TJSONPair;
  jValue        : TJSONValue;
  Response      : String;
begin
  Result := '';
  if Source=Autodetect then
    EncodedRequest := Format(GoogleTranslateUrlAuto, [GoogleLanguageApiKey, GoogleLanguagesArr[Dest], HTTPEncode(Text)])
  else
    EncodedRequest := Format(GoogleTranslateUrl, [GoogleLanguageApiKey, HTTPEncode(Text), GoogleLanguagesArr[Source], GoogleLanguagesArr[Dest]]);

  XMLHTTPRequest := CoXMLHTTP.Create;
  XMLHTTPRequest.open('GET',  EncodedRequest,  False,  EmptyParam,  EmptyParam);
  XMLHTTPRequest.send('');
  Response := XMLHTTPRequest.responseText;

  if Response<>'' then
  begin
      json    := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(Response), 0) as TJSONObject;
    try
      jPair   := json.Get(0);
      if jPair.JsonString.value='error' then
        //{"error":{"errors":[{"domain":"global", "reason":"invalid", "message":"Invalid Value"}], "code":400, "message":"Invalid Value"}}
        Result := Format('Error Code %s message %s', [TJSONObject(jPair.JsonValue).Get(1).JsonValue.Value, TJSONObject(jPair.JsonValue).Get(2).JsonValue.Value])
      else
      begin
        //{"data":{"translations":[{"translatedText":"Hola a todos", "detectedSourceLanguage":"en"}]}}
        jValue := TJSONArray(TJSONObject(jPair.JsonValue).Get(0).JsonValue).Get(0);
        Result := TJSONObject(jValue).Get(0).JsonValue.Value;
      end;
    finally
       json.Free;
    end;

      Result := HTMLDecode(Result);
  end;
end;

function Translate_JSONsuperobject(const Text:String;Source, Dest:TGoogleLanguages):String;
var
  XMLHTTPRequest: IXMLHTTPRequest;
  EncodedRequest: String;
  Response      : String;
begin
  Result := '';
  if Source=Autodetect then
    EncodedRequest := Format(GoogleTranslateUrlAuto, [GoogleLanguageApiKey, GoogleLanguagesArr[Dest], HTTPEncode(Text)])
  else
    EncodedRequest := Format(GoogleTranslateUrl, [GoogleLanguageApiKey, HTTPEncode(Text), GoogleLanguagesArr[Source], GoogleLanguagesArr[Dest]]);

  XMLHTTPRequest := CoXMLHTTP.Create;
  XMLHTTPRequest.open('GET',  EncodedRequest,  False,  EmptyParam,  EmptyParam);
  XMLHTTPRequest.send('');
  Response := XMLHTTPRequest.responseText;
  if Response<>'' then
  begin
  //{"data":{"translations":[{"translatedText":"Hola a todos", "detectedSourceLanguage":"en"}]}}
    if SO(Response)['error']=nil then
     Result := SO(Response)['data.translations[0].translatedText'].AsString
    else
     //{"error":{"errors":[{"domain":"global", "reason":"invalid", "message":"Invalid Value"}], "code":400, "message":"Invalid Value"}}
     //{"error":{"errors":[{"domain":"global", "reason":"badRequest", "message":"Bad language pair: en|zh-TW"}], "code":400, "message":"Bad language pair: en|zh-TW"}}
     Result := Format('Error Code %d message %s', [SO(Response)['error.code'].AsInteger, SO(Response)['error.message'].AsString]);
     Result := HTMLDecode(Result);
  end;

end;

function Translate_JSONLess(const Text:String;Source, Dest:TGoogleLanguages):String;
const
  TagIOk='{"data":{"translations":[{"translatedText":"';
  TagFOk='"}]}}';
  TagErr='{"error":{"errors":[{';
  TagAut=', "detectedSourceLanguage":"';
var
  XMLHTTPRequest: IXMLHTTPRequest;
  EncodedRequest: String;
  Response      : String;
begin
  Result := EmptyStr;
  if Source=Autodetect then
    EncodedRequest := Format(GoogleTranslateUrlAuto, [GoogleLanguageApiKey, GoogleLanguagesArr[Dest], HTTPEncode(Text)])
  else
    EncodedRequest := Format(GoogleTranslateUrl, [GoogleLanguageApiKey, HTTPEncode(Text), GoogleLanguagesArr[Source], GoogleLanguagesArr[Dest]]);
  XMLHTTPRequest := CoXMLHTTP.Create;
  XMLHTTPRequest.open('GET',  EncodedRequest,  False,  EmptyParam,  EmptyParam);
  XMLHTTPRequest.send('');
  Response := XMLHTTPRequest.responseText;
  if Response<>'' then
  begin
    if StartsStr(TagErr, (Response)) then  //Response  Erro
    begin
      Result := 'Error'
    end
    else
    begin  //Response Ok
      if Source=Autodetect then
      begin
        Result := StringReplace(Response, TagIOk, '', [rfReplaceAll]);
        Result := Copy(Result, 1, Pos(TagAut, Result)-2);
      end
      else
      begin
        Result := StringReplace(Response, TagIOk, '', [rfReplaceAll]);
        Result := StringReplace(Result, TagFOk, '', [rfReplaceAll]);
      end;
    end;
    Result := HTMLDecode(Result);
  end;
end;

end.

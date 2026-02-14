unit UntConstantes;

interface

uses
  UntTipos;

const
  ServidorDateTime : Array [TServidorDateTime] of String = (
                              'time.windows.com', 'pool.ntp.br', 'time.cloudflare.com',
                              'gps.jd.ntp.br', 'a.st1.ntp.br', 'c.st1.ntp.br', 'd.st1.ntp.br',
                              'a.ntp.br', 'b.ntp.br', 'c.ntp.br', 'gps.ntp.br');
  GoogleLanguagesArr : array[TGoogleLanguages] of string =
                      ( 'Autodetect', 'af', 'sq', 'ar', 'eu', 'be', 'bg', 'ca', 'zh-CN', 'zh-TW', 'hr',
                        'cs', 'da', 'nl', 'en', 'et', 'tl', 'fi', 'fr', 'gl',  'de', 'el', 'ht', 'iw',
                        'hi', 'hu', 'is', 'id', 'ga', 'it', 'ja', 'lv', 'lt', 'mk', 'ms', 'mt', 'no',
                        'fa', 'pl', 'pt',  'ro', 'ru', 'sr', 'sk', 'sl', 'es', 'sw', 'sv', 'th', 'tr',
                        'uk', 'vi', 'cy', 'yi');

  (* Apenas demonstração, gerar sua propria chave *)
  GoogleLanguageApiKey   ='AIzaSyDb18pd1IfkYyupC2XUIANcRoB3f9J2DJg';
  GoogleTranslateUrl     ='https://www.googleapis.com/language/translate/v2?key=%s&q=%s&source=%s&target=%s';
  GoogleTranslateUrlAuto ='https://www.googleapis.com/language/translate/v2?key=%s&target=%s&q=%s';

implementation

end.

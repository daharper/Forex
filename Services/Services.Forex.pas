unit Services.Forex;

interface

uses
  Aptus.Core,
  Aptus.Collections.Core;

type
  TExchangeRate = record
    Date: TDateTime;
    Rate: double;
    constructor Create(const aDate: TDateTime; const aRate: double);
  end;


  TForexService = class
  private const
    FeedUrl = 'https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist-90d.xml';
  public
    class function FetchXml: TResult<string>; static;
    class function FetchRates(const aXml: string): TOption<TSequence<TExchangeRate>>; static;
  end;

implementation

uses
  System.SysUtils,
  System.Generics.Collections,
  System.Net.HttpClient,
  Aptus.Conversions,
  Aptus.Xml;

{ TForexService }

{----------------------------------------------------------------------------------------------------------------------}
class function TForexService.FetchRates(const aXml: string): TOption<TSequence<TExchangeRate>>;
var
  scope: TScope;
begin
  Result.SetNone;

  var opt := TXml.Parse(aXml);

  if opt.IsErr then exit;

  var xml  := opt.Value;
  var root := xml.FindElem('Cube');

  if root.IsNone then exit;

  var cube  := root.Value;
  var rates := scope.Owns(TList<TExchangeRate>.Create);

  for var elem in cube.Elems do
  begin
    var gbp := elem.FindElem(
      function(const e: IBvElement): boolean
      begin
        Result := e['currency'] = 'GBP';
      end);

    if gbp.IsNone then continue;

    var datestr := elem['time'];
    var ratestr := gbp.Value['rate'];

    var date := TConvert.ToDate(datestr);
    var rate := TConvert.ToDouble(ratestr);

    if date.IsSome and rate.IsSome then
      rates.Add(TExchangeRate.Create(date.Value, rate.Value));
  end;

  var results : TSequence<TExchangeRate> := rates;

  results := results.SortBy<TDateTime>(
        function(const r: TExchangeRate): TDateTime
        begin
          Result := r.Date;
        end);

  Result.SetSome(results);
end;

{----------------------------------------------------------------------------------------------------------------------}
class function TForexService.FetchXml: TResult<string>;
begin
  try
    var scope: TScope;
    var client := scope.Owns(THTTPClient.Create);

    client.ConnectionTimeout := 10000;
    client.ResponseTimeout := 15000;

    var response := client.Get(FeedUrl);

    if response.StatusCode <> 200 then
    begin
      Result.SetErr('HTTP %d - %s', [response.StatusCode, response.StatusText]);
      exit;
    end;

    var xml := response.ContentAsString(TEncoding.UTF8);

    if xml.Trim.IsEmpty then
    begin
      Result.SetErr('The server returned an empty response');
      exit;
    end;

    Result.SetOk(xml);
  except
    on e: Exception do
      Result.SetErr(e.Message);
  end;
end;


{ TExchangeRate }

{----------------------------------------------------------------------------------------------------------------------}
constructor TExchangeRate.Create(const aDate: TDateTime; const aRate: double);
begin
  Date := aDate;
  Rate := aRate;
end;

end.

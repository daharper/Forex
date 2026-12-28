unit Forms.Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.Grids, Vcl.ExtCtrls, TextEditor, Vcl.StdCtrls,
  System.ImageList, Vcl.ImgList, Vcl.WinXPickers, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart,
  Aptus.Core, Aptus.Collections.Core, Aptus.Dynamic, Aptus.Xml, Services.Forex, VCLTee.Series;

type
  TChartMode = (tmLine, tmPoints);

  TMainForm = class(TForm)
    StatusBar: TStatusBar;
    Panel1: TPanel;
    btnLoad: TButton;
    btnDemo1: TButton;
    pnlDisplay: TPanel;
    RatesGrid: TStringGrid;
    ForexChart: TChart;
    Splitter2: TSplitter;
    pnlCode: TPanel;
    pnlDemo: TPanel;
    Label1: TLabel;
    DelphiEditor: TTextEditor;
    Splitter1: TSplitter;
    pnlXml: TPanel;
    Label2: TLabel;
    XmlEditor: TTextEditor;
    Splitter3: TSplitter;
    RatesSeries: TLineSeries;
    AverageSeries: TLineSeries;
    btnDemo2: TButton;
    btnDemo3: TButton;
    btnDemo4: TButton;
    procedure btnDemo1Click(Sender: TObject);
    procedure btnDemo2Click(Sender: TObject);
    procedure btnDemo3Click(Sender: TObject);
    procedure btnDemo4Click(Sender: TObject);
    procedure btnLoadClick(Sender: TObject);
  private
    fRates: TSequence<TExchangeRate>;

    procedure LoadGrid(const aRates: TSpan<TExchangeRate>);
    procedure LoadChart(const aRates: TSpan<TExchangeRate>);

    procedure ShowDemo(
      const aRates: TSpan<TExchangeRate>;
      const aCode: string;
      const aMode: TChartMode = tmLine;
      const aTitle: string = 'GBP per EUR');

    function GetStatus: string;
    procedure SetStatus(const aValue: string);

    property Status: string read GetStatus write SetStatus;
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses
  System.Generics.Collections,
  System.Math,
  Aptus.Conversions;

{$R *.dfm}

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.btnDemo1Click(Sender: TObject);
const
  Code = '''
    { Most recent 10 rates }

    var selected := fRates
      .SortBy<TDateTime>(
        function(const r: TExchangeRate): TDateTime
        begin
          Result := r.Date;
        end)
      .Reverse
      .Take(10);
    ''';
begin
  var selected := fRates
    .SortBy<TDateTime>(
      function(const r: TExchangeRate): TDateTime
      begin
        Result := r.Date;
      end)
    .Reverse
    .Take(10);

  ShowDemo(selected, Code);
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.btnDemo2Click(Sender: TObject);
const
  Code = '''
    { Rates above average }
    var values := fRates.Map<Double>(
      function(const r: TExchangeRate): Double
      begin
        Result := r.Rate;
      end);

    var source: TSource<Double> := values;
    var average := TCx.Average(source);

    var mean := average.Value;

    var selected := fRates.Select(
      function(const r: TExchangeRate): Boolean
      begin
        Result := r.Rate > mean;
      end);
    ''';
begin
  var values := fRates.Map<Double>(
    function(const r: TExchangeRate): Double
    begin
      Result := r.Rate;
    end);

  var source: TSource<Double> := values;
  var average := TCx.Average(source);

  if average.IsNone then
  begin
    ShowDemo(fRates, Code);
    exit;
  end;

  var mean := average.Value;

  var selected := fRates.Select(
    function(const r: TExchangeRate): Boolean
    begin
      Result := r.Rate > mean;
    end);

  ShowDemo(selected, Code, tmPoints);
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.btnDemo3Click(Sender: TObject);
const
  Code = '''
    { Change in GBP per EUR }

    var changes := fRates
      .SortBy<TDateTime>(
        function(const r: TExchangeRate): TDateTime
        begin
          Result := r.Date;
        end)
      .Pairwise<TExchangeRate>(
        function(const previous, current: TExchangeRate): TExchangeRate
        begin
          Result := TExchangeRate.Create(
            current.Date, current.Rate - previous.Rate);
        end);
    ''';
begin
  var changes := fRates
    .SortBy<TDateTime>(
      function(const r: TExchangeRate): TDateTime
      begin
        Result := r.Date;
      end)
    .Pairwise<TExchangeRate>(
      function(const previous, current: TExchangeRate): TExchangeRate
      begin
        Result := TExchangeRate.Create(
          current.Date, current.Rate - previous.Rate);
      end);

  ShowDemo(changes, Code, tmLine, 'Change in GBP per EUR');
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.btnDemo4Click(Sender: TObject);
const
  Code = '''
    { 5-observation moving average }

    var sorted := fRates.SortBy<TDateTime>(
      function(const r: TExchangeRate): TDateTime
      begin
        Result := r.Date;
      end);

    var span: TSpan<TExchangeRate> := sorted;
    var windows := TCx.Window<TExchangeRate>(span, 5);

    var smoothed := windows.Map<TExchangeRate>(
      function(const window: TSpan<TExchangeRate>): TExchangeRate
      begin
        var values := window.Map<Double>(
          function(const r: TExchangeRate): Double
          begin
            Result := r.Rate;
          end);

        var source: TSource<Double> := values;
        var average := TCx.Average(source);

        Result := TExchangeRate.Create(
          window.LastItem.Date, average.Value);
      end);
    ''';
begin
  var sorted := fRates.SortBy<TDateTime>(
    function(const r: TExchangeRate): TDateTime
    begin
      Result := r.Date;
    end);

  var span: TSpan<TExchangeRate> := sorted;
  var windows := TCx.Window<TExchangeRate>(span, 5);

  var smoothed := windows.Map<TExchangeRate>(
    function(const window: TSpan<TExchangeRate>): TExchangeRate
    begin
      var values := window.Map<Double>(
        function(const r: TExchangeRate): Double
        begin
          Result := r.Rate;
        end);

      var source: TSource<Double> := values;
      var average := TCx.Average(source);

      Result := TExchangeRate.Create(window.LastItem.Date, average.Value);
    end);

  ShowDemo(smoothed, Code, tmLine, 'Moving average');
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.btnLoadClick(Sender: TObject);
var
  scope: TScope;
begin
  Status := 'Loading data';

  var response := TForexService.FetchXml;

  if response.IsErr then
  begin
    StatusBar.SimpleText := response.Error;
    exit;
  end;

  var xml := response.Value;

  XmlEditor.Lines.Text := xml;

  fRates := TForexService.FetchRates(xml);

  btnDemo1.Enabled := true;
  btnDemo2.Enabled := true;
  btnDemo3.Enabled := true;
  btnDemo4.Enabled := true;

  ShowDemo(fRates, 'fRates := TForexService.FetchRates(xml);');
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.ShowDemo(
  const aRates: TSpan<TExchangeRate>;
  const aCode: string;
  const aMode: TChartMode;
  const aTitle: string);
begin
  DelphiEditor.Lines.Text := aCode;

  RatesSeries.Pointer.Visible := aMode = tmPoints;
  RatesSeries.LinePen.Visible := aMode = tmLine;

  LoadGrid(aRates);
  LoadChart(aRates);

  RatesGrid.Cells[1, 0] := aTitle;
  ForexChart.Title.Text.Text := aTitle;
  RatesSeries.Title := aTitle;

  Status := 'Ready.';
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.LoadGrid(const aRates: TSpan<TExchangeRate>);
begin
  RatesGrid.ColCount := 2;
  RatesGrid.RowCount := Max(2, aRates.Count + 1);

  RatesGrid.ColWidths[0] := 150;
  RatesGrid.ColWidths[1] := 150;

  RatesGrid.Cells[0, 0] := 'Date';
  RatesGrid.Cells[1, 0] := 'GBP per EUR';

  RatesGrid.Cells[0, 1] := '';
  RatesGrid.Cells[1, 1] := '';

  var row := 1;

  for var rate in aRates do
  begin
    RatesGrid.Cells[0, row] := FormatDateTime('dd mmm yyyy', rate.Date);
    RatesGrid.Cells[1, row] := FormatFloat('0.00000', rate.Rate);

    Inc(row);
  end;
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.LoadChart(const aRates: TSpan<TExchangeRate>);
begin
  RatesSeries.Clear;
  AverageSeries.Clear;

  if aRates.IsEmpty then exit;

  var sorted := aRates.SortBy<TDateTime>(
    function(const r: TExchangeRate): TDateTime
    begin
      Result := r.Date;
    end);

  var values := sorted.Map<Double>(
    function(const r: TExchangeRate): Double
    begin
      Result := r.Rate;
    end);

  var source: TSource<Double> := values;
  var average := TCx.Average(source);

  for var rate in sorted do
    RatesSeries.AddXY(rate.Date, rate.Rate);

  if average.IsSome then
  begin
    AverageSeries.AddXY(sorted.FirstItem.Date, average.Value);
    AverageSeries.AddXY(sorted.LastItem.Date, average.Value);
  end;
end;

{----------------------------------------------------------------------------------------------------------------------}
function TMainForm.GetStatus: string;
begin
  Result := StatusBar.SimpleText;
end;

{----------------------------------------------------------------------------------------------------------------------}
procedure TMainForm.SetStatus(const aValue: string);
begin
  StatusBar.SimpleText := aValue;
end;

end.

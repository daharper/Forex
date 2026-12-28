program Forex;

uses
  Vcl.Forms,
  Forms.Main in 'Forms\Forms.Main.pas' {MainForm},
  Vcl.Themes,
  Vcl.Styles,
  Services.Forex in 'Services\Services.Forex.pas',
  Aptus.Collections.Core in 'Aptus\Aptus.Collections.Core.pas',
  Aptus.Core in 'Aptus\Aptus.Core.pas',
  Aptus.Dynamic in 'Aptus\Aptus.Dynamic.pas',
  Aptus.Xml in 'Aptus\Aptus.Xml.pas',
  Aptus.Reflection in 'Aptus\Aptus.Reflection.pas',
  Aptus.Conversions in 'Aptus\Aptus.Conversions.pas',
  Aptus.Text in 'Aptus\Aptus.Text.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Forex';
  TStyleManager.TrySetStyle('Windows11 Polar Dark');
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.

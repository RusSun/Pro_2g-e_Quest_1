{ KOL MCK } // Do not remove this line!
{$DEFINE KOL_MCK}

program test;

uses
KOL,
  unit1 in 'unit1.pas' {Form1};

{$R *.res}

{$R quest.RES}
//{$R Form1_Toolbar1.res}
//{$R test.res}
//{$R WinXP.res}

begin // PROGRAM START HERE -- Please do not remove this comment

{$IF Defined(KOL_MCK)} {$I test_0.inc} {$ELSE}

  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;

{$IFEND}

end.

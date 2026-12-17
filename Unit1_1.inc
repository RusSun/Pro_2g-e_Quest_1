{ KOL MCK } // Do not remove this line!
const TB4 = 1;


procedure NewForm1( var Result: PForm1; AParent: PControl );
begin

  {$IFDEF KOLCLASSES}
  Result := PForm1.Create;
  {$ELSE OBJECTS}
  New( Result, Create );
  {$ENDIF KOL CLASSES/OBJECTS}
  Result.Form := NewForm( AParent, 'Программа тестирования' ).SetPosition( 8, 8 );
  Result.Form.Add2AutoFree( Result );
    Result.Form.SetClientSize( 725, 494 );
    Result.Form.Font.FontHeight := -11;
    Result.Form.SimpleStatusText := ''' ''';
      Result.Form.OnShow := Result.KOLFormShow;

    Result.Timer1 := NewTimer( 2000 );
  Result.Form.Add2AutoFree( Result.Timer1 );
      Result.Timer1.OnTimer := Result.Timer1Timer;
    Result.LblEff1 := NewLabelEffect( Result.Form, 'С', 0 ).SetPosition( 56, 248 ).SetSize( 97, 129 );
    Result.LblEff1.Ctl3D := False;
    Result.LblEff1.HasBorder := FALSE;
    Result.LblEff1.Font.Color := TColor(clRed);
    Result.LblEff1.Font.FontHeight := -88;
    Result.LblEff1.Font.FontName := 'TimesNewRoman';
    Result.LblEff1.Font.FontOrientation := 174;
    Result.LblEff1.TextAlign := KOL.taLeft;
    Result.LblEff1.DoubleBuffered := True;
    Result.LblEff2 := NewLabelEffect( Result.Form, 'Т', 0 ).SetPosition( 152, 248 ).SetSize( 82, 129 );
    Result.LblEff2.Ctl3D := False;
    Result.LblEff2.HasBorder := FALSE;
    Result.LblEff2.Font.Color := TColor(clRed);
    Result.LblEff2.Font.FontHeight := -88;
    Result.LblEff2.Font.FontName := 'TimesNewRoman';
    Result.LblEff2.Font.FontOrientation := -135;
    Result.LblEff2.TextAlign := KOL.taLeft;
    Result.LblEff2.DoubleBuffered := True;
    Result.LblEff3 := NewLabelEffect( Result.Form, 'А', 0 ).SetPosition( 240, 272 ).SetSize( 83, 129 );
    Result.LblEff3.Ctl3D := False;
    Result.LblEff3.HasBorder := FALSE;
    Result.LblEff3.Font.Color := TColor(clRed);
    Result.LblEff3.Font.FontHeight := -88;
    Result.LblEff3.Font.FontName := 'TimesNewRoman';
    Result.LblEff3.Font.FontOrientation := -135;
    Result.LblEff3.TextAlign := KOL.taLeft;
    Result.LblEff3.DoubleBuffered := True;
    Result.LblEff4 := NewLabelEffect( Result.Form, 'Р', 0 ).SetPosition( 321, 304 ).SetSize( 89, 129 );
    Result.LblEff4.Ctl3D := False;
    Result.LblEff4.HasBorder := FALSE;
    Result.LblEff4.Font.Color := TColor(clRed);
    Result.LblEff4.Font.FontHeight := -88;
    Result.LblEff4.Font.FontName := 'TimesNewRoman';
    Result.LblEff4.Font.FontOrientation := -186;
    Result.LblEff4.TextAlign := KOL.taLeft;
    Result.LblEff4.DoubleBuffered := True;
    Result.LblEff5 := NewLabelEffect( Result.Form, 'Т', 0 ).SetPosition( 384, 357 ).SetSize( 121, 129 );
    Result.LblEff5.Ctl3D := False;
    Result.LblEff5.HasBorder := FALSE;
    Result.LblEff5.Font.Color := TColor(clRed);
    Result.LblEff5.Font.FontHeight := -88;
    Result.LblEff5.Font.FontName := 'TimesNewRoman';
    Result.LblEff5.Font.FontOrientation := -255;
    Result.LblEff5.TextAlign := KOL.taLeft;
    Result.LblEff5.DoubleBuffered := True;
    Result.QuestionLabel := NewLabel( Result.Form, 'Label1' ).SetPosition( 2, 30 ).SetSize( 721, 19 ).MakeWordWrap;
    Result.QuestionLabel.Font.Color := TColor(clOlive);
    Result.QuestionLabel.Font.FontStyle := [ fsBold ];
    Result.QuestionLabel.Font.FontHeight := -16;
    Result.QuestionLabel.Font.FontName := 'TimesNewRoman';
    Result.QuestionLabel.Visible := False;
      {$R Form1_Toolbar1.res}
    Result.Toolbar1 := NewToolbar( Result.Form, caTop, [], LoadMappedBitmapEx( Result, hInstance, 'FORM1_TBBMP5000', [ clFuchsia, Color2RGB( clBtnFace ) ] ), [ '-', '', '-', '-' ], [ 0 ]  ).SetAlign ( caTop );
      {$IFDEF USE_GRUSH}
      ToolbarSetTooltips( Result.Toolbar1, Result.Toolbar1.TBIndex2Item( 0 ), [ '', 'Запустить', '', '' ] );
      {$ELSE}
      Result.Toolbar1.TBSetTooltips( Result.Toolbar1.TBIndex2Item( 0 ), [ '', 'Запустить', '', '' ] );
      {$ENDIF}
    Result.PB := NewPaintBox( Result.Form ).SetAlign ( caClient );
    Result.PB.Transparent := True;
      Result.PB.OnClick := Result.PBClick;
      Result.PB.OnMouseMove := Result.PBMouseMove;
      Result.PB.OnPaint := Result.PBPaint;
    Result.Form.CenterOnParent.CanResize := False;
    Result.Form.Perform( WM_INITMENU, 0, 0 );
    Result.KOLFormFormCreate( Result );

end;


{ KOL MCK } // Do not remove this line!
{$DEFINE KOL_MCK}
unit unit1;

interface
             // KOL, JpegObj
{$IFDEF KOL_MCK}
uses Windows, Messages, KOL {$IF Defined(KOL_MCK)}{$ELSE}, mirror, Classes, Controls, mckCtrls,  mckObjs, Graphics {$IFEND (place your units here->)};
{$ELSE}
{$I uses.inc}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, mirror;
{$ENDIF}
type StatQ = (b00,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,
b15,b16,b17,b18,b19,b20,b21,b22,b23,b24,b25,b26,b27,b28);
//type Razvilka = (Puty,Tupik);
type
  {$IF Defined(KOL_MCK)}
  {$I MCKfakeClasses.inc}
  {$IFDEF KOLCLASSES} {$I TForm1class.inc} {$ELSE OBJECTS} PForm1 = ^TForm1; {$ENDIF CLASSES/OBJECTS}
  {$IFDEF KOLCLASSES}{$I TForm1.inc}{$ELSE} TForm1 = object(TObj) {$ENDIF}
    Form: PControl;
  {$ELSE not_KOL_MCK}
  TForm1 = class(TForm)
  {$IFEND KOL_MCK}
    KOLProj: TKOLProject;
    KOLForm: TKOLForm;
    Toolbar1: TKOLToolbar;
    KOLApplet1: TKOLApplet;
    QuestionLabel: TKOLLabel;
    PB: TKOLPaintBox;
    LblEff1: TKOLLabelEffect;
    LblEff2: TKOLLabelEffect;
    LblEff3: TKOLLabelEffect;
    LblEff4: TKOLLabelEffect;
    LblEff5: TKOLLabelEffect;
    Timer1: TKOLTimer;
    procedure Timer1Timer(Sender: PObj);
    procedure PBClick(Sender: PObj);
    procedure PBMouseMove(Sender: PControl; var Mouse: TMouseEventData);
    procedure PBPaint(Sender: PControl; DC: HDC);
    procedure Toolbar1TB1Click(Sender: PControl; BtnID: Integer);
    procedure KOLFormShow(Sender: PObj);
    procedure Toolbar1TB2Click(Sender: PControl; BtnID: Integer);
    procedure Toolbar1TB4Click(Sender: PControl; BtnID: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure CaseofInxOfOtv;
  end;
 
var
  Form1 {$IF Defined(KOL_MCK)} : PForm1 {$ELSE} : TForm1 {$IFEND} ;
  Jpg: pJpeg;
  ResStream: PStream;

  IndexOfOtvetov: Integer;

  Prav_Otvety: Integer;
  NePrav_Otvety: Integer;

  X,Y: Integer;
  x_v, y_v: Integer; //x, y Vopros картинки вопроса
  StatVoprosa:StatQ;
  //StatPuty:Razvilka;

{$IFDEF KOL_MCK}procedure NewForm1( var Result: PForm1; AParent: PControl );{$ENDIF}

 implementation
{$IF Defined(KOL_MCK)}{$I Unit1_1.inc}{$ELSE}{$R *.DFM}{$IFEND}
function CheckRect( Left, Top, Right, Bottom: Integer ): boolean;
begin
result:=false;
    if (x>Left) and (x<Right) then
     if (y>Top) and (y<Bottom) then result:= true
end;
procedure ResLoad (Str:pchar);
begin
JPG := NewJpeg;
JPG.Bitmap := NewBitmap(1, 1);

ResStream := NewMemoryStream;
Resource2Stream(ResStream, Hinstance,pchar(Str),'PIC');
ResStream.Position := 0;
  JPG.LoadFromStream(ResStream);
 ResStream.Free;
end;
procedure TForm1.KOLFormShow(Sender: PObj);
begin
Form.StatusText[0]:=pchar('');
Form.StatusText[1]:=pchar('');
Form.StatusText[2]:=pchar('');
//QuestionLabel.Text :='    Для запуска теста, пожалуйста, нажмите кнопку с желтыми кубиками )';



//jpg.LoadFromFile('Старт1.jpg');
 ResLoad ('1N');
 // Form.StatusText[3]:=pchar('1N');  
 form.Add2AutoFree(JPG);
IndexOfOtvetov:= 0;
x_v:= 330;
y_v:= 5;
//для старта и финиша  Canvas.Handle,330,5);
StatVoprosa:= b0;
Prav_Otvety:= 0; //счётчик верных ответов
NePrav_Otvety:= 0; //счётчик ошибок
end;

procedure TForm1.PBClick(Sender: PObj);
begin
Form.StatusText[0]:=pchar('X = ' + Int2Str(X) + ' : Y = ' + Int2Str(Y) );
//Form1.PB.Canvas.pixels[476,127]:=clred;
{if (x>434) and (x<528) then
   if (y>79) and (y<188) then begin
                                            inc(IndexOfOtvetov);
                                            form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
                                              end;
                                               }
Case StatVoprosa of
    b0:begin
    (* if (x>434) and (x<528) then
     if (y>79) and (y<188) then *)
    if CheckRect(434,79,528,188) then  //Left, Top, Right, Bottom
                                      begin
                                            inc(IndexOfOtvetov);
                                            //form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
   StatVoprosa:=b1
                                  end;   //Первый вопрос
        end;
        
   b1:begin
       if CheckRect(399, 215, 603, 264) then //не правильный ответ "петля"
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b15; //ошибка в пути
         IndexOfOtvetov:= 2; //Не правильный ответ = "Петля"
       end;
            if CheckRect(399, 282, 614, 328) then //второй верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b2;
         IndexOfOtvetov:= 3 //Ответ на вопрос
       end;
      end;
   b2:begin
       if CheckRect(235, 222, 448, 278) then //не правильный ответ "петля"
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b16; //ошибка в пути
         IndexOfOtvetov:= 4;
       end;
            if CheckRect(236, 297, 448, 348) then //третий верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b3;
         IndexOfOtvetov:= 5
       end;
      end;
   b3:begin
       if CheckRect(226, 239, 448, 297) then //четвёртый верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b4;
         IndexOfOtvetov:= 6
       end;
       if CheckRect(226, 306, 448, 355) then //не правильный ответ "петля"
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b17; //ошибка в пути
         IndexOfOtvetov:= 7;
       end;
            
      end;
  b4:begin 
       if CheckRect(226, 208, 446, 290) then //пятый верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b5;
         IndexOfOtvetov:= 8
       end;
       if CheckRect(226, 293, 446, 355) then //не правильный ответ "петля"
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b18; //ошибка в пути
         IndexOfOtvetov:= 9;
       end;

      end;
  b5:begin
       if CheckRect(231, 200, 456, 260) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b19; //ошибка в пути
         IndexOfOtvetov:= 11
       end;
       if CheckRect(231, 275, 458, 348) then//шестой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b6;
         IndexOfOtvetov:= 10
       end;

      end;
    b6:begin
       if CheckRect( 223, 254, 456, 304 ) then//седьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b7;
         IndexOfOtvetov:= 12
       end;
       if CheckRect(223, 309, 458, 355) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b20; //ошибка в пути
         IndexOfOtvetov:= 13
       end;

      end;
  b7:begin
       if CheckRect(230, 223, 454, 280) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b21; //ошибка в пути
         IndexOfOtvetov:= 15
       end;
       if CheckRect(230, 290, 458, 355 ) then//шестой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b8;
         IndexOfOtvetov:= 14
       end;

      end;
  b8:begin
     if CheckRect( 230,215, 454, 280 ) then//седьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b9;
         IndexOfOtvetov:= 16
       end;
       if CheckRect( 230,284, 458, 355 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b22; //ошибка в пути
         IndexOfOtvetov:= 17
       end;


      end;
  b9:begin
         if CheckRect( 225, 225, 454, 290 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b23; //ошибка в пути
         IndexOfOtvetov:= 19
       end;
       if CheckRect( 225, 300, 446, 355 ) then//седьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b10;
         IndexOfOtvetov:= 18
       end;
   


      end;
  b10:begin
        if CheckRect( 230, 233, 454, 290 ) then//восьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b11;
         IndexOfOtvetov:= 20
       end;

       if CheckRect( 230, 298, 454, 355 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b24; //ошибка в пути
         IndexOfOtvetov:= 21
       end;

      end;
  b11:begin
     if CheckRect( 230, 210, 454, 275 ) then//девятый верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b12;
         IndexOfOtvetov:= 22
       end;

       if CheckRect( 230, 282, 454, 342 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b25; //ошибка в пути
         IndexOfOtvetov:= 23
       end;

  end;
  b12:begin
       if CheckRect( 230, 210, 454, 275 ) then//деcятый верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b13;
         IndexOfOtvetov:= 24
       end;

       if CheckRect( 230, 282, 454, 342 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b26; //ошибка в пути
         IndexOfOtvetov:= 25
       end;
  end;
  b13:begin
    if CheckRect( 230, 225, 456, 285 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b27; //ошибка в пути
         IndexOfOtvetov:= 27
       end;
        if CheckRect( 230, 291, 456, 348 ) then//одиннадцатый верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b14;
         IndexOfOtvetov:= 26
       end;
  end;
    b14:begin
    if CheckRect( 230, 225, 456, 285 ) then//"Конец задания" верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b00;
         IndexOfOtvetov:= 28 ;
//PB.Update;
PB.Invalidate
       end;
    if CheckRect( 230, 291, 456, 348 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b28; //ошибка в пути
         IndexOfOtvetov:= 29
       end;

  end;
      //здесь логика ошибок!!! "Петли"
   b15:begin
      //кнопка возврата в 2ое окно
          if CheckRect(71, 138, 244, 206) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 1;
            StatVoprosa:=b1;
           end;
      end;
   b16:begin
     //кнопка возврата в 3е окно
          if CheckRect(71, 150, 238, 214) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 3;
            StatVoprosa:=b2;
           end;
     end;
   b17:begin
     //кнопка возврата в 4е окно
          if CheckRect(71, 142, 250, 208) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 5;
            StatVoprosa:=b3;
           end;
     end;
     b18:begin
     //кнопка возврата в 5е окно (23 в 15ть)
          if CheckRect(71, 142, 250, 212) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 6;
            StatVoprosa:=b4;
           end;
     end;
     b19:begin
          //кнопка возврата в 6е окно (23 в 15ть)
          if CheckRect(71, 142, 250, 212) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 8;
            StatVoprosa:=b5;
           end;
     end;
     b20:begin
     //кнопка возврата в 6е окно (11 в 22ва)
         if CheckRect(71, 142, 250, 212) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 10;
            StatVoprosa:=b6;
           end;
     end;
     b21:begin
     //кнопка возврата в 6е окно (5 в 20ое)
         if CheckRect(55, 140, 226, 204) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 12;
            StatVoprosa:=b7;
           end;
     end;
     b22:begin
     //кнопка возврата в 6е окно (21 в 29ый)
     if CheckRect(59, 152, 225, 214) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 14;
            StatVoprosa:=b8;
           end;
     end;
      b23:begin
     //кнопка возврата в 7ое окно (30 в 18ый)
     if CheckRect(62, 130, 228, 192) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 16;
            StatVoprosa:=b9;
           end;
      end;
      b24:begin
      //кнопка возврата в 8ое окно (28 в 6ой)
      if CheckRect(62, 140, 228, 204) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 18;
            StatVoprosa:=b10;
           end;
      end;
       b25:begin
      //кнопка возврата в 9ое окно (19 в 8ой)
      if CheckRect(77, 150, 244, 213) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 20;
        StatVoprosa:=b11;
       end;
      end;

      b26:begin
      //кнопка возврата в 10ое окно (7ого в 27ой)
      if CheckRect(57, 136, 227, 205) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 22;
        StatVoprosa:=b12;
       end;
      end;
      b27:begin
       //кнопка возврата в 11ое окно (26ого в 4ое)
       if CheckRect(53, 124, 227, 189) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 24;
        StatVoprosa:=b13;
       end;
      end;
      b28:begin
      //кнопка возврата в 12ое окно (7ого в 27ое)
      if CheckRect(53, 124, 227, 194) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 26;
        StatVoprosa:=b14;
       end;
      end;
end;//end of case StatVoprosa
form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
CaseofInxOfOtv;
end;
procedure TForm1.CaseofInxOfOtv; //Внешний вид (картинка) отображение
begin
  case IndexOfOtvetov of
    1:begin //стартовый
    Form1.LblEff1.Visible:=False;
    Form1.LblEff2.Visible:=False;
    Form1.LblEff3.Visible:=False;
    Form1.LblEff4.Visible:=False;
    Form1.LblEff5.Visible:=False;
    x_v:= PB.Width div 5;
    y_v:= PB.Height div 5;
   // Form.Caption:=pchar('X = ' + Int2Str(x_v) + ' : Y = ' + Int2Str(y_v) );
  (*  jpg.LoadFromFile('n1.JPG'); *)
  ResLoad ('3N');//3N Pic "n1.jpg"
    //PB.Update;
    PB.Invalidate
      end;
       2:begin //ответ "петля" во втором
    x_v:= 5;
    y_v:= 5;
 //   jpg.LoadFromFile('n2.1.JPG');
  ResLoad ('4N');//4N Pic "n2.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    3:begin //ответ Второй вопрос
    x_v:= 5;
    y_v:= 5;
   // jpg.LoadFromFile('n2.2.JPG');
    ResLoad ('5N');//5N Pic "n2.2.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    4:begin //ответ "петля" в третьем вопросе
       x_v:= 5;
       y_v:= 5;
       //jpg.LoadFromFile('n3.1.1JPG');
    ResLoad ('6N');//6N Pic "n3.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    5:begin //ответ Третий вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n3.2.JPG');
    ResLoad ('7N');
    //PB.Update;
    PB.Invalidate
         end;
    6:begin //ответ Четвёртый вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n4.1.JPG');
    ResLoad ('8N');//8N Pic "n4.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    7:begin //ответ "петля" в четвёртом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n4.2.JPG');
      ResLoad ('9N');//9N Pic "n4.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
    8:begin //ответ Пятый вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n5.1.JPG');
    ResLoad ('10N');//10N Pic "n5.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    9:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n5.2.JPG');
     ResLoad ('11N');//11N Pic "n5.2.jpg"

  //PB.Update;
  PB.Invalidate
       end;
  10:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n6.1.JPG');
     ResLoad ('12N');//12N Pic "n6.1.jpg"
  //PB.Update;
  PB.Invalidate
       end;
    11:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n6.2.JPG');
    ResLoad ('13N');//13N Pic "n6.2.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    12:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n7.1.JPG');
    ResLoad ('14N');//14N Pic "n7.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    13:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n7.2.JPG');
     ResLoad ('15N');//15N Pic "n7.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
    15:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n8.2.JPG');
     ResLoad ('17N');///17N Pic "n8.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
    14:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n8.1.JPG');
      ResLoad ('16N');//16N Pic "n8.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    16:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n9.1.JPG');
     ResLoad ('18N');//18N Pic "n9.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    17:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n9.3.JPG');
     ResLoad ('19N');//19N Pic "n9.3.jpg"
  //PB.Update;
  PB.Invalidate
       end;
  19:begin //ответ "петля" в седьмом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n10.2.JPG');
     ResLoad ('21N');//21N Pic "n10.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
  18:begin //ответ Седьмой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n10.1.JPG');
    ResLoad ('20N');//20N Pic "n10.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
    20:begin //ответ Восьмой вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n11.1.JPG');
    ResLoad ('22N');//22N Pic "n11.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
     21:begin //ответ "петля" в восьмом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n11.2.JPG');
     ResLoad ('23N');//23N Pic "n11.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
      22:begin //ответ Девятый вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n12.1.JPG');
    ResLoad ('24N');//24N Pic "n12.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
     23:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n12.2.JPG');
     ResLoad ('25N');//25N Pic "n12.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
   24:begin //ответ Девятый вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n13.1.JPG');
    ResLoad ('26N');//26N Pic "n13.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
     25:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n13.2.JPG');
      ResLoad ('27N');//27N Pic "n13.2.jpg"

  //PB.Update;
  PB.Invalidate
       end;
   27:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n14.2.JPG');
       ResLoad ('29N'); //29N Pic "n14.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
     26:begin //ответ Десятый вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n14.1.JPG');
     ResLoad ('28N');//28N Pic "n14.1.jpg"
    //PB.Update;
    PB.Invalidate
         end;
        28:begin //ответ Конец Задания верно вопрос
    x_v:= 5;
    y_v:= 5;
    //jpg.LoadFromFile('n15.1.JPG');
    ResLoad ('30N');//30N Pic "n15.1.jpg"
    //PB.Update;
    PB.Invalidate;
    //sleep(1000);
     Form1.Timer1.Enabled:= True;
         if CheckRect(350, 31, 573, 248) then Applet.Close
         end;
       29:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
     //jpg.LoadFromFile('n15.2.JPG');
     ResLoad ('31N');//31N Pic "n15.2.jpg"
  //PB.Update;
  PB.Invalidate
       end;
  end;//end of case IndexOfOtvetov
end;
procedure TForm1.PBMouseMove(Sender: PControl; var Mouse: TMouseEventData);
begin
Form.StatusText[0]:=pchar('X = ' + Int2Str(Mouse.X) + ' : Y = ' + Int2Str(Mouse.Y) );
X:=Mouse.X;
Y:=Mouse.Y;
end;

procedure TForm1.PBPaint(Sender: PControl; DC: HDC);
begin
//jpg.LoadFromFile(PicNamePuth);
SetStretchBltMode(PB.Canvas.Handle,MAXSTRETCHBLTMODE);
//Jpg.StretchDraw(Sender.Canvas.Handle, Sender.ClientRect);

Jpg.Draw(Sender.Canvas.Handle, x_v, y_v); //для старта и финиша  Canvas.Handle,330,5);
PB.Canvas.Brush.Color:=clbtnface;
PB.Canvas.RequiredState( brushvalid );
PB.canvas.Brush.Color := clRed;
(*PB.canvas.FrameRect( MakeRect( 230, 225, 456, 285 ) ); *)
//PB.canvas.FrameRect( MakeRect( 248, 225, 468, 285 ) );
//PB.canvas.FrameRect( MakeRect( 230, 210, 454, 275 ) );
//PB.canvas.FrameRect( MakeRect( 230, 233, 454, 290 ) );
//PB.canvas.FrameRect( MakeRect( 230,215, 454, 280 ) );
//PB.canvas.FrameRect( MakeRect( 230, 223, 454, 280 ) );
//PB.canvas.FrameRect( MakeRect( 223, 254, 456, 304 ) );
//PB.canvas.FrameRect( MakeRect( 231, 200, 456, 260 ) );
//PB.canvas.FrameRect( MakeRect( 226, 208, 446, 290 ) );
//PB.canvas.FrameRect( MakeRect( 226, 239, 448, 297 ) );
//PB.canvas.FrameRect( MakeRect( 235, 222, 448, 278 ) );
//PB.canvas.FrameRect( MakeRect( 399, 215, 603, 264 ) );

PB.canvas.Brush.Color := clBlue;
(*PB.canvas.FrameRect( MakeRect( 230, 291, 456, 348 ) ); *)
//PB.canvas.FrameRect( MakeRect( 248, 291, 468, 348 ) );
//PB.canvas.FrameRect( MakeRect( 230, 282, 454, 342 ) );
//PB.canvas.FrameRect( MakeRect( 230, 298, 454, 355 ) );
//PB.canvas.FrameRect( MakeRect( 225, 300, 446, 355 ) );
//PB.canvas.FrameRect( MakeRect( 230,284, 458, 355 ) );
//PB.canvas.FrameRect( MakeRect( 230, 290, 458, 355 ) );
//PB.canvas.FrameRect( MakeRect( 223, 309, 458, 355 ) );
//PB.canvas.FrameRect( MakeRect( 231, 275, 458, 348 ) );
//PB.canvas.FrameRect( MakeRect( 226, 293, 446, 355 ) );
//PB.canvas.FrameRect( MakeRect( 226, 306, 448, 355 ) );
//PB.canvas.FrameRect( MakeRect( 236, 297, 448, 348 ) );

PB.canvas.Brush.Color := clGreen;
//PB.canvas.FrameRect( MakeRect(350, 31, 573, 248 ) ); // Выход
(*PB.canvas.FrameRect( MakeRect(53, 124, 227, 194 ) ); *)
//PB.canvas.FrameRect( MakeRect(53, 124, 227, 189 ) );
//PB.canvas.FrameRect( MakeRect(57, 136, 227, 205 ) );
//PB.canvas.FrameRect( MakeRect(77, 150, 244, 213 ) );
//B.canvas.FrameRect( MakeRect(62, 140, 228, 204 ) );
//PB.canvas.FrameRect( MakeRect(62, 130, 228, 192 ) );
//PB.canvas.FrameRect( MakeRect(59, 152, 225, 214 ) );
//PB.canvas.FrameRect( MakeRect(55, 140, 226, 204 ) );
//PB.canvas.FrameRect( MakeRect( 71, 142, 250, 212 ) );
//PB.canvas.FrameRect( MakeRect( 71, 142, 250, 208 ) );
//PB.canvas.FrameRect( MakeRect( 71, 150, 238, 214 ) );
//PB.canvas.FrameRect( MakeRect( 71, 138, 244, 206 ) );

//Jpg.DrawTransparent( Sender.Canvas.Handle, 0, 0, clwhite );
end;

procedure TForm1.Timer1Timer(Sender: PObj);
begin
            Form1.LblEff1.Visible:=True;
            Form1.LblEff2.Visible:=True;
            Form1.LblEff3.Visible:=True;
            Form1.LblEff4.Visible:=True;
            Form1.LblEff5.Visible:=True;

             x_v:= 330;
              y_v:= 5;

        Form1.LblEff1.Caption:= 'Ф';
         Form1.LblEff2.Caption:= 'И';
         Form1.LblEff3.Caption:= 'Н';
         Form1.LblEff4.Caption:= 'И';
         Form1.LblEff5.Caption:= 'Ш';

         //jpg.LoadFromFile('Финиш1.jpg');
          ResLoad ('2N');//2N Pic "Финиш1.jpg"
         PB.Invalidate;
         Form1.Timer1.Enabled:=false;
end;

procedure TForm1.Toolbar1TB1Click(Sender: PControl; BtnID: Integer);
begin
Form1.LblEff1.Caption:= 'Ф';
Form1.LblEff2.Caption:= 'И';
Form1.LblEff3.Caption:= 'Н';
Form1.LblEff4.Caption:= 'И';
Form1.LblEff5.Caption:= 'Ш';            
  ResLoad ('2N');//2N Pic "Финиш1.jpg"
//jpg.LoadFromFile('Финиш1.jpg');

//PB.Update;
PB.Invalidate
end;

procedure TForm1.Toolbar1TB2Click(Sender: PControl; BtnID: Integer);
begin
QuestionLabel.Caption:='';
MsgOk('Запуск теста')
end;

procedure TForm1.Toolbar1TB4Click(Sender: PControl; BtnID: Integer);
begin
Applet.Close
end;

end.

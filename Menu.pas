unit Menu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls;

type
  TForm3 = class(TForm)
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

uses Funciona, Funcoes;

{$R *.DFM}

procedure TForm3.SpeedButton1Click(Sender: TObject);
begin
        form2.ShowModal;
end;

procedure TForm3.SpeedButton2Click(Sender: TObject);
begin
        form1.ShowModal;
end;

end.


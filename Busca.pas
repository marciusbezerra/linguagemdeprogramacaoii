unit Busca;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TForm4 = class(TForm)
    SpeedButton1: TSpeedButton;
    Label1: TLabel;
    Edit1: TEdit;
    procedure SpeedButton1Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

uses Funciona;

{$R *.DFM}

procedure TForm4.SpeedButton1Click(Sender: TObject);
begin
     close;
end;

procedure TForm4.Edit1Change(Sender: TObject);
begin
     form1.tblFuncionarios.IndexName := 'xNome';
     form1.tblFuncionarios.FindNearest([edit1.text]);
end;

end.

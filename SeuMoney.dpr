program SeuMoney;

uses
  Forms,
  Menu in 'Menu.pas' {Form1},
  Funcoes in 'Funcoes.pas' {Form2},
  Funciona in 'Funciona.pas' {Form3},
  Busca in 'Busca.pas' {Form4},
  Ficha in 'Ficha.pas' {frmFicha: TQuickRep};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TfrmFicha, frmFicha);
  Application.Run;
end.

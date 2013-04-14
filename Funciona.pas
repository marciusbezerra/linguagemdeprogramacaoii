unit Funciona;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, Buttons, ExtCtrls, Db, DBTables, StdCtrls, Mask;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    cmdIncluir: TSpeedButton;
    cmdExcluir: TSpeedButton;
    cmdSalvar: TSpeedButton;
    cmdCancelar: TSpeedButton;
    Navegador: TDBNavigator;
    dsFuncionarios: TDataSource;
    tblFuncionarios: TTable;
    tblFuncionariosMatricula: TAutoIncField;
    tblFuncionariosNome: TStringField;
    tblFuncionariosFuncao: TIntegerField;
    tblFuncionariosSalario: TCurrencyField;
    tblFuncionariosHorasTrabalhadas: TFloatField;
    tblFuncionariosInss: TFloatField;
    tblFuncionariosSalarioBruto: TCurrencyField;
    tblFuncionariosSalarioLiquido: TCurrencyField;
    Label1: TLabel;
    txtMatricula: TDBEdit;
    Label2: TLabel;
    txtNome: TDBEdit;
    Label3: TLabel;
    cmbFuncao: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label6: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    txtSalHora: TDBEdit;
    txtHorasTrab: TDBEdit;
    txtINSS: TDBEdit;
    Label8: TLabel;
    txtSalLiquido: TDBEdit;
    Label7: TLabel;
    txtSalBruto: TDBEdit;
    dsListFuncoes: TDataSource;
    tbllistFuncoes: TTable;
    cmdNova: TSpeedButton;
    cmdBusca: TSpeedButton;
    cmdFicha: TSpeedButton;
    tblFuncionariosFuncaoNome: TStringField;
    procedure cmdIncluirClick(Sender: TObject);
    procedure cmdExcluirClick(Sender: TObject);
    procedure cmdSalvarClick(Sender: TObject);
    procedure cmdCancelarClick(Sender: TObject);
    procedure ModoPronto(DataSet: TDataSet);
    procedure ModoEdicao(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure tblFuncionariosCalcFields(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tblFuncionariosBeforePost(DataSet: TDataSet);
    procedure cmdNovaClick(Sender: TObject);
    procedure cmdBuscaClick(Sender: TObject);
    procedure cmdFichaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Funcoes, Busca, Ficha;

{$R *.DFM}

procedure TForm1.cmdIncluirClick(Sender: TObject);
begin
        txtnome.SetFocus;
        tblfuncionarios.Insert;
end;

procedure TForm1.cmdExcluirClick(Sender: TObject);
var
        x1, x2 : pchar;
begin
x1 := pchar('Deseja excluir a matrícula ' + tblFuncionariosMatricula.AsString + '?');
x2 := pchar(caption);
if messagebox(handle,x1,x2,mb_yesno) = id_yes then
        tblfuncionarios.Delete;
end;

procedure TForm1.cmdSalvarClick(Sender: TObject);
begin
        tblfuncionarios.Post;
end;

procedure TForm1.cmdCancelarClick(Sender: TObject);
begin
        tblfuncionarios.Cancel;
end;

procedure tform1.ModoPronto(DataSet: TDataSet);
begin
        cmdincluir.Enabled := true;
        if tblfuncionarios.RecordCount > 0 then
        begin
                cmdexcluir.Enabled := true;
                navegador.Enabled := true;
                cmdbusca.Enabled := true;
                cmdficha.Enabled := true;
        end
        else
        begin
                cmdexcluir.Enabled := false;
                navegador.Enabled := false;
                cmdbusca.Enabled := false;
                cmdficha.Enabled := false;
        end;
        cmdsalvar.Enabled := false;
        cmdcancelar.Enabled := false;
        cmdnova.Enabled := false;
        caption := 'Funcionários: [Modo pronto]';
end;
procedure tform1.ModoEdicao(DataSet: TDataSet);
begin
        cmdincluir.Enabled := false;
        cmdexcluir.Enabled := false;
        cmdbusca.Enabled := false;
        cmdficha.Enabled := false;
        cmdsalvar.Enabled := true;
        cmdcancelar.Enabled := true;
        cmdnova.Enabled := true;
        caption := 'Funcionários: [Modo edição]';
end;

procedure TForm1.FormShow(Sender: TObject);
begin
        modopronto(tblfuncionarios);
end;

procedure TForm1.tblFuncionariosCalcFields(DataSet: TDataSet);
begin
        tblFuncionariosSalarioBruto.Value := tblFuncionariosSalario.Value * tblFuncionariosHorasTrabalhadas.Value;
        tblFuncionariosSalarioLiquido.Value := tblFuncionariosSalarioBruto.Value  - (tblFuncionariosSalarioBruto.Value * (tblFuncionariosInss.Value / 100));
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var x1, x2 : pchar;
begin
        if tblfuncionarios.State in [dsEdit, dsInsert] then
        begin
                canclose := false;
                x1 := pchar('Salve ou cancele primeiro as modificações no cadastro de funcionários.');
                x2 := pchar(caption);
                messagebox(handle,x1,x2,mb_ok);
        end;
end;

procedure TForm1.tblFuncionariosBeforePost(DataSet: TDataSet);
begin
        if trim(tblFuncionariosNome.Value) = '' then
        begin
                txtnome.SetFocus;
                raise exception.Create('O nome do funcionário é obrigatório.');
        end;
        if trim(tblFuncionariosFuncao.AsString) = '' then
        begin
                cmbFuncao.SetFocus;
                raise exception.Create('A função do funcionário é obrigatória.');
        end;
end;

procedure TForm1.cmdNovaClick(Sender: TObject);
begin
        form2.ShowModal;
end;


procedure TForm1.cmdBuscaClick(Sender: TObject);
begin
     form4.ShowModal;
end;

procedure TForm1.cmdFichaClick(Sender: TObject);
var
   cod : string;
   marca : Pointer;
begin
     cmdexcluir.Enabled := false;
     cod := tblFuncionariosMatricula.AsString;
     marca := tblfuncionarios.GetBookmark;
     tblFuncionarios.Filter := 'Matricula = ' + cod;
     tblfuncionarios.Filtered := true;
     frmFicha.Preview;
     tblfuncionarios.Filtered := false;
     tblfuncionarios.GotoBookmark(marca);
     cmdexcluir.Enabled := true;
end;

end.


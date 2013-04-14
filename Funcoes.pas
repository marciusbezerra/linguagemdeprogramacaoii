unit Funcoes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Db, DBTables, Buttons;

type
  TForm2 = class(TForm)
    tblFuncoes: TTable;
    dsFuncoes: TDataSource;
    tblFuncoesCodigo: TAutoIncField;
    tblFuncoesDescricao: TStringField;
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    txtCodigo: TDBEdit;
    Label2: TLabel;
    txtDescricao: TDBEdit;
    Navegador: TDBNavigator;
    cmdIncluir: TSpeedButton;
    cmdExcluir: TSpeedButton;
    cmdSalvar: TSpeedButton;
    cmdCancelar: TSpeedButton;
    tbl: TTable;
    procedure cmdExcluirClick(Sender: TObject);
    procedure cmdIncluirClick(Sender: TObject);
    procedure cmdSalvarClick(Sender: TObject);
    procedure cmdCancelarClick(Sender: TObject);
    procedure ModoPronto(DataSet: TDataSet);
    procedure ModoEdicao(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tblFuncoesBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.DFM}

procedure TForm2.cmdExcluirClick(Sender: TObject);
var x1, x2 : pchar;
begin
x2 := pchar(caption);
tbl.Filter := 'Funcao = ' + tblFuncoesCodigo.AsString;
tbl.Filtered := true;
if tbl.RecordCount > 0 then
begin
        x1 := pchar('Existem funcionários com esta função, exclua-os primeiro.');
        messagebox(handle,x1,x2,mb_ok);
        tbl.Filtered := false;
        exit;
end;
        x1 := pchar('Deseja excluir a função ' + tblFuncoesCodigo.AsString + '?');
        if messagebox(handle,x1,x2,mb_yesno) = id_yes then
                tblFuncoes.Delete;
end;

procedure TForm2.cmdIncluirClick(Sender: TObject);
begin
        txtDescricao.SetFocus;
        tblFuncoes.Insert;
end;

procedure TForm2.cmdSalvarClick(Sender: TObject);
begin
        tblFuncoes.Post;
end;

procedure TForm2.cmdCancelarClick(Sender: TObject);
begin
        tblFuncoes.Cancel;
end;

procedure tform2.ModoPronto(DataSet: TDataSet);
begin
        cmdincluir.Enabled := true;
        if tblfuncoes.RecordCount > 0 then
        begin
                cmdexcluir.Enabled := true;
                navegador.Enabled := true;
        end
        else
        begin
                cmdexcluir.Enabled := false;
                navegador.Enabled := false;
        end;
        cmdsalvar.Enabled := false;
        cmdcancelar.Enabled := false;
        caption := 'Funções: [Modo pronto]';
end;
procedure tform2.ModoEdicao(DataSet: TDataSet);
begin
        cmdincluir.Enabled := false;
        cmdexcluir.Enabled := false;
        cmdsalvar.Enabled := true;
        cmdcancelar.Enabled := true;
        navegador.Enabled := false;
        caption := 'Funções: [Modo edição]';
end;

procedure TForm2.FormShow(Sender: TObject);
begin
        modopronto(tblfuncoes);
end;

procedure TForm2.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var x1, x2 : pchar;
begin
        if tblfuncoes.State in [dsEdit, dsInsert] then
        begin
                canclose := false;
                x1 := pchar('Salve ou cancele primeiro as modificações no cadastro de funções.');
                x2 := pchar(caption);
                messagebox(handle,x1,x2,mb_ok);
        end;
end;

procedure TForm2.tblFuncoesBeforePost(DataSet: TDataSet);
begin
        if trim(tblFuncoesDescricao.Value) = '' then
        begin
                txtDescricao.SetFocus;
                raise exception.Create('A descrição da função é obrigatória.');
        end;
end;

end.


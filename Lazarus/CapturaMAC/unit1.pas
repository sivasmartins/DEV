unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Buttons,
  Menus, regexpr, process;

type

  { TfrmPrincipal }

  TfrmPrincipal = class(TForm)
    btnGerar: TButton;
    btnSalvar: TButton;
    ckbVisivel: TCheckBox;
    mmSobre: TMenuItem;
    mmAjuda: TMenuItem;
    mmSair: TMenuItem;
    mmArquivo: TMenuItem;
    mmMain: TMainMenu;
    mmPrincipal: TMemo;
    dlgSalvar: TSaveDialog;
    procedure btnGerarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure ckbVisivelChange(Sender: TObject);
    procedure mmSairClick(Sender: TObject);
    procedure mmSobreClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private

  public

  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.lfm}

{ TfrmPrincipal }

procedure TfrmPrincipal.btnGerarClick(Sender: TObject);
var
    v_comando, v_resultado_da_exec_shell: string;
begin
  try
    mmPrincipal.Lines.Clear;
    RunCommand('ipconfig', ['/all', v_comando], v_resultado_da_exec_shell, [], swoHIDE);
    mmPrincipal.Append(v_resultado_da_exec_shell);
  finally
  end;
end;

procedure TfrmPrincipal.btnSalvarClick(Sender: TObject);
var
    hostName, nomeArquivo: String;
begin
  hostName := GetEnvironmentVariable('COMPUTERNAME');
  nomeArquivo := hostname + '.txt';
  dlgSalvar.Filename := nomeArquivo;
  mmPrincipal.Lines.SaveToFile(nomeArquivo);
end;

procedure TfrmPrincipal.ckbVisivelChange(Sender: TObject);
begin
  if ckbVisivel.Checked then begin
    FormStyle:=fsSystemStayOnTop
  end else begin
    FormStyle:=fsNormal;
  end;
end;

procedure TfrmPrincipal.mmSairClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.mmSobreClick(Sender: TObject);
begin
  ShowMessage('Nome: CapturaMAC'+chr(13)+'Github: https://github.com/sivasmartins'+chr(13)+'Desenvolvido por: Sivaldo Martins');
end;

procedure TfrmPrincipal.SpeedButton1Click(Sender: TObject);
begin

end;

end.


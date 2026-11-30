unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, MaskEdit,
  StdCtrls, Buttons, Menus, StrUtils ;

type

  { TfrmPrincipal }

  TfrmPrincipal = class(TForm)
    ckbCase: TCheckBox;
    ckbAtivo: TCheckBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edt01: TMaskEdit;
    edt02: TMaskEdit;
    edt03: TMaskEdit;
    lblSemFormatacao: TLabel;
    edt04: TMaskEdit;
    mmPrincipal: TMainMenu;
    MenuItem1: TMenuItem;
    mmSair: TMenuItem;
    mmAjuda: TMenuItem;
    mmSorbe: TMenuItem;
    pnlPrincipal: TPanel;
    btnCpPadrao: TSpeedButton;
    btnCpMicrosoft: TSpeedButton;
    btnCpHPE: TSpeedButton;
    btnSemFormatacao: TSpeedButton;
    procedure ckbAtivoChange(Sender: TObject);
    procedure ckbCaseChange(Sender: TObject);
    procedure edt01Change(Sender: TObject);
    procedure edt01Exit(Sender: TObject);
    procedure edt02Change(Sender: TObject);
    procedure edt02Exit(Sender: TObject);
    procedure edt03Change(Sender: TObject);
    procedure edt03Exit(Sender: TObject);
    procedure btnCpPadraoClick(Sender: TObject);
    procedure btnCpMicrosoftClick(Sender: TObject);
    procedure btnCpHPEClick(Sender: TObject);
    procedure btnSemFormatacaoClick(Sender: TObject);
    procedure edt04Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mmSairClick(Sender: TObject);
    procedure mmSorbeClick(Sender: TObject);
  private

  public

  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.lfm}

{ TfrmPrincipal }

procedure TfrmPrincipal.edt01Change(Sender: TObject);
begin
  if ckbCase.Checked then begin;
     edt01.Text:=UpperCase(edt01.Text);
  end;
end;

procedure TfrmPrincipal.edt01Exit(Sender: TObject);
var
  endMac: string;
begin
  endMac :=  AnsiReplaceStr(edt01.Text, ':', '');
  edt02.Text := endMac;
  edt03.Text := endMac;
  edt04.Text := endMac;
end;

procedure TfrmPrincipal.ckbAtivoChange(Sender: TObject);
begin
  if ckbAtivo.Checked then begin
     FormStyle:=fsSystemStayOnTop
   end else begin
     FormStyle:=fsNormal;
   end;
end;

procedure TfrmPrincipal.ckbCaseChange(Sender: TObject);
begin
  if ckbCase.Checked then begin
     edt01.Text:=UpperCase(edt01.Text);
     edt02.Text:=UpperCase(edt02.Text);
     edt03.Text:=UpperCase(edt03.Text);
     edt04.Text:=UpperCase(edt04.Text);
  end else begin
     edt01.Text:=LowerCase(edt01.Text);
     edt02.Text:=LowerCase(edt02.Text);
     edt03.Text:=LowerCase(edt03.Text);
     edt04.Text:=LowerCase(edt04.Text);
  end;
end;

procedure TfrmPrincipal.edt02Change(Sender: TObject);
begin
  if ckbCase.Checked then begin;
     edt02.Text:=UpperCase(edt02.Text);
  end;
end;

procedure TfrmPrincipal.edt02Exit(Sender: TObject);
var
    endMac: string;
  begin
    endMac :=  AnsiReplaceStr(edt02.Text, ':', '');
    edt01.Text := endMac;
    edt03.Text := endMac;
    edt04.Text := endMac;
end;

procedure TfrmPrincipal.edt03Change(Sender: TObject);
begin
  if ckbCase.Checked then begin;
     edt03.Text:=UpperCase(edt03.Text);
  end;
end;

procedure TfrmPrincipal.edt03Exit(Sender: TObject);
  var
    endMac: string;
  begin
    endMac :=  AnsiReplaceStr(edt03.Text, ':', '');
    edt01.Text := endMac;
    edt02.Text := endMac;
    edt04.Text := endMac;
end;

procedure TfrmPrincipal.btnCpPadraoClick(Sender: TObject);
begin
  edt01.SetFocus;
  edt01.SelectAll;
  edt01.CopyToClipboard;
end;

procedure TfrmPrincipal.btnCpMicrosoftClick(Sender: TObject);
begin
  edt02.SetFocus;
  edt02.SelectAll;
  edt02.CopyToClipboard;
end;

procedure TfrmPrincipal.btnCpHPEClick(Sender: TObject);
begin
  edt03.SetFocus;
  edt03.SelectAll;
  edt03.CopyToClipboard;
end;

procedure TfrmPrincipal.btnSemFormatacaoClick(Sender: TObject);
begin
  edt04.SetFocus;
  edt04.SelectAll;
  edt04.CopyToClipboard;
end;

procedure TfrmPrincipal.edt04Change(Sender: TObject);
begin
  if ckbCase.Checked then begin;
     edt04.Text:=UpperCase(edt04.Text);
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
end;

procedure TfrmPrincipal.mmSairClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.mmSorbeClick(Sender: TObject);
begin
  ShowMessage('Nome: Converte MAC'+chr(13)+'Github: https://github.com/sivasmartins'+chr(13)+'Desenvolvido por: Sivaldo Martins');
end;

end.


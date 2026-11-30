unit Unit1;
{$mode objfpc}{$H+}

interface

uses
  LCLIntf, LCLType, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  snmpsend, StdCtrls, Menus, ComCtrls, IniFiles;

type

  { TfrmMain }

  TfrmMain = class(TForm)
    btnSalvar: TButton;
    edtEndereco: TEdit;
    btnLimpar: TButton;
    edtOidHostname: TEdit;
    edtOidSerial: TEdit;
    edtOidModelo: TEdit;
    lblEndereco: TLabel;
    btnGet: TButton;
    lblCommunity: TLabel;
    edtCommunity: TEdit;
    lblOidcontador: TLabel;
    lblOidhostname: TLabel;
    lblOidserial: TLabel;
    lblOidmodelo: TLabel;
    mmSobre: TMenuItem;
    mmAjuda: TMenuItem;
    mmSair: TMenuItem;
    mmArquivo: TMenuItem;
    mmMain: TMainMenu;
    mmValor: TMemo;
    edtOidContador: TEdit;
    Label5: TLabel;
    sDlgDados: TSaveDialog;
    ssbarStatus: TStatusBar;
    procedure btnLimparClick(Sender: TObject);
    procedure btnGetClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnWalkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure mmSobreClick(Sender: TObject);
    procedure mmSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;
  FileName: string;

implementation

{$R *.lfm}

procedure TfrmMain.btnGetClick(Sender: TObject);
var
  contador, hostname, serial, modelo:string;
begin
  contador := '';
  hostname := '';
  serial := '';
  modelo := '';
  ssbarStatus.SimpleText:='';
  if SNMPget(edtOidContador.Text,edtCommunity.Text,edtEndereco.Text,contador) then begin
        SNMPget(edtOidHostname.Text,edtCommunity.Text,edtEndereco.Text,hostname);
        SNMPget(edtOidSerial.Text,edtCommunity.Text,edtEndereco.Text,serial);
        SNMPget(edtOidModelo.Text,edtCommunity.Text,edtEndereco.Text,modelo);
        mmValor.Clear;

        mmValor.Lines.Add('Hostname: '+hostname);
        FileName:= hostname;
        mmValor.Lines.Add('Contador: '+contador);
        mmValor.Lines.Add('Serial  : '+serial);
        mmValor.Lines.Add('Modelo  : '+modelo);
        mmValor.Lines.Add('IP      : '+edtEndereco.Text);
        ssbarStatus.SimpleText:='Success...';
  end else begin
        ssbarStatus.SimpleText:='Not contacted... (Check SNMP host, community or MIB OID!)';
        mmValor.Clear;
  end;
end;

procedure TfrmMain.btnSalvarClick(Sender: TObject);
begin
  sDlgDados.FileName:= FileName;
  if sDlgDados.Execute then begin
    FileName:= sDlgDados.FileName;
  end else begin
    Exit; // usuário cancelou
  end;
  mmValor.Lines.SaveToFile(FileName);
  ssbarStatus.SimpleText:='Salvo como: ' + ExtractFileName(FileName);
end;

procedure TfrmMain.btnLimparClick(Sender: TObject);
begin
  mmValor.Clear;
  ssbarStatus.SimpleText:='';
end;

procedure TfrmMain.btnWalkClick(Sender: TObject);
begin
end;

procedure TfrmMain.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  IniFile: TIniFile;
  Endereco, Community, OidContador, OidHostname, OidSerial, OidModelo: String;
begin
  IniFile := TIniFile.Create('config.ini');
  try

    Endereco    := IniFile.ReadString('Settings', 'Endereco', '127.0.0.1');
    Community   := IniFile.ReadString('Settings', 'Community', 'public');
    OidContador := IniFile.ReadString('Settings', 'OidContador','1.3.6.1.2.1.43.10.2.1.4.1.1');
    OidHostname := IniFile.ReadString('Settings', 'OidHostname','1.3.6.1.2.1.43.5.1.1.16.1');
    OidSerial   := IniFile.ReadString('Settings', 'OidSerial','1.3.6.1.2.1.43.5.1.1.17.1');
    OidModelo   := IniFile.ReadString('Settings', 'OidModelo','1.3.6.1.2.1.25.3.2.1.3.1');

    edtEndereco.Text:= Endereco;
    edtCommunity.Text:= Community;
    edtOidContador.Text:= OidContador;
    edtOidHostname.Text:= OidHostname;
    edtOidSerial.Text:= OidSerial;
    edtOidModelo.Text:= OidModelo;
  finally
    IniFile.Free;
  end;
end;

procedure TfrmMain.mmSobreClick(Sender: TObject);
begin
  ShowMessage('Nome: Captura Contadores'+chr(13)+'Github: https://github.com/sivasmartins'+chr(13)+'Desenvolvido por: Sivaldo Martins');
end;

procedure TfrmMain.mmSairClick(Sender: TObject);
var
  IniFile: TIniFile;
begin
  IniFile := TIniFile.Create('config.ini');
  try
    IniFile.WriteString('Settings', 'Endereco', edtEndereco.Text);
    IniFile.WriteString('Settings', 'Community', edtCommunity.Text);
    IniFile.WriteString('Settings', 'OidContador', edtOidContador.Text);
    IniFile.WriteString('Settings', 'OidHostname', edtOidHostname.Text);
    IniFile.WriteString('Settings', 'OidSerial', edtOidSerial.Text);
    IniFile.WriteString('Settings', 'OidModelo', edtOidModelo.Text);
  finally
    IniFile.Free;
  end;
  Application.Terminate;
end;



end.


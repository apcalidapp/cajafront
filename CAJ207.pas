////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ207.pas
// Formulario              : Fcamorigencajero
// Fecha de Creación       :
// Autor                   : Isaac Revills
// Objetivo                : Cambio de origen de cajero
////////////////////////////////////////////////////////////////////////
//Inicio CAJ_202301_HPC
unit CAJ207;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, wwdblook, Wwdbdlg;

type
  TFcamorigencajero = class(TForm)
    Label1: TLabel;
    dblcdcajero: TwwDBLookupComboDlg;
    pnldescajero: TPanel;
    medescajero: TMaskEdit;
    Label2: TLabel;
    Panel1: TPanel;
    meoficinaactual: TMaskEdit;
    gbnuevaoficina: TGroupBox;
    dblcdoficina: TwwDBLookupComboDlg;
    Panel2: TPanel;
    meoficinanueva: TMaskEdit;
    btngrabar: TBitBtn;
    btnsalir: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure dblcdcajeroExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnsalirClick(Sender: TObject);
    procedure dblcdoficinaExit(Sender: TObject);
    procedure btngrabarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fcamorigencajero: TFcamorigencajero;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFcamorigencajero.FormActivate(Sender: TObject);
Var xSql:String;
begin
   xSql := 'SELECT A.USERID, A.USERNOM, B.ORIGEN, D.OFDESNOM FROM TGE007 A, USERTABLE B, TGE006 C, APO110 D'
   +' WHERE A.GRUPOID = ''GRPCAJ'''
   +' AND A.USERID = B.USERID AND A.USERID = C.USERID AND C.FECEXP IS NULL'
   +' AND B.ORIGEN = D.OFDESID';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   dblcdcajero.Selected.Clear;
   dblcdcajero.Selected.Add('USERID'#9'15'#9'Código'#9#9);
   dblcdcajero.Selected.Add('USERNOM'#9'35'#9'Nombre cajero'#9#9);

   xSql := 'SELECT B.ORIGEN, D.OFDESNOM FROM TGE007 A, USERTABLE B, TGE006 C, APO110 D'
   +' WHERE A.GRUPOID = ''GRPCAJ'' AND A.USERID = B.USERID AND A.USERID = C.USERID AND C.FECEXP IS NULL'
   +' AND B.ORIGEN = D.OFDESID GROUP BY B.ORIGEN, D.OFDESNOM ORDER BY B.ORIGEN';
   DM1.cdsQry3.Close;
   DM1.cdsQry3.DataRequest(xSql);
   DM1.cdsQry3.Open;
   dblcdoficina.Selected.Clear;
   dblcdoficina.Selected.Add('ORIGEN'#9'4'#9'Código'#9#9);
   dblcdoficina.Selected.Add('OFDESNOM'#9'32'#9'Nombre oficina'#9#9);

end;

procedure TFcamorigencajero.dblcdcajeroExit(Sender: TObject);
begin
  If Trim(dblcdcajero.Text) = '' Then
  Begin
     medescajero.Text := '';
     meoficinaactual.Text := '';
     dblcdoficina.Text := '';
     meoficinanueva.Text := '';
     btngrabar.Enabled := False;
  End
  Else
  Begin
  If DM1.cdsQry2.Locate('USERID', dblcdcajero.Text, []) Then
  Begin
     medescajero.Text := DM1.cdsQry2.FieldByName('USERNOM').AsString;
     meoficinaactual.Text := Trim(DM1.cdsQry2.FieldByName('ORIGEN').AsString) +'-'+Trim(DM1.cdsQry2.FieldByName('OFDESNOM').AsString);
  End
  Else
  Begin
      MessageDlg('Código de cajero no valido', mtInformation, [mbOk], 0);
      dblcdcajero.Text := '';
      medescajero.Text := '';
      meoficinaactual.Text := '';
    End;
  End;
end;

procedure TFcamorigencajero.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFcamorigencajero.btnsalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFcamorigencajero.dblcdoficinaExit(Sender: TObject);
begin
  If Trim(dblcdoficina.Text) = '' Then
  Begin
     meoficinanueva.Text := '';
     Exit;
  End;
  If DM1.cdsQry3.Locate('ORIGEN', dblcdoficina.Text, []) Then
     meoficinanueva.Text := DM1.cdsQry3.FieldByName('OFDESNOM').AsString
  Else
  Begin
      MessageDlg('Código de oficina no valida', mtInformation, [mbOk], 0);
      dblcdoficina.text := '';
      meoficinanueva.text := '';
  End;
end;

procedure TFcamorigencajero.btngrabarClick(Sender: TObject);
Var xSql:String;
begin
   If Trim(dblcdcajero.Text) = '' Then
   Begin
      MessageDlg('Debe registrar el código del cajero.', mtInformation, [mbOk], 0);
      dblcdcajero.SetFocus;
      Exit;
   End;
   If Trim(dblcdoficina.Text) = '' Then
   Begin
      MessageDlg('Debe registrar código de la nueva oficina de origen.', mtInformation, [mbOk], 0);
      dblcdoficina.SetFocus;
      Exit;
   End;
   
   If MessageDlg('¿ Seguro de modificar oficina de origen del cajero '+Trim(medescajero.Text), mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE DB2ADMIN.USERTABLE SET  ORIGEN = '+QuotedStr(dblcdoficina.Text)
      +' WHERE USERID = '+QuotedStr(dblcdcajero.Text);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'UPDATE DB2ADMIN.TGE006 SET  OFDESID = '+QuotedStr(dblcdoficina.Text)
      +' WHERE USERID = '+QuotedStr(dblcdcajero.Text);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      MessageDlg('Oficina de origen ha sido actualizado corectamente.', mtInformation, [mbOk], 0);
   End;
   btnsalir.OnClick(btnsalir);
end;

end.
//IFinal CAJ_202301_HPC

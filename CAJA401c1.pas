////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJA401c1.pas
// Formulario              : FreimRecDes
// Fecha de Creación       : 21/03/2022
// Autor                   : Isaac Revilla
// Objetivo                : Aperture extraordinaria de Caja
////////////////////////////////////////////////////////////////////////
//CAJ_202201_HPC           : Inicio
//CAJ_202301_HPC           : Se modificó la reapertura extraordinaria

//Inicio CAJ_202201_HPC
unit CAJA401c1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
//Inicio CAJ_202301_HPC
  Dialogs, wwdblook, Wwdbdlg, StdCtrls, ExtCtrls, Buttons,
  wwdbdatetimepicker;
//Fin CAJ_202301_HPC

type
  TFapeextcaj = class(TForm)
//Inicio CAJ_202301_HPC
    gbapertura: TGroupBox;
    Label1: TLabel;
    dblcdUsuario: TwwDBLookupComboDlg;
    pnlapenomusu: TPanel;
    edtapenomusu: TEdit;
    Label2: TLabel;
    btnGrabar: TBitBtn;
    btnSalir: TBitBtn;
    dbdtfectrans: TwwDBDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    rgmotrea: TRadioGroup;
    DBLkOfiDes: TwwDBLookupCombo;
    pnlOfiDes: TPanel;
    EdtOfiDes: TEdit;
    Label5: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure dbdtfectransExit(Sender: TObject);
    procedure dblcdUsuarioExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbdtfectransChange(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure EdtOfiDesChange(Sender: TObject);
    procedure DBLkOfiDesExit(Sender: TObject);
  private
    { Private declarations }
    PROCEDURE CargarCajeros();
//Final CAJ_202301_HPC
  public
    { Public declarations }
  end;

var
  Fapeextcaj: TFapeextcaj;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFapeextcaj.FormActivate(Sender: TObject);
Var xSql:String;
begin
//Inicio CAJ_202301_HPC
   dblcdUsuario.Enabled := False;
   // dbdtfectrans.Date := DM1.FechaSys;
   If DM1.NivelUsuario(DM1.wUsuario) = 3 Then
    Begin
       dbdtfectrans.Enabled := True;
       dbdtfectrans.SetFocus;
    End
    Else
       dbdtfectrans.Enabled := False;
   xSql := 'SELECT A.USUARIO, UPPER(B.USERNOM) USERNOM FROM CAJA902 A, USERTABLE B'
   +' WHERE A.FECTRANS = '+QuotedStr(dbdtfectrans.Text)
//Final CAJ_202301_HPC
   +' AND A.USUARIO = B.USERID GROUP BY  A.USUARIO, UPPER(B.USERNOM) ORDER BY A.USUARIO, UPPER(B.USERNOM)';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSql);
   DM1.cdsQry6.Open;
//Inicio CAJ_202301_HPC
   dblcdUsuario.LookupTable := DM1.cdsQry6;
   dblcdUsuario.LookupField :='USUARIO';
   dblcdUsuario.Selected.Clear;
   dblcdUsuario.Selected.Add('USUARIO'#9'15'#9'Código'#9#9);
   dblcdUsuario.Selected.Add('USERNOM'#9'32'#9'Nombre Usuario'#9#9);
   If DM1.NivelUsuario(DM1.wUsuario) < 3 Then
   Begin
      If DM1.cdsQry6.RecordCount = 0 Then
      Begin
         MessageDlg('No se encontro ninguna caja que fue cerrada el día de hoy.', mtError, [mbOk], 0);
         Exit;
      End;
      dblcdUsuario.Enabled := True;
//Final CAJ_202301_HPC
   End;
end;

procedure TFapeextcaj.btnGrabarClick(Sender: TObject);
//Inicio CAJ_202301_HPC
Var xSql, xmotrea:String;
begin
   If dbdtfectrans.Date > DM1.FechaSys Then
   Begin
      MessageDlg('La fecha debe ser igual o menor al día de hoy.', mtError, [mbOk], 0);
      dbdtfectrans.SetFocus;
      Exit;
   End;
   If Trim(dblcdUsuario.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar datos del usuario.', mtError, [mbOk], 0);
      dblcdUsuario.SetFocus;
      Exit;
   End;
   If rgmotrea.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar el motivo de la apertura.', mtError, [mbOk], 0);
      rgmotrea.SetFocus;
      Exit;
   End;
   xSql := 'SELECT USUARIO FROM DB2ADMIN.CAJA902 WHERE FECTRANS = '+QuotedStr(dbdtfectrans.Text)+' AND USUARIO = '+QuotedStr(dblcdUsuario.Text)+' AND OFDESID='+QuotedStr(DBLkOfiDes.Text);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then
   Begin
      MessageDlg('No existe caja aperturada para este usuario y fecha seleccionada.', mtError, [mbOk], 0);
//Final CAJ_202301_HPC
      Exit;
   End;
   If MessageDlg('Se va a proceder a realizar una apertura extraordinaria de caja?', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
//Inicio CAJ_202301_HPC
      xSql := 'DELETE FROM DB2ADMIN.CAJA902 WHERE FECTRANS = '+QuotedStr(dbdtfectrans.Text)+' AND USUARIO = '+QuotedStr(dblcdUsuario.Text)+' AND OFDESID='+QuotedStr(DBLkOfiDes.Text);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSql := 'DELETE FROM DB2ADMIN.CAJA901 WHERE FECTRANS = '+QuotedStr(dbdtfectrans.Text)+' AND USUARIO = '+QuotedStr(dblcdUsuario.Text)+' AND OFDESID='+QuotedStr(DBLkOfiDes.Text);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      If rgmotrea.ItemIndex = 0 Then xmotrea := '01';
      If rgmotrea.ItemIndex = 1 Then xmotrea := '02';
      xSql := 'INSERT INTO DB2ADMIN.CAJ_REA_CAJA (USUARIO, FECTRANS, USUCREA, FECCREA, MOT_REA,OFDESID,ORIGEN)'
      +' VALUES ('+QuotedStr(dblcdUsuario.Text)+','+QuotedStr(dbdtfectrans.Text)+','+QuotedStr(DM1.wUsuario)+', SYSDATE,'+QuotedStr(xmotrea)+','+QuotedStr(DBLkOfiDes.Text)+','+QuotedStr(DBLkOfiDes.Text)+')';
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      MessageDlg('Se ha procedido ha realizar una apertura extraordinaria de caja.', mtInformation, [mbOk], 0);
      close;
//Final CAJ_202301_HPC
   End;
end;

procedure TFapeextcaj.btnSalirClick(Sender: TObject);
begin
   Close;
end;

//Inicio CAJ_202301_HPC
procedure TFapeextcaj.dbdtfectransExit(Sender: TObject);
Var xSql:String;
begin
   IF Trim(dbdtfectrans.Text) = '' Then Exit;
 {  xSql := 'SELECT A.USUARIO, UPPER(B.USERNOM) USERNOM FROM CAJA902 A, USERTABLE B'
   +' WHERE A.FECTRANS = '+QuotedStr(dbdtfectrans.Text)
   +' AND A.USUARIO = B.USERID GROUP BY  A.USUARIO, UPPER(B.USERNOM) ORDER BY A.USUARIO, UPPER(B.USERNOM)';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSql);
   DM1.cdsQry6.Open;
   If DM1.cdsQry6.RecordCount = 0 Then
   Begin
      MessageDlg('No se encontro ninguna caja que fue cerrada el día '+dbdtfectrans.Text+'.', mtError, [mbOk], 0);

      Exit;
   End;  }

   DBLkOfiDes.Enabled   := True;
   DBLkOfiDes.SetFocus;
end;

procedure TFapeextcaj.dblcdUsuarioExit(Sender: TObject);
begin
  If Trim(dblcdUsuario.Text) = '' Then
  Begin
     edtapenomusu.Text := '';
     Exit;
  End;
  If DM1.cdsQry6.Locate('USUARIO', dblcdUsuario.Text, []) Then
  Begin
     edtapenomusu.Text := DM1.cdsQry6.FieldByName('USERNOM').AsString;
     btnGrabar.Enabled := True;
  End
  Else
  Begin
     MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
     dblcdUsuario.Text := '';
     edtapenomusu.Text := '';
     btnGrabar.Enabled := False;     
     dblcdUsuario.SetFocus;
  End;
end;

procedure TFapeextcaj.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFapeextcaj.dbdtfectransChange(Sender: TObject);
begin
   dblcdUsuario.Text := '';
   edtapenomusu.Text := '';
   btnGrabar.Enabled := False;
end;

procedure TFapeextcaj.DBLkOfiDesChange(Sender: TObject);
begin
   dblcdUsuario.Text :='';
   edtapenomusu.Text :='';
   IF DBLkOfiDes.visible THEN
   BEGIN
      IF DM1.cdsOfdes.Locate('OFDESID', VarArrayof([DBLkOfiDes.Text]), []) THEN
      BEGIN
         EdtOfiDes.Text := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString;
      END
      ELSE
      BEGIN
         IF Length(DBLkOfiDes.Text) <> 2 THEN
         BEGIN
            Beep;
            EdtOfiDes.Text := '';
         END;
      END;
   END;
end;

procedure TFapeextcaj.EdtOfiDesChange(Sender: TObject);
begin
CargarCajeros();
end;

procedure TFapeextcaj.CargarCajeros;
VAR  xSQL: STRING;
begin
   xSQL := 'SELECT A.USUARIO,B.USERNOM  '
      + '  FROM CAJ_CON_APE_CIE A, USERTABLE B '
      + ' WHERE A.OFDESID         = ' + QuotedStr(DBLkOfiDes.Text) + ' '
      + '   AND TRUNC(A.FECTRANS) = ' + QuotedStr(dbdtfectrans.Text) + ' '
      + '   AND A.USUARIO = B.USERID ';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
end;

procedure TFapeextcaj.DBLkOfiDesExit(Sender: TObject);
begin
   dblcdUsuario.Enabled := True;
   dblcdUsuario.SetFocus;
end;
//Final CAJ_202301_HPC

end.
//Final CAJ_202201_HPC

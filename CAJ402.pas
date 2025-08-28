unit CAJ402;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Wwdatsrc, DBClient, wwclient, StdCtrls, Buttons, Grids,
  Wwdbigrd, Wwdbgrid, ExtCtrls, Mask, wwdbedit, wwdblook;

type
  TFMaxDesCaja = class(TForm)
    dbgDatos: TwwDBGrid;
    cdsOficinas: TwwClientDataSet;
    dsOficinas: TwwDataSource;
    pnlCambios: TPanel;
    btnCerrar: TBitBtn;
    bbtnGrabar: TBitBtn;
    dbeOrigen: TwwDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    dbeMontoMax: TwwDBEdit;
    Label3: TLabel;
    cdsMonto: TwwClientDataSet;
    dsMonto: TwwDataSource;
    cdsDetalleOfi: TwwClientDataSet;
    dsDetalleOfi: TwwDataSource;
    dbgDetalle: TwwDBGrid;
    BitSalir: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure dbgDatosDblClick(Sender: TObject);
    procedure bbtnGrabarClick(Sender: TObject);
    procedure dbgDetalleDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure dbeMontoMaxExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    sNuevo    : String;
    sNegocio  : String;
    sMontoOri : String;
    sGrabo : String;
    procedure FormatoDatos;
    procedure MostrarTodasLasOficinas;
    procedure MostrarUnaOficina;
    procedure FormatoDetalle;
  public
    { Public declarations }
  end;

var
  FMaxDesCaja: TFMaxDesCaja;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFMaxDesCaja.FormActivate(Sender: TObject);
var
   sSQL : String;
begin
   sNegocio:='01';
   MostrarTodasLasOficinas;
end;


procedure TFMaxDesCaja.MostrarTodasLasOficinas;
var
  sSQL : String;
begin
   sSQL:='SELECT A.OFDESID, ACTIVO, MONMAXDES, FECCRE, USUCRE, FECMOD, USUMOD, A.OFDESNOM '
        +'  FROM DB2ADMIN.APO110 A, DB2ADMIN.CAJ_MON_MAX_DES B '
        +' WHERE SUBSTR(A.OFDESID,1,1)<>''M'' '
        +'   AND A.OFDESID=B.OFDESID(+) AND B.ACTIVO(+)=''S'' '
        +' ORDER BY A.OFDESID';
   cdsOficinas.Close;
   cdsOficinas.DataRequest( sSQL );
   cdsOficinas.Open;

   FormatoDatos;
end;


procedure TFMaxDesCaja.MostrarUnaOficina;
var
  sSQL : String;
begin
   sSQL:='SELECT OFDESID, CASE WHEN ACTIVO=''S'' THEN ''SI'' ELSE ''NO'' END ACTIVO, '
        +       'MONMAXDES, FECCRE, USUCRE, FECMOD, USUMOD '
        +'  FROM DB2ADMIN.CAJ_MON_MAX_DES A '
        +' WHERE OFDESID=' + QuotedStr(cdsOficinas.FieldByName('OFDESID').AsString)
        +'ORDER BY OFDESID, FECCRE DESC';
   cdsDetalleOfi.Close;
   cdsDetalleOfi.DataRequest( sSQL );
   cdsDetalleOfi.Open;
   FormatoDetalle;
end;



procedure TFMaxDesCaja.FormatoDatos;
begin
   dbgDatos.Selected.Clear;
   dbgDatos.Selected.Add('OFDESID'#9'4'#9'Id');
   dbgDatos.Selected.Add('OFDESNOM'#9'30'#9'Origen de Operaciones');
   dbgDatos.Selected.Add('MONMAXDES'#9'12'#9'Monto~Máximo');
   dbgDatos.Selected.Add('USUCRE'#9'16'#9'Usuario'#9'F'#9'Registro');
   dbgDatos.Selected.Add('FECCRE'#9'15'#9'Fecha'#9'F'#9'Registro');
   dbgDatos.ApplySelected;
   TNumericField(cdsOficinas.FieldByName('MONMAXDES')).DisplayFormat := '###,###,##0.00';
   TDateTimeField(cdsOficinas.FieldByName('FECCRE')).DisplayFormat := 'DD/MM/YYYY hh:nn';
   TDateTimeField(cdsOficinas.FieldByName('FECMOD')).DisplayFormat := 'DD/MM/YYYY hh:nn';
end;


procedure TFMaxDesCaja.FormatoDetalle;
begin
   dbgDetalle.Selected.Clear;
   dbgDetalle.Selected.Add('ACTIVO'#9'6'#9'Activo~Si/No');
   dbgDetalle.Selected.Add('MONMAXDES'#9'12'#9'Monto~Máximo');
   dbgDetalle.Selected.Add('USUCRE'#9'15'#9'Usuario'#9'F'#9'Creación');
   dbgDetalle.Selected.Add('FECCRE'#9'15'#9'Fecha'#9'F'#9'Creación');
   dbgDetalle.ApplySelected;
   TNumericField(cdsDetalleOfi.FieldByName('MONMAXDES')).DisplayFormat := '###,###,##0.00';
   TDateTimeField(cdsDetalleOfi.FieldByName('FECCRE')).DisplayFormat := 'DD/MM/YYYY hh:nn';
end;


procedure TFMaxDesCaja.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFMaxDesCaja.btnCerrarClick(Sender: TObject);
var
   bmk: TBookMark;
begin
   pnlCambios.Visible:=False;
   If sGrabo='S' then
   Begin
      bmk := cdsOficinas.GetBookmark;
      MostrarTodasLasOficinas;
      cdsOficinas.GotoBookmark(bmk);
   End;
   dbgDatos.Enabled:=True;
end;

procedure TFMaxDesCaja.dbgDatosDblClick(Sender: TObject);
var
   sSQL : String;
   sMonto : String;
begin
   dbgDatos.Enabled:=False;
   sGrabo :='N';
   sMonto := cdsOficinas.FieldByName('MONMAXDES').AsString;
   If cdsOficinas.FieldByName('MONMAXDES').AsString='' Then
      sMonto:='0.00';
   sMontoOri:=sMonto;
   sSQL:='Select '+ sMonto +' MONMAX from dual';
   cdsMonto.Close;
   cdsMonto.DataRequest(sSQL);
   cdsMonto.Open;
   TNumericField(cdsMonto.FieldByName('MONMAX')).DisplayFormat := '###,###,##0.00';
   MostrarUnaOficina;
   bbtnGrabar.Enabled:=True;
   dbeMontoMax.Enabled:=True;
   pnlCambios.Visible:=True;
end;

procedure TFMaxDesCaja.bbtnGrabarClick(Sender: TObject);
var
   sSQL, xTexto : String;
   Boton : Integer;
begin
   if DM1.Valores(dbeMontoMax.Text)<=0 then
   begin
      ShowMessage('EL MONTO MÁXIMO A DESEMBOLSAR DEBE SER MAYOR A CERO');
      Exit;
   end;
   if DM1.Valores(sMontoOri)=DM1.Valores(dbeMontoMax.Text) then
   begin
      ShowMessage('DEBE MODIFICAR EL MONTO MÁXIMO A DESEMBOLSAR');
      Exit;
   end;

   xTexto:='¿ SEGURO DE GRABAR EL MONTO MÁXIMO ?';
   Boton := Application.MessageBox(pChar(xTexto), 'Creditos', MB_YESNO + MB_ICONQUESTION);
   IF Boton = ID_YES THEN
   BEGIN
      sSQL:='SELECT COUNT(1) CONTADOR FROM DB2ADMIN.CAJ_MON_MAX_DES '
           +' WHERE OFDESID=' + QuotedStr(cdsOficinas.FieldByName('OFDESID').AsString)
           +'   AND IDAGP  =' + QuotedStr(sNegocio)
           +'   AND ACTIVO='  + QuotedStr('S');
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(sSQL);
      DM1.cdsQry.Open;
      IF DM1.cdsQry.FieldByName('CONTADOR').AsInteger>0 THEN
      BEGIN
        sSQL:='UPDATE DB2ADMIN.CAJ_MON_MAX_DES '
             +  ' SET ACTIVO=''N'', USUMOD='+QuotedStr(DM1.wUsuario)+', FECMOD=SYSDATE '
             +' WHERE OFDESID=' + QuotedStr(cdsOficinas.FieldByName('OFDESID').AsString)
             +'   AND IDAGP  =' + QuotedStr(sNegocio)
             +'   AND ACTIVO='  + QuotedStr('S');
        DM1.DCOM1.AppServer.EjecutaSql(sSQL);
      END;

      sSQL:='Insert into DB2ADMIN.CAJ_MON_MAX_DES ( ofdesid, IDAGP, activo, monmaxdes, feccre, usucre ) '
           +'values ( '+QuotedStr(cdsOficinas.FieldByName('OFDESID').AsString)+', '
                       +QuotedStr(sNegocio)
           +', ''S'', '+FloatToStr(DM1.Valores(dbeMontoMax.Text))+', SYSDATE, '+QuotedStr(DM1.wUsuario)+' )';
      DM1.DCOM1.AppServer.EjecutaSql(sSQL);
      MostrarUnaOficina;
      sMontoOri:=FloatToStr(DM1.Valores(dbeMontoMax.Text));
      sGrabo :='S';
      ShowMessage('MONTO MÁXIMO GRABADO');
      bbtnGrabar.Enabled:=False;
      dbeMontoMax.Enabled:=False;
   END;
end;

procedure TFMaxDesCaja.dbgDetalleDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
   If UpperCase(cdsDetalleOfi.FieldByName('ACTIVO').AsString) = 'SI' Then
   Begin
      dbgDetalle.Canvas.Font.Color := clBlue;
      dbgDetalle.DefaultDrawDataCell(rect, Field, State);
   End
   Else
   Begin
      dbgDetalle.Canvas.Font.Color := clRed;
      dbgDetalle.DefaultDrawDataCell(rect, Field, State);
   End;
   if (gdSelected in State) then
        dbgDetalle.Canvas.Brush.Color:=$00C1C1C1; //clSilver;
   dbgDetalle.DefaultDrawDataCell(rect, Field, State);
end;

procedure TFMaxDesCaja.dbeMontoMaxExit(Sender: TObject);
var
  sSQL : String;
begin
   if trim(dbeMontoMax.Text)='' then
   begin
     sSQL:='Select 0.00 MONMAX from dual';
     cdsMonto.Close;
     cdsMonto.DataRequest(sSQL);
     cdsMonto.Open;
     TNumericField(cdsMonto.FieldByName('MONMAX')).DisplayFormat := '###,###,##0.00';
   end;
end;

procedure TFMaxDesCaja.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

end.

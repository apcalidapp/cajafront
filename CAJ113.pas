////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ113.pas
// Formulario              : fMaxSaldoCierre
// Fecha de Creación       : 01/01/2021
// Autor                   : Ricardo Medina
// Objetivo                : Actualizar el Saldo maximo en cada cierre
////////////////////////////////////////////////////////////////////////
//Inicio CAJ_202101_HPC
unit CAJ113;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, fcButton, fcImgBtn, fcShapeBtn, ExtCtrls,
  Mask, wwdbedit, Grids, Wwdbigrd, Wwdbgrid, wwdblook,DB;

type
  TfMaxSaldoCierre = class(TForm)
    dtgMontoMax: TwwDBGrid;
    pnlMaxMto: TPanel;
    BitClose: TfcShapeBtn;
    StaticText2: TStaticText;
    Panel1: TPanel;
    dbeValor: TwwDBEdit;
    Label1: TLabel;
    bGrabar: TfcShapeBtn;
    pnlOfiDes: TPanel;
    EdtOfiDes: TEdit;
    DBLkOfiDes: TwwDBLookupCombo;
    lblTit: TLabel;
    bNuevo: TfcShapeBtn;
    bEliminar: TBitBtn;
    Label2: TLabel;
    edtBuscar: TEdit;
    procedure dbeValorKeyPress(Sender: TObject; var Key: Char);
    procedure dbeValorExit(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure bitValorClick(Sender: TObject);
    procedure bNuevoClick(Sender: TObject);
    procedure bGrabarClick(Sender: TObject);
    procedure dtgMontoMaxDblClick(Sender: TObject);
    procedure BitCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBLkOfiDesExit(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure bEliminarClick(Sender: TObject);
    procedure edtBuscarChange(Sender: TObject);
    procedure edtBuscarKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    nSaldoMaximo:  Double; //MMUCHA
  end;

var
  fMaxSaldoCierre: TfMaxSaldoCierre;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfMaxSaldoCierre.dbeValorKeyPress(Sender: TObject; var Key: Char);
begin
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;

   IF Key = #13 THEN
      //bitValor.SetFocus;
end;

procedure TfMaxSaldoCierre.dbeValorExit(Sender: TObject);
begin
 if Length(dbeValor.Text)>0 then
 begin
   dbeValor.Text := DM1.FormatoNumeros(dbeValor.Text);
 end;
end;


procedure TfMaxSaldoCierre.BitSalirClick(Sender: TObject);
begin
close;
end;

procedure TfMaxSaldoCierre.FormActivate(Sender: TObject);
Var xSql,xSql2,xSql3:  String;

begin

  //MMUCHA - INICIO
  xSql3:='SELECT VALNUM1 FROM DB2ADMIN.CRE_TABLA_PARAMETRO WHERE CODTAB=''CAJA'' AND CODDET=''1'' ';
              
  DM1.cdsQry6.Close;
  DM1.cdsQry6.DataRequest(xSql3);
  DM1.cdsQry6.Open;
  nSaldoMaximo:=DM1.cdsQry6.FieldByName('VALNUM1').AsFloat;
  //MMUCHA - FIN

   xSql := 'SELECT CODMONTO, M.OFDESID,O.OFDESNOM ,MONTOMAX, BANCOID, CODEST,TO_CHAR(FECREG,''DD/MM/YYYY HH:MI AM'') FECREG, USUREG, '
           +'  TO_CHAR(FECMOD,''DD/MM/YYYY HH:MI AM'') FECMOD, USUMOD FROM TGE105_MNT_MAX_OFI M  '
            +' LEFT JOIN APO110 O ON O.OFDESID=M.OFDESID WHERE M.CODEST=1 ORDER BY O.OFDESNOM ';
  DM1.cdsQry6.Close;
  DM1.cdsQry6.DataRequest(xSql);
  DM1.cdsQry6.Open;
  TNumericField(DM1.cdsQry6.fieldbyname('MONTOMAX')).DisplayFormat:='###,###.#0';

  dtgMontoMax.Selected.Clear;
  dtgMontoMax.Selected.Add('OFDESNOM'#9'19'#9'ORIGEN DE OPERACIONES');
  dtgMontoMax.Selected.Add('MONTOMAX'#9'8'#9'MONTO MÁXIMO');
  dtgMontoMax.Selected.Add('FECREG'#9'18'#9'FECHA REGISTRO');
  dtgMontoMax.Selected.Add('USUREG'#9'16'#9'USUARIO REGISTRA');
  dtgMontoMax.Selected.Add('FECMOD'#9'18'#9'FECHA MODIFICA');   //MMUCHA
  dtgMontoMax.Selected.Add('USUMOD'#9'16'#9'USUARIO MODIFICA'); //MMUCHA
  dtgMontoMax.ApplySelected;

  xSql2 := 'SELECT OFDESID,OFDESNOM FROM APO110 X WHERE SUBSTR(OFDESID,1,1)<>''M''  '
           +' AND NOT EXISTS(SELECT 1 FROM DB2ADMIN.TGE105_MNT_MAX_OFI Y WHERE Y.CODEST=1 AND X.OFDESID=Y.OFDESID) ORDER BY OFDESID';
      DM1.cdsOfdes.Close;
      DM1.cdsOfdes.DataRequest(xSql2);
      DM1.cdsOfdes.Open;

  pnlMaxMto.Visible :=false;

end;

procedure TfMaxSaldoCierre.bitValorClick(Sender: TObject);
var xsql:String;
begin
  If MessageDlg('¿Esta Seguro De Grabar?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
  Begin
    XSQL:='UPDATE DB2ADMIN.TGE105 '
         +'   SET MONMAXCIE='+FloatToStr(DM1.Valores(dbeValor.Text))+','
         +'          USUACT='+QuotedStr(DM1.wUsuario)+','
         +'          FECACT=TRUNC(SYSDATE)'
         +' WHERE BCOTIPCTA=''C'' AND FLAVIGPRE=''S'' ';
    DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    ShowMessage('Se grabó con éxito');
    //bitValor.Enabled:=False;
    Panel1.Enabled:=False;
   End;
end;
//Final CAJ_202101_HPC
procedure TfMaxSaldoCierre.bNuevoClick(Sender: TObject);
begin
  pnlMaxMto.Visible:=true;
  DBLkOfiDes.Text:='';
  EdtOfiDes.Text:='';
  dbeValor.Text:='';
  bNuevo.Enabled:=false;
  pnlMaxMto.Visible:=true;
  Panel1.Enabled:=true;
  DBLkOfiDes.Enabled:=true;
end;

procedure TfMaxSaldoCierre.bGrabarClick(Sender: TObject);
var xsql,xMonto:String;
codmonto:String;
begin
  //MMUCHA - INICIO
  if ( DM1.Valores(dbeValor.Text) > nSaldoMaximo) then
     begin
       MessageDlg(' Monto ingresado, supera al permitido ', mtError, [mbOk], 0);
       dbeValor.SetFocus;
       Exit;
     end;
  DM1.cdsQry6.Close;
  //MMUCHA - FIN
  if Length(DBLkOfiDes.Text)<=0 then
  begin
   ShowMessage('Debe seleccionar el origen de operaciones');
   Exit;
  end;

  if Length(dbeValor.Text)<=0 then
  begin
   ShowMessage('Debe ingresar el monto');
   Exit;
  end;

  xMonto:=StringReplace(dbeValor.Text, ',', '', [rfReplaceAll, rfIgnoreCase]);
  if strtoFloat(xMonto)<1 then
  begin
   ShowMessage('No puede ingresar un monto menor a S/ 1 sol');
   Exit;
  end;

  If MessageDlg('¿Esta Seguro De Grabar?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
  Begin
    codmonto:=DM1.CrgDescrip('OFDESID='+QuotedStr(DBLkOfiDes.Text),'TGE105_MNT_MAX_OFI', 'CODMONTO' );

    if codmonto = '' then
    begin
      XSQL:=' INSERT INTO DB2ADMIN.TGE105_MNT_MAX_OFI (CODMONTO, OFDESID, MONTOMAX, BANCOID, CODEST, FECREG, USUREG) '
           +' VALUES ((SELECT NVL(MAX(CODMONTO)+1,1) FROM DB2ADMIN.TGE105_MNT_MAX_OFI),'+ QuotedStr(DBLkOfiDes.Text)+','+FloatToStr(DM1.Valores(dbeValor.Text))+', ''15'', 1, SYSDATE,'+ QuotedStr(DM1.wUsuario) +' ) ';
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      //ShowMessage('Se grabó con éxito');
    end
    else
    begin
     XSQL:='UPDATE DB2ADMIN.TGE105_MNT_MAX_OFI '
         +'   SET MONTOMAX='+FloatToStr(DM1.Valores(dbeValor.Text))+','
         +'          USUMOD='+QuotedStr(DM1.wUsuario)+','
         +'          FECMOD=SYSDATE,'
         +'          CODEST=1 ' 
         +' WHERE CODMONTO= '+ codmonto;
     DM1.DCOM1.AppServer.EjecutaSql(xSQL);
     //ShowMessage('Se grabó con éxito');
     //bitValor.Enabled:=False;
    end;
    pnlMaxMto.Visible:=false;
    FormActivate(sender);
  End;

  bNuevo.Enabled:=true;
end;

procedure TfMaxSaldoCierre.dtgMontoMaxDblClick(Sender: TObject);
begin
   pnlMaxMto.Visible:=true;
   Panel1.Enabled:=true;
   DBLkOfiDes.Enabled:=false;
   bNuevo.Enabled:=false;
   dbeValor.Text := dm1.cdsQry6.Fieldbyname('MONTOMAX').AsString;
   DBLkOfiDes.Text := dm1.cdsQry6.Fieldbyname('OFDESID').AsString;
   EdtOfiDes.Text := DM1.cdsQry6.FieldByName('OFDESNOM').AsString;
end;

procedure TfMaxSaldoCierre.BitCloseClick(Sender: TObject);
begin
  pnlMaxMto.Visible:=false;
  bNuevo.Enabled:=true;
end;

procedure TfMaxSaldoCierre.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  DM1.cdsQry6.Close;
end;

procedure TfMaxSaldoCierre.DBLkOfiDesExit(Sender: TObject);
begin
  if Length(DBLkOfiDes.Text)>0 then
   begin
    DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]);
    EdtOfiDes.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
   end
   else
   begin
    EdtOfiDes.Text :='';
   end;
end;

procedure TfMaxSaldoCierre.DBLkOfiDesChange(Sender: TObject);
begin
  DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]);
  EdtOfiDes.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
end;

procedure TfMaxSaldoCierre.bEliminarClick(Sender: TObject);
var xsql:String;
begin
 If MessageDlg('¿Esta Seguro De Eliminar?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
  Begin
     XSQL:='UPDATE DB2ADMIN.TGE105_MNT_MAX_OFI '
         +'   SET CODEST=0,'
         +'          USUMOD='+QuotedStr(DM1.wUsuario)+','
         +'          FECMOD=SYSDATE'
         +' WHERE CODMONTO= '+dm1.cdsQry6.Fieldbyname('CODMONTO').AsString;
     DM1.DCOM1.AppServer.EjecutaSql(xSQL);
     FormActivate(sender);
  end;
end;

procedure TfMaxSaldoCierre.edtBuscarChange(Sender: TObject);
begin
  If Length(Trim(edtBuscar.Text)) > 0 Then
   Begin
      DM1.cdsQry6.Locate('OFDESNOM', VarArrayOf([TRIM(edtBuscar.Text)]), [loPartialKey]);
   End;
end;

procedure TfMaxSaldoCierre.edtBuscarKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key = #13 Then
   Begin
      If Length(Trim(edtBuscar.Text)) > 0 Then
      Begin
         dtgMontoMax.SetFocus;
         edtBuscar.Text := '';
      End
      Else
      Begin
         MessageDlg('Digitar la oficina para Iniciar La Busqueda', mtError, [mbOk], 0);
         edtBuscar.SetFocus;
      End;
   End;
end;


end.

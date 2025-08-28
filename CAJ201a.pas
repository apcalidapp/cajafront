// Inicio Uso Estándares         : 01/08/2011
// Unidad                        : CAJ201a
// Formulario                    : FOtorPre
// Fecha de Creación             :
// Autor                         :
// Objetivo                      : formulario que muestra los creditos otorgados pendientes para aplicar pagos en efectivo

// Actualizaciones
// HPC_201202_CAJ                : por RMZ nuevo botón para aplicar pagos en efectivo según definiciones de cobranzas en el DAF
// DPP_201204_CAJ                : Se realiza el pase a producción a partir del HPC_201202_CAJ 
// HPC_201208_CAJ                : Se actualiza Fondo de Desgravamen en la cobranza
// DPP_201208_CAJ                : Pase a producción a partir del pase HPC_201208_CAJ
// SPP_201401_CAJ                : Cambio a DBExpress y Socket y Implementación de controles de caja
// HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
// HPC_201907_CAJ    : Validación docente que tenga solicitud de documentacion de crédito vigente cuando quiera pagar en su totalidad del saldo de las cuotas con estado "Por cobrar"

unit CAJ201a;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, Db, ExtCtrls,
  wwdbdatetimepicker, Mask, wwdbedit,SIPSvcUTIL,uLkJSON ;

type
  TFOtorPre = class(TForm)
    dtgPrestamos: TwwDBGrid;
    BitSalir: TBitBtn;
    chkTodos: TCheckBox;
    bFirma: TBevel;
    bFoto: TBevel;
    ImagAso: TImage;
    ImaFirma: TImage;
    Panel4: TPanel;
    edtOfDes: TEdit;
    GroupBox5: TGroupBox;
    dbeApeNom: TwwDBEdit;
    GroupBox1: TGroupBox;
    EdtCodMod: TEdit;
    Panel5: TPanel;
    dbdtpFechaSol: TwwDBDateTimePicker;
    GroupBox2: TGroupBox;
    EdtTipAso: TEdit;
    edtSituacion: TEdit;
    GroupBox3: TGroupBox;
    dbeDNI: TwwDBEdit;
    GroupBox4: TGroupBox;
    EdtLugPro: TEdit;
    edtUProceso: TEdit;
    EdtUPago: TEdit;
    edtDesPago: TEdit;
    EdtCodUse: TEdit;
    edtDesUse: TEdit;
// Inicio: DPP_201204_CAJ
    BitBtn3: TBitBtn;
// Fin: DPP_201204_CAJ
    procedure BitSalirClick(Sender: TObject);
    procedure dtgPrestamosDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure dtgPrestamosKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure chkTodosClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dtgPrestamosDblClick(Sender: TObject);
    procedure ImagAsoDblClick(Sender: TObject);
    procedure ImaFirmaDblClick(Sender: TObject);
    procedure cargarImaganesDNI;
// Inicio: DPP_201204_CAJ
    procedure BitBtn3Click(Sender: TObject);
// Fin: DPP_201204_CAJ
  private
    { Private declarations }
    procedure AnulaCuoAct(xAsoId, xCreDid, xCreCuota, xCnd : String);
    procedure AnulCuota(tAsoid, tCreDid, tCreCuota, tEstado, xCnd : String ; tCremtoCob: Currency );
  public
     Reg : TlkJSONobject;
    { Public declarations }
    procedure CrgPrestamos(xFiltra:String);
    procedure LimPrestamos();
    procedure AnulaPrestamo(xAsoId, xCreDid, xNroNabo, xFecPre, xCnd : String);
    procedure AnulaAct(xAsoId, xCreDid, xCnd : String);
    function ChkSolicitud(xAsoId:String):Char;

  end;

var
  FOtorPre: TFOtorPre;

implementation

uses CAJDM1, CAJ201b, CAJ100, 
     COBD001; // DPP_201204_CAJ

{$R *.dfm}

procedure TFOtorPre.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFOtorPre.CrgPrestamos(xFiltra:String);
Var xSQL,xAsoId,xImagen,xWhere:String;
begin
  LimPrestamos;
  xAsoId:=Trim(DM1.cdsAso.FieldByName('ASOID').AsString);
  If xFiltra='T' Then xWhere:=' ' Else xWhere:=' AND CREESTID=''02'' ';
  xSQL:='SELECT SubStr(a.Credid,11,5) as Numero,b.TIPCREDES,a.* FROM CRE301 a,CRE110 b Where a.TIPCREID=b.TIPCREID AND a.ASOID ='+QuotedStr(Trim(xAsoId))+xWhere+' Order By a.CREFOTORG ';
  DM1.cdsSolicitud.Close;
  DM1.cdsSolicitud.DataRequest(xSQL);
  DM1.cdsSolicitud.Open;
  If DM1.cdsSolicitud.RecordCount > 0 Then DM1.cdsSolicitud.Last;
  TNumericField(DM1.cdsSolicitud.fieldbyname('CREMTOOTOR')).DisplayFormat:='###,###.#0';
  TNumericField(DM1.cdsSolicitud.fieldbyname('CRESDOACT')).DisplayFormat:='###,###.#0';
end;

procedure TFOtorPre.LimPrestamos;
begin
  DM1.cdsSolicitud.Close;
  DM1.cdsSolicitud.DataRequest('SELECT SubStr(a.Credid,11,5) As Numero,b.TIPCREDES,a.* FROM CRE301 a,CRE110 B WHERE A.TIPCREID=B.TIPCREID AND A.ASOID ='+QuotedStr('!@#$%^&*+/*')+' Order By a.CREFOTORG ');
  DM1.cdsSolicitud.Open;
end;

procedure TFOtorPre.dtgPrestamosDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
  if (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='21') Or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='23') Or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='26') or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='24') Then
      begin
        dtgPrestamos.Canvas.Font.Color := clGreen;
        dtgPrestamos.DefaultDrawDataCell(rect,Field,State);
      end;

  if (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='12') Or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='22') Or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='29') Then
     begin
        dtgPrestamos.Canvas.Font.Color := $00FF5BFF;
        dtgPrestamos.DefaultDrawDataCell(rect,Field,State);
      end;

  If (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='13') Or
     (DM1.cdsSolicitud.FieldByName('CREESTID').AsString='04')  Then
     begin
        dtgPrestamos.Canvas.Font.Color := clRed;
        dtgPrestamos.DefaultDrawDataCell(rect,Field,State);
      end;

end;

procedure TFOtorPre.dtgPrestamosKeyPress(Sender: TObject; var Key: Char);
begin
   If Key=#13 Then
      dtgPrestamos.OnDblClick(dtgPrestamos)

end;

procedure TFOtorPre.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

procedure TFOtorPre.chkTodosClick(Sender: TObject);
begin
If chkTodos.Checked Then FOtorPre.CrgPrestamos('T') Else FOtorPre.CrgPrestamos('P') ;
end;

procedure  TFOtorPre.cargarImaganesDNI;
begin
//--Ir al servicio de consulta de Reniec en General--//
  IF DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'ACT_RENIEC_MAESTRO')='S' THEN
  Begin
    Try
       Reg :=DM1.ConsultaReniec(DM1.cdsAso.FieldByName('ASODNI').AsString,'000440',DM1.wUsuario,false);
    Except
       On E: Exception do
       Begin
          MessageDlg('NO ES POSIBLE CONECTAR CON EL SERVICIO CONSULTA RENIEC!', mtError,[mbOk],0);
          Reg:= nil;
          Exit;
       End;
    End;
    try
      if ( Reg.Field['ERROR'].value <> null ) then
      begin
        MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
        Exit;
      end;
    except
      on E: Exception do
      begin
      end;
    end;

    if ( (Reg.Field['ICONO'].value = 0) and (Reg.Field['MENSAJE'].value <> null) ) then
    begin
      MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
      Exit;
    end;
  end
  else
  begin
     Exit;
  End;
  ShowImageFromBase64(Reg.Field['FOTO'].Value, ImagAso);
  ShowImageFromBase64(Reg.Field['FIRMAJPG'].Value, ImaFirma);
end;

procedure TFOtorPre.FormActivate(Sender: TObject);
begin
  dbdtpFechaSol.Date:=DM1.FechaSys;
  //DM1.xMstRn:='Cuo'; DM1.CargaDatosReniec(DM1.cdsAso.FieldByName('ASODNI').AsString );
  cargarImaganesDNI;
end;

procedure TFOtorPre.dtgPrestamosDblClick(Sender: TObject);
var xAsoId,xCreDid,xCreEstid,xSQL:String;
    Puntero: TBookmark;
begin
If dtgPrestamos.DataSource.DataSet.RecordCount=0 Then Exit;
xAsoId  := DM1.cdsSolicitud.fieldbyname('ASOID').AsString;
xCreDid := DM1.cdsSolicitud.fieldbyname('CREDID').AsString;
xCreEstid:=DM1.cdsSolicitud.fieldbyname('CREESTID').AsString;
Puntero := DM1.cdsSolicitud.GetBookmark;
Case StrToInt(xCreEstid) Of  4:Begin End; 12:Begin End; 13:Begin End; 22:Begin End; 29:Begin End; Else Begin DM1.EvaluaSaldos(xAsoId,xCreDid); DM1.CrgDatos;  End; End;
DM1.cdsSolicitud.GotoBookmark(Puntero);
fCronoPag:=Nil;
fCronoPag:= TfCronoPag.create(self);
If (xCreEstid='04') Or (xCreEstid='13') Then
    Begin
      MessageDlg('PRESTAMO : '+DM1.cdsSolicitud.fieldbyname('CREESTADO').AsString+#13+#13+'FECHA : '+DM1.cdsSolicitud.fieldbyname('CREFANUL').AsString+#13+#13+'MOTIVO : '+DM1.cdsSolicitud.fieldbyname('CREMENOBS').AsString+#13+#13+'USUARIO  : '+DM1.cdsSolicitud.fieldbyname('USERANUL').AsString , mtError, [mbOk], 0);
    End;
fCronoPag.LimpiaFlgvar(xAsoId, xCreDid);
DM1.CargaCronograma(xAsoId,xCreDid);
fCronoPag.Showmodal;
fCronoPag.free;

end;

procedure TFOtorPre.AnulaAct(xAsoId, xCreDid, xCnd: String);
var xSQL:String;
begin
xSQL:='SELECT ASOID,CREDID,CREESTID,CREESTADO,CRESDOACT,CREMENOBS,CREFANUL,USERANUL FROM CRE301 WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid)) ;
DM1.cdsCobxUse.Close;
DM1.cdsCobxUse.DataRequest(xSQL);
DM1.cdsCobxUse.Open;
If DM1.cdsCobxUse.RecordCount = 1 Then
   Begin
     DM1.cdsCobxUse.Edit;
     If xCnd='ANU' Then
        Begin
          DM1.cdsCobxUse.FieldByName('CREESTID').AsString := '13';
          DM1.cdsCobxUse.FieldByName('CREESTADO').AsString := 'ANULADO';
        End
     Else If xCnd='EXT' Then
        Begin
          DM1.cdsCobxUse.FieldByName('CREESTID').AsString := '04';
          DM1.cdsCobxUse.FieldByName('CREESTADO').AsString := 'EXTORNADO';
        End
     Else If xCnd='ANUAPRO' Then
        Begin
          DM1.cdsCobxUse.FieldByName('CREESTID').AsString := '13';
          DM1.cdsCobxUse.FieldByName('CREESTADO').AsString := 'ANULADO';
        End;

        DM1.cdsCobxUse.FieldByName('CRESDOACT').AsFloat := 0 ;
        Try
        Except
        End;
        DM1.cdsCobxUse.FieldByName('USERANUL').AsString := DM1.wUsuario;
        DM1.cdsCobxUse.FieldByName('CREFANUL').AsDateTime := DM1.FechaSys;
        DM1.cdsCobxUse.ApplyUpdates(0);
        xSQL:='UPDATE CRE301 SET USERANUL='+QuotedStr(DM1.wUsuario)+',CREFANUL=SYSDATE WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid)) ;
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);

   End;
DM1.cdsCobxUse.Close;
DM1.cdsCobxUse.DataRequest('SELECT ASOID,CREDID,CREESTID,CREESTADO,CRESDOACT FROM CRE303 WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid))) ;
DM1.cdsCobxUse.Open;
If DM1.cdsCobxUse.RecordCount = 1 Then
   Begin
     DM1.cdsCobxUse.Edit;
     DM1.cdsCobxUse.FieldByName('CREESTID').AsString := '13';
     DM1.cdsCobxUse.FieldByName('CREESTADO').AsString := 'ANULADO';
     DM1.cdsCobxUse.FieldByName('CRESDOACT').AsFloat := 0 ;
     DM1.cdsCobxUse.ApplyUpdates(0);
   End;
DM1.cdsCobxUse.Close;

DM1.cdsCobxUse.DataRequest('SELECT ASOID,CREDID,CRECUOTA,CREESTID,CREESTADO FROM CRE302 WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid))) ;
DM1.cdsCobxUse.Open;
If DM1.cdsCobxUse.RecordCount > 0 Then
   Begin
     DM1.cdsCobxUse.First;
     While Not DM1.cdsCobxUse.Eof Do
     Begin
        AnulaCuoAct(DM1.cdsCobxUse.FieldByName('ASOID').AsString, DM1.cdsCobxUse.FieldByName('CREDID').AsString, DM1.cdsCobxUse.FieldByName('CRECUOTA').AsString,xCnd);
        DM1.cdsCobxUse.Next;
     End;
   End;

If xCnd='ANU' Then
 Begin
  xSQL:='SELECT ASOID,CREDID,ANULADO,DOCUMENTO FROM DESEFE WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid));
  DM1.cdsCobxUse.Close;
  DM1.cdsCobxUse.DataRequest(xSQL);
  DM1.cdsCobxUse.Open;
  If DM1.cdsCobxUse.RecordCount = 1 Then
     Begin
       DM1.cdsCobxUse.Edit;
       DM1.cdsCobxUse.FieldByName('ANULADO').AsString := 'S';
       DM1.cdsCobxUse.FieldByName('DOCUMENTO').AsString := 'XXXXXX';
       DM1.cdsCobxUse.ApplyUpdates(0);
       MessageDlg('Prestamo Anulado En Caja....!', mtInformation, [mbOk], 0);
     End;
     DM1.cdsCobxUse.Close;
 End;



end;

procedure TFOtorPre.AnulaPrestamo(xAsoId, xCreDid, xNroNabo, xFecPre, xCnd: String);
var tAsoid, tCreDid, tCreCuota, tEstado: String; tCremtoCob: Currency ;
begin
DM1.cdsQry3.Close;
DM1.cdsQry3.DataRequest('SELECT ASOID,CREDID,CRECUOTA,CREFPAG,CREMTOCOB,FORPAGID,CREESTID,CREESTADO,CREESTANT,CREESTANTDES FROM CRE310 WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND NRONABO='+QuotedStr(Trim(xNroNabo))+' AND FORPAGID=''15''  AND CREESTID<>''13'' AND  CREFPAG =To_Date('+QuotedStr(Trim(xFecPre))+',''dd/mm/yyyy'') Order By CREDID,CRECUOTA ') ;
DM1.cdsQry3.Open;
If DM1.cdsQry3.RecordCount > 0 Then
   Begin
     DM1.cdsQry3.First;
     While Not DM1.cdsQry3.Eof Do
     Begin
        tAsoid:=DM1.cdsQry3.FieldByName('ASOID').AsString; tCreDid:=DM1.cdsQry3.FieldByName('CREDID').AsString; tCreCuota:=DM1.cdsQry3.FieldByName('CRECUOTA').AsString;  tCremtoCob:=DM1.cdsQry3.FieldByName('CREMTOCOB').AsFloat;  tEstado:=Trim(DM1.cdsQry3.FieldByName('CREESTANT').AsString)+Trim(DM1.cdsQry3.FieldByName('CREESTANTDES').AsString);
        AnulCuota(tAsoid,tCreDid,tCreCuota,tEstado,xCnd,tCremtoCob);
        DM1.cdsQry3.Next;
     End;
     DM1.cdsQry3.First;
     While Not DM1.cdsQry3.Eof Do
     Begin
        DM1.cdsQry3.Edit;
        DM1.cdsQry3.FieldByName('CREESTID').AsString:='13';
        DM1.cdsQry3.FieldByName('CREESTADO').AsString:='ANULADO';
        DM1.cdsQry3.Next;
     End;
     DM1.cdsQry3.ApplyUpdates(0);

   End;

DM1.cdsQry3.Close;


end;

procedure TFOtorPre.AnulaCuoAct(xAsoId, xCreDid, xCreCuota, xCnd: String);
var xSQL:String;
begin
xSQL:='SELECT ASOID,CREDID,CRECUOTA,CREESTID,CREESTADO FROM CRE302 WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+QuotedStr(Trim(xCreDid))+' AND CRECUOTA='+QuotedStr(Trim(xCreCuota));
DM1.cdsCuotas.Close;
DM1.cdsCuotas.DataRequest(xSQL);
DM1.cdsCuotas.Open;
If DM1.cdsCuotas.RecordCount = 1 Then
   Begin
        DM1.cdsCuotas.Edit;
        If xCnd='ANU' Then
           Begin
              DM1.cdsCuotas.FieldByName('CREESTID').AsString := '13';
              DM1.cdsCuotas.FieldByName('CREESTADO').AsString := 'ANULADO';
           End
        Else If xCnd='EXT' Then
           Begin
              DM1.cdsCuotas.FieldByName('CREESTID').AsString := '04';
              DM1.cdsCuotas.FieldByName('CREESTADO').AsString := 'EXTORNADO';
           End
        Else If xCnd='ANUAPRO' Then
           Begin
              DM1.cdsCuotas.FieldByName('CREESTID').AsString := '13';
              DM1.cdsCuotas.FieldByName('CREESTADO').AsString := 'ANULADO';
           End;

        DM1.cdsCuotas.ApplyUpdates(0);
   end;
DM1.cdsCuotas.Close;


end;

procedure TFOtorPre.AnulCuota(tAsoid, tCreDid, tCreCuota, tEstado, xCnd: String; tCremtoCob: Currency);
Begin
DM1.cdsCobxUse.Close;
// Inicio: DPP_201208_CAJ
DM1.cdsCobxUse.DataRequest('SELECT ASOID,CREDID,CRECUOTA,CREMTOCOB,CREMONLOC, '  +
//                               'CREMONEXT,CRECAPITAL,CREMTOINT,CREMTOFLAT,FORPAGOABR, '  +
                                  'CREMONEXT,CRECAPITAL,CREMTOINT,CREMTOFLAT,MONCOBDESGRAV,FORPAGOABR, '  +
                                  'CREESTID,CREESTADO,NRONABO,FLGPAG,CREDIDNABO,CRESALDO, ' +
                                  'FNABONO,TCAMBIO,CREMTO FROM CRE302 ' +
                                  'WHERE ASOID='+QuotedStr(Trim(tAsoId))+' AND CREDID='+QuotedStr(Trim(tCreDid))+' AND CRECUOTA='+QuotedStr(Trim(tCreCuota))) ;
// Fin: DPP_201208_CAJ
DM1.cdsCobxUse.Open;
If DM1.cdsCobxUse.RecordCount > 0 Then
   Begin
      DM1.cdsCobxUse.Edit;
      DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat:= DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat-tCremtoCob;
      If DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat > 0 Then
         Begin
           DM1.cdsCobxUse.FieldByName('CREMONLOC').AsFloat:= DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat;
           if DM1.cdsCobxUse.FieldByName('TCAMBIO').AsFloat>0 then
              DM1.cdsCobxUse.FieldByName('CREMONEXT').AsFloat:= (DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat / DM1.cdsCobxUse.FieldByName('TCAMBIO').AsFloat)
           else
              DM1.cdsCobxUse.FieldByName('CREMONEXT').AsFloat:= 0;
         End
      Else
         Begin
           DM1.cdsCobxUse.FieldByName('CREMONLOC').AsFloat:= 0;
           DM1.cdsCobxUse.FieldByName('CREMONEXT').AsFloat:= 0;
           DM1.cdsCobxUse.FieldByName('TCAMBIO').AsFloat:=   0;
         End;

      DM1.cdsCobxUse.FieldByName('CREESTID').AsString :=Copy(tEstado,1,2);
      DM1.cdsCobxUse.FieldByName('CREESTADO').AsString :=Copy(tEstado,3,25);
      DM1.cdsCobxUse.FieldByName('NRONABO').AsString :='';
      DM1.cdsCobxUse.FieldByName('CRECAPITAL').AsFloat :=0;
      DM1.cdsCobxUse.FieldByName('CREMTOINT').AsFloat :=0;
      DM1.cdsCobxUse.FieldByName('CREMTOFLAT').AsFloat :=0;
// Inicio: DPP_201208_CAJ
      DM1.cdsCobxUse.FieldByName('MONCOBDESGRAV').AsFloat :=0;
// Fin: DPP_201208_CAJ
      DM1.cdsCobxUse.FieldByName('FLGPAG').AsString :='';
      DM1.cdsCobxUse.FieldByName('CREDIDNABO').AsString :='';
      DM1.cdsCobxUse.FieldByName('FNABONO').AsString :='';
      DM1.cdsCobxUse.FieldByName('CRESALDO').AsFloat := (DM1.cdsCobxUse.FieldByName('CREMTO').AsFloat-DM1.cdsCobxUse.FieldByName('CREMTOCOB').AsFloat);
      DM1.cdsCobxUse.ApplyUpdates(0);
   End;
DM1.cdsCobxUse.Close;

end;

function TFOtorPre.ChkSolicitud(xAsoId: String): Char;
var xSQL:String;
    xResult:Char;
begin
xSQL:='SELECT IDEVAL,FECEVAL,IDRESEVAL,ASOID,CREDID,CREFOTORG FROM EVAL_RES_CAB '+
      'WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID IS NULL AND NVL(ANUEVAL,''01'')<>''13'' AND IDRESEVAL IN (''0'',''1'') AND FECEVAL='+QuotedStr(DateToStr(DM1.FechaSys));
DM1.cdsQry3.Close;
DM1.cdsQry3.DataRequest(xSQL);
DM1.cdsQry3.Open;
xResult:='2';
If DM1.cdsQry3.RecordCount=1 Then
   Begin
       If DM1.cdsQry3.FieldByName('IDRESEVAL').AsString='0' Then
          Begin
             xResult:='0';
          End;
       If DM1.cdsQry3.FieldByName('IDRESEVAL').AsString='1' Then
          Begin
             xResult:='1';
          End;
   End
Else
   Begin
       xResult:='2';
   End;

   DM1.cdsQry3.Close;
   Result:=xResult;
end;

procedure TFOtorPre.ImagAsoDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsAso.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;
end;

procedure TFOtorPre.ImaFirmaDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsAso.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;

end;

procedure TFOtorPre.BitBtn3Click(Sender: TObject);
// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
var
   xSQL : String;
   nCuoVen : Integer;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
begin

   // Inicio SPP_201401_CAJ
   If (dtgPrestamos.DataSource.DataSet.RecordCount=0) OR (DM1.cdsSolicitud.FieldByName('CREESTID').AsString<>'02') Then Exit;
   // Fin SPP_201401_CAJ
   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If Length(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)), 'CAJ_CON_APE_CIE', 'FCIERRE'))) > 0 Then
   Begin
      MessageDlg('CAJA YA FUE CERRADA PARA EL DIA DE HOY!! ', mtError, [mbOk], 0);
      Exit;
   End;
   // Inicio HPC_201907_CAJ
   {
// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
   xSQL:='SELECT ASOID FROM CRE302 WHERE ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' AND (TO_CHAR(CREFVEN,''YYYYMM'')<TO_CHAR(SYSDATE,''YYYYMM'') '+
         'OR (CREFVEN<>CREFVENINI)) AND CREESTID IN (''02'',''11'',''27'',''14'') ';
   If DM1.CountReg(xSQL)>0 Then
   Begin
      //MessageDlg('CUOTAS VENCIDAS / DIFERIDAS!! ', mtError, [mbOk], 0);
   End
   else
   begin
      nCuoVen:=strtoint(DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'CAJA_CUO_PEN_COB'));
      //MessageDlg('CREDITO NORMAL!! ', mtError, [mbOk], 0);
      xSQL:='SELECT ASOID FROM CRE302 '
           + 'WHERE ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)
           +  ' AND ( TO_CHAR(CREFVEN,''YYYYMM'')>=TO_CHAR(SYSDATE,''YYYYMM'')OR (CREFVEN=CREFVENINI)) '
           +  ' AND CREESTID IN (''02'',''11'',''27'',''14'') ';
      If DM1.CountReg(xSQL)<=nCuoVen Then
         Begin
            //MessageDlg('No tiene Cuotas Pendiente Mayor a 2!! ', mtError, [mbOk], 0);
         End
         else
         begin
             //MessageDlg('Cuotas Pendiente Mayor a 2!! ', mtError, [mbOk], 0);
             xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
                  +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
                  +  ' and estado=''2'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
             If DM1.CountReg(xSQL)>0 Then
                Begin
                   //MessageDlg('Tiene Solicitud de Documentos vigente y Entregada!! ', mtError, [mbOk], 0);
                End
                else
                begin
                   xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
                        +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
                        +  ' and estado=''1'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
                   If DM1.CountReg(xSQL)=0 Then
                      Begin
                         MessageDlg('NO PUEDE REALIZAR OPERACIÓN, NO TIENE SOLICITUD DE DOCUMENTACIÓN CREDITICIA VIGENTE!! ', mtError, [mbOk], 0);
                         Exit;
                      End
                   else
                   begin
                       xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
                            +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
                            +  ' and estado=''1'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
                       If DM1.CountReg(xSQL)>0 Then
                          Begin
                            MessageDlg('NO PUEDE REALIZAR OPERACIÓN, DEBE SOLICITAR DOCUMENTO TRAMITADO EN CRÉDITOS', mtError, [mbOk], 0);
                            Exit;
                          End
                   end;
                end;
         end;
   end;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
   }
   // Fin HPC_201907_CAJ
   Dm1.vsCobranza :='E';
   try
      FNuevoPago := TFNuevoPago.Create(self);
      FNuevoPago.Caption :='Pago Efectivo - '+dbeApeNom.Text;
      FNuevoPago.ShowModal;
   finally
      FNuevoPago.Free;
   end;
   chkTodosClick(self);
   
end;

end.



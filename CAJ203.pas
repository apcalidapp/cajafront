unit CAJ203;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ203.pas
// Formulario              : FPlanillaDet
// Fecha de Creación       : 29/10/2021
// Autor                   : Hugo Noriega
// Objetivo                : Detalle Compra de Deuda
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// CAJ_202103_HPC : 29/10/2021 - Opción Compra de Deuda
// CAJ_202104_HPC : Opción Compra de Deuda - Contabilidad
// HPC_202202_CAJ :  Cambios de agendamiento

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, DB, Wwdatsrc,
  DBClient, wwclient, Excel2000, ComObj, Mask, ExtCtrls, fcButton, fcImgBtn,
  fcShapeBtn, ComCtrls, ppEndUsr, ppParameter, ppBands, ppCtrls, ppVar,
  ppPrnabl, ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDB,
  ppDBPipe, ppDBBDE, wwdblook;

type
  TFPlanillaDet = class(TForm)
    dbgDatos: TwwDBGrid;
    BitSalir: TBitBtn;
    cdsPlanillaDet: TwwClientDataSet;
    dsPlanillaDet: TwwDataSource;
    btnGenPlanilla: TBitBtn;
    btnExcelPlanilla: TBitBtn;
    sdlgGuardaArchivo: TSaveDialog;
    btnExcelCitas: TBitBtn;
    Panel1: TPanel;
    btnEnviado: TBitBtn;
    btnCerrado: TBitBtn;
    btnAnular: TBitBtn;
    gbRango: TGroupBox;
    Label3: TLabel;
    DtpFecIni: TDateTimePicker;
    BitBuscar: TfcShapeBtn;
    Panel2: TPanel;
    Label1: TLabel;
    mePlanilla: TMaskEdit;
    Label2: TLabel;
    meEstado: TMaskEdit;
    btnCitasHoja: TBitBtn;
    btnExcluir: TBitBtn;
    btnImpPlan: TBitBtn;
    cdsReporte: TwwClientDataSet;
    dsReporte: TwwDataSource;
    ppdbRep: TppBDEPipeline;
    pprRep: TppReport;
    ppParameterList1: TppParameterList;
    ppdRep: TppDesigner;
    Label5: TLabel;
    DBLkOfiDes: TwwDBLookupCombo;
    Panel3: TPanel;
    EdtOfiDes: TEdit;
    cdsBoveda: TwwClientDataSet;
    dsBoveda: TwwDataSource;
    Label6: TLabel;
    Panel4: TPanel;
    edtBoveda: TEdit;
    codBoveda: TEdit;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel15: TppLabel;
    ppLine1: TppLine;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppDBText12: TppDBText;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppDBText9: TppDBText;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLine2: TppLine;
    ppDBText5: TppDBText;
    ppLabel9: TppLabel;
    ppDBText7: TppDBText;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText6: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBText4: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppShape2: TppShape;
    ppDBCalc2: TppDBCalc;
    ppLabel8: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppShape3: TppShape;
    ppLabel10: TppLabel;
    ppDBCalc3: TppDBCalc;
    Label7: TLabel;
    meFecha: TMaskEdit;
    bbtnApertura: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure btnGenPlanillaClick(Sender: TObject);
    procedure btnExcelPlanillaClick(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure btnExcelCitasClick(Sender: TObject);
    procedure dbgDatosDblClick(Sender: TObject);
    procedure btnEnviadoClick(Sender: TObject);
    procedure btnCerradoClick(Sender: TObject);
    procedure btnAnularClick(Sender: TObject);
    procedure BitBuscarClick(Sender: TObject);
    procedure btnCitasHojaClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImpPlanClick(Sender: TObject);
    procedure DBLkOfiDesNotInList(Sender: TObject; LookupTable: TDataSet;
      NewValue: String; var Accept: Boolean);
    procedure DBLkOfiDesExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure bbtnAperturaClick(Sender: TObject);
  private
    { Private declarations }
    sLink : String;
    vs_Jefe, vs_Usu_Jefe,vs_Jefe_Area : String;
    function cargarDepartamentos(dptoIdDefault:String) : string;
    function cargarProvincias(dptoId,provIdDefault:String) : string;
    function cargarDistritos(ciudId,zipIdDefault:String) : string;
    function cargarEntidadRecaudadora(codEntBan,codEntRecDefault:String) : string;
  public
    { Public declarations }
    sTipo : String;
    nPlanilla : Integer;
    nTOTAL : Double;
    nMonTot : Double;
    sEstado : String;
    sBoveda : String;
    procedure Datos_Nuevo;
    procedure Datos_Edita;
    Procedure GeneraExcel;
    Procedure GeneraExcelCitas;
    Procedure GeneraExcelCitasPorHoja;
    procedure Botones;
    procedure Datos_Limpiar;
    procedure ExcelBordes( Sheet_n: Variant; nFila, nColumna : Integer);
  end;

var
  FPlanillaDet: TFPlanillaDet;

implementation

uses CAJDM1, CAJ204;

{$R *.dfm}

procedure TFPlanillaDet.FormActivate(Sender: TObject);
var
  xSQL : String;
  xDeuda : Currency;
begin
  sLink:=' ';
  sLink:=' ';
  mePlanilla.Text:='';

   xSQL:='select NVL(MAX(VALDES1),'' '') VALDES1, NVL(MAX(VALDES2),''XX'') VALDES2 from DB2ADMIN.CRE_TABLA_PARAMETRO '
        +' WHERE CODTAB='+QuotedStr('CAJA')+' AND CODDET='+QuotedStr('CARGO')+' AND CODEST=1';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  vs_Jefe_Area   := DM1.cdsQry.FieldByName('VALDES1').AsString;


  xSQL:='select NVL(MAX(VALDES1),'' '') VALDES1, NVL(MAX(VALDES2),''XX'') VALDES2 from DB2ADMIN.CRE_TABLA_PARAMETRO '
        +' WHERE CODTAB='+QuotedStr('CAJA')+' AND CODDET='+QuotedStr('JEFE_CAJA')+' AND CODEST=1';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  vs_Jefe    := DM1.cdsQry.FieldByName('VALDES1').AsString;

  xSQL:='select ''$$''||NVL(MAX(VALDES1),''$$'') ||''$$''|| NVL(MAX(VALDES2),''$$'') ||''$$''|| NVL(MAX(VALDES3),''$$'') ||''$$''|| NVL(MAX(VALDES4),''$$'')||''$$'' VALDES '
       + ' from DB2ADMIN.CRE_TABLA_PARAMETRO '
       +' WHERE CODTAB='+QuotedStr('CAJA')+' AND CODDET='+QuotedStr('USU_APE_CD')+' AND CODEST=1';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  vs_Usu_Jefe:= DM1.cdsQry.FieldByName('VALDES').AsString;

  xSQL:='SELECT CODBOV, DESBOV, ESTADO FROM DB2ADMIN.CAJ_BOVEDA_MAE '
       +' WHERE NVL(ESTADO,''X'')=''A'' '
       +' ORDER BY CODBOV';
  cdsBoveda.Close;
  cdsBoveda.DataRequest(xSQL);
  cdsBoveda.Open;

  DBLkOfiDes.LookupField:='CODBOV';
  DBLkOfiDes.LookupTable:=cdsBoveda;

  DBLkOfiDes.Selected.Clear;
  DBLkOfiDes.Selected.Add('CODBOV'#9'6'#9'Id.'#9#9);
  DBLkOfiDes.Selected.Add('DESBOV'#9'20'#9'Bóveda'#9#9);


  gbRango.Visible:=False;
  if sTipo='N' then
  begin
     DtpFecIni.Date:=DM1.FechaSys + 1;
     DtpFecIni.MinDate:=DM1.FechaSys + 1;
     gbRango.Visible:=True;
     btnGenPlanilla.Visible  :=True;
     btnExcelPlanilla.Visible:=False;
     btnExcelCitas.Visible:=False;
     btnCitasHoja.Visible:=False;
     btnEnviado.Visible:=False;
     btnCerrado.Visible:=False;
     btnAnular.Visible:=False;
     btnExcluir.Visible:=False;
     btnImpPlan.Visible:=False;
     bbtnApertura.Visible:=False;
     Datos_Limpiar;
  end;

  if sTipo='E' then
     Datos_Edita;
end;

procedure TFPlanillaDet.Datos_Edita;
var
  xSQL : String;
  xDeuda : Double;
  xPagado : Double;
Begin
  btnGenPlanilla.Visible  :=False;
  btnExcelPlanilla.Visible:=True;
  //btnExcelCitas.Visible:=True;
  btnCitasHoja.Visible:=True;
  mePlanilla.Text:=IntToStr(nPlanilla);

  Botones;
       
  xSQL:=' '
    +' SELECT C.NUMPLAN, X.CODCOMDEU, X.ASOID, A.CREDID, X.MONCOMDEU, A.ASODNI,'
    +' X.ASOAPENOM, X.FECREG, X.CODCOMDEUDET, X.CODCOMDEU, X.CODENT, ABRENTBAN, NROCREENT, '
    +' NVL(C.FECHACITA, X.FECHACITA) FECHACITA, NVL(C.HORACITA, X.HORACITA) HORACITA,'
    +' X.LUGARCITA, X.ZIPIDCITA, X.CODENTBAN, X.CODENTREC, C.NUMREG, MOTNOPAGCOD, nvl(C.CODBOV, 1) CODBOV, C.MONPAG, C.OBSERV, NVL(C.PAGADO,''N'')PAGADO ,'
    +' C.FECREG, C.USUREG, NUMCOM, FECCOM, C.PAGOENT, C.PAGOEFE, X.MONCOMDEU - (C.PAGOENT + C.PAGOEFE) PAGOBOV, '
    +' DB2ADMIN.SF_SIO_CONTACTO_CELULAR(A.ASOID) CELULAR, A.CREMTOGIR, EXCBOVEXC, '
    +' CASE WHEN C.PAGADO = ''S'' THEN ''SI'' WHEN C.PAGADO = ''N'' THEN ''NO'' ELSE '' '' END ESTADO_PAG,'
    +' CASE WHEN C.PAGADO = ''S'' THEN X.MONCOMDEU - (C.PAGOENT + C.PAGOEFE) else 0 END MONDIFE, PAGOENT, PAGOEFE,'
    +' CASE WHEN NVL(ACEPTA_ESTADO, ''S'') = ''S'' THEN ''S'' ELSE ''N'' END ACEPTA_ESTADO, ACEPTA_FECHA,'
    +' '' '' TIPOPAGO '
    +' FROM DB2ADMIN.CAJ_PLAN_COM_DEU_DET C,'
    +' ( '
    +'   SELECT A.ASOAPENOM, A.CODCOMDEU, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
    +'   B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
    +'   B.ZIPIDCITA, B.LUGARCITA '
    +'   FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C '
    +'   WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S'' '
    +'   AND B.CODENT=C.CODENTBAN(+) '
    +'   AND B.CREDID IS NOT NULL '
    +'   AND EXISTS ( '
    +'     SELECT X.CODCOMDEUDET FROM DB2ADMIN.CAJ_PLAN_COM_DEU_DET X WHERE X.NUMPLAN = '+IntToStr(nPlanilla)+' AND X.CODCOMDEUDET = B.CODCOMDEUDET '
    +'   ) '
    +' ) X, '
    +' DB2ADMIN.CRE301  A '
    +' WHERE C.NUMPLAN = '+IntToStr(nPlanilla)+' '
    +' AND C.CODCOMDEUDET = X.CODCOMDEUDET '
    +' AND X.ASOID = A.ASOID '
    +' AND X.CREDID = A.CREDID '
    +' order by NUMREG ';
  cdsPlanillaDet.Close;
  cdsPlanillaDet.DataRequest(xSQL);
  cdsPlanillaDet.Open;

  codBoveda.Text :=  sBoveda;
  IF (codBoveda.Text <> '') And (cdsBoveda.Locate('CODBOV', VarArrayof([codBoveda.Text]), [])) THEN
      edtBoveda.Text := cdsBoveda.fieldbyname('DESBOV').AsString;

  xDeuda  :=0;
  xPagado :=0;

  cdsPlanillaDet.First;
  While Not cdsPlanillaDet.Eof Do
  Begin
     if (cdsPlanillaDet.fieldbyname('PAGADO').AsString='S') or
        (cdsPlanillaDet.fieldbyname('PAGADO').AsString='N') then
     begin
        xDeuda := xDeuda  + cdsPlanillaDet.fieldbyname('MONCOMDEU').AsCurrency;
        xPagado:= xPagado + cdsPlanillaDet.fieldbyname('MONPAG').AsCurrency;
     end;
     cdsPlanillaDet.Next;
  End;
  cdsPlanillaDet.First;

  dbgDatos.Selected.Clear;
  dbgDatos.Selected.Add('NUMREG'    + #9 +  '2' + #9 + '#');
  dbgDatos.Selected.Add('ACEPTA_ESTADO' + #9 + '08' + #9 + 'Aceptado~Prosegur');
  dbgDatos.Selected.Add('ASOAPENOM' + #9 + '28' + #9 + 'Apellidos y Nombres del Docente');
  dbgDatos.Selected.Add('ASODNI'    + #9 + '10' + #9 + 'Número de~Documento'); // periodo de boleta
  dbgDatos.Selected.Add('ABRENTBAN' + #9 + '15' + #9 + 'Entidad~Financiera'); // año
  dbgDatos.Selected.Add('NROCREENT' + #9 + '15' + #9 + 'N° de Crédito'); // Mes del Periodo
  dbgDatos.Selected.Add('MONCOMDEU' + #9 + '12' + #9 + 'Monto a Pagar~ S/'); // Fecha inicio del Periodo

  dbgDatos.Selected.Add('ESTADO_PAG'    + #9 + '6'  + #9 + 'Pagado~Si/No');
  dbgDatos.Selected.Add('PAGOENT'       + #9 + '10' + #9 + 'Pago Entidad~S/');
  dbgDatos.Selected.Add('PAGOEFE'       + #9 + '10' + #9 + 'Dev.Efectivo~S/');
  dbgDatos.Selected.Add('MONDIFE'       + #9 + '08' + #9 + 'Dev.Bóveda~ S/');
  dbgDatos.Selected.Add('MONPAG'        + #9 + '12' + #9 + 'Monto Pagado~ S/');
  dbgDatos.Selected.Add('FECHACITA'     + #9 + '12' + #9 + 'Fecha de~Cita');
  dbgDatos.Selected.Add('HORACITA'      + #9 + '05' + #9 + 'Hora de~Cita');
  dbgDatos.SetControlType('ACEPTA_ESTADO', fctCheckBox, 'S;N');
  dbgDatos.ApplySelected;

  TNumericField(cdsPlanillaDet.fieldbyname('MONCOMDEU')).DisplayFormat:='###,###.#0';
  TNumericField(cdsPlanillaDet.fieldbyname('MONPAG')).DisplayFormat:='###,###.#0';
  TNumericField(cdsPlanillaDet.fieldbyname('MONDIFE')).DisplayFormat:='###,###.#0';
  TNumericField(cdsPlanillaDet.fieldbyname('PAGOENT')).DisplayFormat:='###,###.#0';
  TNumericField(cdsPlanillaDet.fieldbyname('PAGOEFE')).DisplayFormat:='###,###.#0';
  dbgDatos.ColumnByName('MONCOMDEU').FooterValue := floattostrf(xDeuda, ffNumber, 15, 2);
  dbgDatos.ColumnByName('MONPAG').FooterValue := floattostrf(xPagado, ffNumber, 15, 2);
  nTOTAL  := xDeuda;

  If nMonTot <> nTOTAL then
  begin
      xSQL:='update db2admin.CAJ_PLAN_COM_DEU_CAB '
           +   ' SET MONTOT='+ FloatToStr(nTOTAL)
           + ' WHERE NUMPLAN='+inttostr(nPlanilla);  //  cdsPlanillaDet.FieldbyName('NUMPLAN').AsString;
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Execute;
  End;
end;

procedure TFPlanillaDet.Botones;
begin
  btnCerrado.Visible:=False;
  btnEnviado.Visible:=False;
  btnAnular.Visible:=False;
  btnExcluir.Visible:=False;
  bbtnApertura.Visible:=False;
  if sEstado='I' then
  begin
     btnEnviado.Visible:=True;
     meEstado.Text:='INICIAL';
     btnExcluir.Visible:=True;
  end;
  if sEstado='E' then
  begin
     btnEnviado.Visible:=False;
     btnCerrado.Visible:=True;
     meEstado.Text:='ENVIADO'
  end;
  if sEstado='C' then
  begin
     btnCerrado.Visible:=False;
     btnEnviado.Visible:=False;
     btnAnular.Visible:=False;
     if Pos(DM1.wUsuario, vs_Usu_Jefe)>0 then
        bbtnApertura.Visible:=True;
     meEstado.Text:='CERRADO'
  end;
  if sEstado='A' then
  begin
     btnCerrado.Visible:=False;
     btnEnviado.Visible:=False;
     btnAnular.Visible:=False;
     meEstado.Text:='ANULADO'
  end;
end;

procedure TFPlanillaDet.Datos_Nuevo;
var
  xSQL : String;
  xDeuda : Currency;
begin
  btnGenPlanilla.Visible  :=True;
  btnExcelPlanilla.Visible:=False;
  btnExcelCitas.Visible:=False;
  btnCitasHoja.Visible:=False;
  btnEnviado.Visible:=False;
  btnCerrado.Visible:=False;
  btnAnular.Visible:=False;

  xSQL:=''
    +' SELECT * FROM ( '
    +' SELECT BB.CODCOMDEU, BB.CODCOMDEUDET, AA.ASOID, AA.CREDID, AA.ASODNI, AA.ASOAPENOM, BB.ABRENTBAN, BB.FECHACITA, BB.HORACITA,  '
    +' BB.MONCOMDEU, BB.NROCREENT, DENSE_RANK() OVER(PARTITION BY AA.ASOID ORDER BY FECHACITA,HORACITA,BB.FECREG) NUMREG  '
    +' FROM DB2ADMIN.CRE301 AA, (   '
    +'   SELECT A.CODCOMDEU, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, B.NROCREENT  '
    +'   FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C '
    +'   WHERE A.CODCOMDEU = B.CODCOMDEU AND A.CODESTDEU = 3 AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
    +'   AND B.CODENT=C.CODENTBAN(+) AND NOT EXISTS (   '
    +'     SELECT * FROM (    '
    +'       SELECT Y.ASOID, Y.CODCOMDEUDET FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB X, DB2ADMIN.CAJ_PLAN_COM_DEU_DET Y  '
{    +'       WHERE ESTPLAN IN (''I'',''E'') AND X.NUMPLAN=Y.NUMPLAN AND Y.PAGADO = ''S''   '}
    +'       WHERE X.NUMPLAN=Y.NUMPLAN AND (ESTPLAN IN (''I'',''E'') OR (ESTPLAN=''C'' AND Y.PAGADO = ''S''))   '
    +'     ) XX WHERE XX.ASOID = A.ASOID AND XX.CODCOMDEUDET = B.CODCOMDEUDET   '
    +'   )    '
    +'   AND b.CODBOV = '+DBLkOfiDes.Text+'  '
    +'   AND B.CREDID IS NOT NULL   '
    +'   AND B.FECHACITA = '+QuotedStr(DateToStr(DtpFecIni.Date))
    +' ) BB   '
    +' WHERE AA.ASOID = BB.ASOID AND AA.CREDID = BB.CREDID  '
    +' AND AA.FIRMADOC IS NOT NULL   '
    +' AND AA.CREESTID NOT IN (''13'',''04'')  '
    +' AND AA.ESTAUTCRE = ''02''  '
    +' AND NVL(AA.AUD_ESTADO,''P'')=''P'' '
    +' ) ORDER BY NUMREG';

  Screen.Cursor:=crHourGlass;
  cdsPlanillaDet.Close;
  cdsPlanillaDet.DataRequest(xSQL);
  cdsPlanillaDet.Open;
  Screen.Cursor:=crDefault;

  cdsPlanillaDet.First;
  While Not cdsPlanillaDet.Eof Do
  Begin
     xDeuda := xDeuda + cdsPlanillaDet.fieldbyname('MONCOMDEU').AsCurrency;
     cdsPlanillaDet.Next;
  End;
  cdsPlanillaDet.First;

  dbgDatos.Selected.Clear;
  dbgDatos.Selected.Add('NUMREG'    + #9 +  '3' + #9 + '#');
  dbgDatos.Selected.Add('ASOAPENOM' + #9 + '35' + #9 + 'Apellidos y Nombres del Docente');
  dbgDatos.Selected.Add('ASODNI'    + #9 + '10' + #9 + 'Número de~Documento');
  dbgDatos.Selected.Add('ABRENTBAN' + #9 + '30' + #9 + 'Entidad~Financiera');
  dbgDatos.Selected.Add('NROCREENT' + #9 + '24' + #9 + 'N° de Crédito');
  dbgDatos.Selected.Add('MONCOMDEU' + #9 + '12' + #9 + 'Monto a Pagar~S/');
  dbgDatos.Selected.Add('FECHACITA' + #9 + '11' + #9 + 'Fecha de~Cita');
  dbgDatos.Selected.Add('HORACITA'  + #9 + '05' + #9 + 'Hora de~Cita');

  dbgDatos.ApplySelected;

  TNumericField(cdsPlanillaDet.fieldbyname('MONCOMDEU')).DisplayFormat:='###,###.#0';
  dbgDatos.ColumnByName('MONCOMDEU').FooterValue := floattostrf(xDeuda, ffNumber, 15, 2);

  btnGenPlanilla.Visible:=True;
End;

procedure TFPlanillaDet.Datos_Limpiar;
var
  xSQL : String;
  xDeuda : Currency;
begin
  btnGenPlanilla.Visible  :=True;
  btnExcelPlanilla.Visible:=False;
  btnExcelCitas.Visible:=False;
  btnCitasHoja.Visible:=False;
  btnEnviado.Visible:=False;
  btnCerrado.Visible:=False;
  btnAnular.Visible:=False;

  xSQL:=''
    +' SELECT * FROM ( '
    +' SELECT BB.CODCOMDEU, BB.CODCOMDEUDET, AA.ASOID, AA.CREDID, AA.ASODNI, AA.ASOAPENOM, BB.ABRENTBAN, BB.FECHACITA, BB.HORACITA,  '
    +' BB.MONCOMDEU, BB.NROCREENT, DENSE_RANK() OVER(PARTITION BY AA.ASOID ORDER BY FECHACITA,HORACITA,BB.FECREG) NUMREG  '
    +' FROM DB2ADMIN.CRE301 AA, (   '
    +'   SELECT A.CODCOMDEU, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, B.NROCREENT  '
    +'   FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C '
    +'   WHERE A.CODCOMDEU = B.CODCOMDEU AND A.CODESTDEU = 3 AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
    +'   AND B.CODENT=C.CODENTBAN(+) AND NOT EXISTS (   '
    +'     SELECT * FROM (    '
    +'       SELECT Y.ASOID, Y.CODCOMDEUDET FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB X, DB2ADMIN.CAJ_PLAN_COM_DEU_DET Y  '
    +'       WHERE ESTPLAN IN (''I'',''E'') AND X.NUMPLAN=Y.NUMPLAN   '
    +'     ) XX WHERE XX.ASOID = A.ASOID AND XX.CODCOMDEUDET = B.CODCOMDEUDET   '
    +'   )    '
    +'   AND B.CREDID IS NOT NULL   '
    +'   AND B.FECHACITA > TRUNC(SYSDATE) AND ROWNUM = 0 '
    +' ) BB   '
    +' WHERE AA.ASOID = BB.ASOID AND AA.CREDID = BB.CREDID  '
    +' AND AA.FIRMADOC IS NOT NULL   '
    +' AND AA.CREESTID NOT IN (''13'',''04'')  '
    +' AND AA.ESTAUTCRE = ''02''  '
    +' AND NVL(AA.AUD_ESTADO,''P'')=''P'' '
    +' ) ORDER BY NUMREG';
  cdsPlanillaDet.Close;
  cdsPlanillaDet.DataRequest(xSQL);
  cdsPlanillaDet.Open;

  xDeuda := 0;

  dbgDatos.Selected.Clear;
  dbgDatos.Selected.Add('NUMREG'    + #9 +  '3' + #9 + '#');
  dbgDatos.Selected.Add('ASOAPENOM' + #9 + '35' + #9 + 'Apellidos y Nombres del Docente');
  dbgDatos.Selected.Add('ASODNI'    + #9 + '10' + #9 + 'Número de~Documento'); 
  dbgDatos.Selected.Add('ABRENTBAN' + #9 + '30' + #9 + 'Entidad~Financiera');
  dbgDatos.Selected.Add('NROCREENT' + #9 + '24' + #9 + 'N° de Crédito');
  dbgDatos.Selected.Add('MONCOMDEU' + #9 + '12' + #9 + 'Monto a Pagar~S/');
  dbgDatos.Selected.Add('FECHACITA' + #9 + '11' + #9 + 'Fecha de~Cita');
  dbgDatos.Selected.Add('HORACITA'  + #9 + '05' + #9 + 'Hora de~Cita');
  dbgDatos.ApplySelected;

  TNumericField(cdsPlanillaDet.fieldbyname('MONCOMDEU')).DisplayFormat:='###,###.#0';
  dbgDatos.ColumnByName('MONCOMDEU').FooterValue := floattostrf(xDeuda, ffNumber, 15, 2);

  btnGenPlanilla.Visible:=True;
End;



procedure TFPlanillaDet.btnGenPlanillaClick(Sender: TObject);
var
   xSQL : String;
   xDeuda : Currency;
begin

  if cdsPlanillaDet.RecordCount<=0 then
  begin
     MessageDlg('No existe información...', mtError, [mbOk], 0);
     Exit;
  end;

  if trim(DBLkOfiDes.Text) = '' then
  begin
     MessageDlg('Selecciona la bóveda', mtError, [mbOk], 0);
     Exit;
  end;

  If MessageDlg('¿Está Seguro De Generar la Planilla?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      cdsPlanillaDet.First;
      While Not cdsPlanillaDet.Eof Do
      Begin
         xDeuda := xDeuda + cdsPlanillaDet.fieldbyname('MONCOMDEU').AsCurrency;
         cdsPlanillaDet.Next;
      End;

      xSQL:='INSERT INTO db2admin.CAJ_PLAN_COM_DEU_CAB '
           +  '(NUMPLAN, FECPLAN, USUCRE, FECCRE, TMONID, MONTOT, ESTPLAN, CODBOV ) '
           +' select nvl(max(NUMPLAN),0)+1, trunc(sysdate), '''+DM1.wUsuario+''', sysdate, '
           +     '''N'', '+FLOATTOSTR(xDeuda)+', ''I'', ' + DBLkOfiDes.Text
           +' from db2admin.CAJ_PLAN_COM_DEU_CAB';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Execute;

      xSQL:='select nvl(max(NUMPLAN),0) NUMPLAN '
           +' from db2admin.CAJ_PLAN_COM_DEU_CAB '
           +' WHERE FECPLAN=trunc(sysdate) AND ESTPLAN=''I''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;

      nPlanilla:=DM1.cdsQry.FIELDBYNAME('NUMPLAN').AsInteger;

      cdsPlanillaDet.First;
      While Not cdsPlanillaDet.Eof Do
      Begin
      xSQL:='INSERT INTO db2admin.CAJ_PLAN_COM_DEU_DET '
           + ' (NUMPLAN, FECPLAN, NUMREG, ASOID, CODCOMDEUDET, MONDEU, USUCRE, '
           + '  FECCRE, CREDID, CODBOV, FECHACITA, HORACITA, ACEPTA_ESTADO ) '
           +' select nvl(max(NUMPLAN),0), trunc(sysdate), '
           +   cdsPlanillaDet.FIELDBYNAME('NUMREG').AsString+', '
           +   QuotedStr(cdsPlanillaDet.FIELDBYNAME('ASOID').AsString)+', '
           +   cdsPlanillaDet.FIELDBYNAME('CODCOMDEUDET').AsString+', '
           +   cdsPlanillaDet.FIELDBYNAME('MONCOMDEU').AsString+', '
           +   QuotedStr(DM1.wUsuario)+', sysdate, '
           +   QuotedStr(cdsPlanillaDet.FIELDBYNAME('CREDID').AsString)+', '
           +   DBLkOfiDes.Text+', '
           +   QuotedStr(cdsPlanillaDet.FIELDBYNAME('FECHACITA').AsString)+', '
           +   QuotedStr(cdsPlanillaDet.FIELDBYNAME('HORACITA').AsString)+', ''S'' '
           +' from db2admin.CAJ_PLAN_COM_DEU_CAB '
           +' WHERE FECPLAN=trunc(sysdate) AND ESTPLAN=''I''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSQL);
         DM1.cdsQry.Execute;
         cdsPlanillaDet.Next;
      End;
      cdsPlanillaDet.First;

      sEstado:='I';
      sTipo:='E';
      gbRango.Visible:=False;
      sBoveda:=DBLkOfiDes.Text;
      Datos_Edita;
  End;
end;


procedure TFPlanillaDet.btnExcelPlanillaClick(Sender: TObject);
begin
    GeneraExcel;
end;

Procedure TFPlanillaDet.GeneraExcel;
Var
   wAno, wMes, wDia: Word;
   xNomArchivo: String;
   xFecha: String;
   Sheet, XLApp: Variant;
   i, xContador {, iIni, iFin}: Integer;
   sCiudad : String;
   codEntBan, codEntRec : String;
Begin
   decodedate(DM1.FechaSys, wAno, wMes, wDia);
   xFecha := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2) + DM1.StrZero(inttostr(wDia), 2);
   xNomArchivo := 'PLANILLA_' + IntToStr(nPlanilla) + xFecha;
   sdlgGuardaArchivo.FileName := xNomArchivo;

   sCiudad := edtBoveda.Text;  // 'Lima';
////////////////////////////////////////////////////////
   If sdlgGuardaArchivo.Execute Then
   Begin

      XLApp := CreateOleObject('Excel.Application');
      XLApp.Visible := True;
      XLApp.Workbooks.Add(xlWBatWorkSheet);
      XLApp.Workbooks[1].WorkSheets[1].Name := xNomArchivo; // Se nombra a la Hoja
      Sheet := XLApp.Workbooks[1].WorkSheets[xNomArchivo]; // Focus a la Hoja

   // Cabecera - Línea 1
      i := 1;
      i := 8;
      sheet.cells[i, 1] := sCiudad;
      sheet.cells[i, 2] := chr(39) + DateToStr(DM1.FechaSys);
      i := i + 2;
      sheet.cells[i, 1] := 'Sres.';
      i := i + 1;
      sheet.cells[i, 1] := 'PROSEGUR';
      i := i + 1;
      sheet.cells[i, 1] := 'Presente.-';
      i := i + 2;

      sheet.cells[i, 1] := 'Estimados Señores:';
      i := i + 2;

      sheet.cells[i, 1] := 'Solicitamos a Uds. se sirvan realizar los siguientes pagos de Compra de Deudas , cual autorizamos retirar de nuestra bóveda la cantidad de :';
      inc(i);
      inc(i);
      sheet.cells[i, 1] := 'NUEVOS SOLES';
      sheet.cells[i, 5] := 'S/'+floattostrf(nTOTAL, ffNumber, 15, 2);;
      inc(i);

      inc(i);
      inc(i);
      sheet.cells[i, 1] := 'RELACION DE PAGOS POR EL SERVICIO DE COMPRA DE DEUDA PARA ATENDER EL DIA';

      sheet.Columns[1].ColumnWidth := 35;    // NOMBRE
      sheet.Columns[2].ColumnWidth := 20;    // DOC
      sheet.Columns[3].ColumnWidth := 10;    // CTA AHORRO
      sheet.Columns[4].ColumnWidth := 30;    // BANCO
      sheet.Columns[5].ColumnWidth := 20;    // CREDITO
      sheet.Columns[6].ColumnWidth := 8;    // MONEDA
      sheet.Columns[7].ColumnWidth := 15;    // MONTO
      sheet.Columns[8].ColumnWidth := 12;    // MONTO

      // Primera Línea de Títulos del Detalle
      inc(i);
      inc(i);

      For xContador := 1 To 8 Do
      Begin
         sheet.cells[i, xContador].Interior.Color := clMoneyGreen;
         sheet.cells[i, xContador].Font.Bold := True;
         sheet.cells[i, xContador].Font.Name := 'Calibri';
         sheet.cells[i, xContador].Font.Size := 9;
      End;

      sheet.cells[i, 1] := 'NOMBRES Y APELLIDOS DEL CLIENTE';
      sheet.cells[i, 2] := 'NÚMERO DE DOCUMENTO';
      sheet.cells[i, 3] := 'CTA AHORRO';
      sheet.cells[i, 4] := 'ENTIDAD FINANCIERA A ABONAR';
      sheet.cells[i, 5] := 'N° DE CRÉDITO';
      sheet.cells[i, 6] := 'MONEDA';
      sheet.cells[i, 7] := 'MONTO A PAGAR S/'; //
      sheet.cells[i, 8] := 'TIPO DE PAGO';     //
      nTOTAL:=0;
      cdsPlanillaDet.First;
      While Not cdsPlanillaDet.Eof Do
      Begin
         inc(i);

         sheet.cells[i, 1] := chr(39) + cdsPlanillaDet.FieldbyName('ASOAPENOM').AsString; 
         sheet.cells[i, 2] := chr(39) + cdsPlanillaDet.FieldbyName('ASODNI').AsString;
         sheet.cells[i, 3] := '';

         codEntBan := cdsPlanillaDet.FieldByName('CODENTBAN').AsString;
         codEntRec := cdsPlanillaDet.FieldByName('CODENTREC').AsString;

         sheet.cells[i, 4] := cargarEntidadRecaudadora(codEntBan, codEntRec);

         //sheet.cells[i, 4] := cdsPlanillaDet.FieldbyName('CODENTREC').AsString;
         sheet.cells[i, 5] := chr(39) +cdsPlanillaDet.FieldbyName('NROCREENT').AsString;
         sheet.cells[i, 6] := 'SOLES';
         sheet.cells[i, 7] := floattostrf(cdsPlanillaDet.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);
         sheet.cells[i, 8] := cdsPlanillaDet.FieldbyName('TIPOPAGO').AsString;
         nTOTAL:= nTOTAL +  cdsPlanillaDet.FieldbyName('MONCOMDEU').AsFloat;
         cdsPlanillaDet.Next;
      End;
      inc(i);
      inc(i);
      sheet.cells[i, 7] := 'S/'+floattostrf(nTOTAL, ffNumber, 15, 2);
      inc(i);
      inc(i);
      inc(i);
      sheet.cells[i, 1] := 'Es oportuno reiterarles los sentimientos de nuestra especial consideración.';
      inc(i);
      inc(i);
      inc(i);
      sheet.cells[i, 1] := 'Cordialmente,';
      inc(i);
      sheet.cells[i, 1] := vs_Jefe;
      sheet.cells[i, 1].Font.Bold := True;
      inc(i);
      sheet.cells[i, 1] := vs_Jefe_Area;//'Supervisor de Caja - Bóveda';
      sheet.cells[i, 1].Font.Bold := True;
      inc(i);
      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');
   End;
End;


Procedure TFPlanillaDet.GeneraExcelCitas;
Var
   wAno, wMes, wDia: Word;
   xNomArchivo: String;
   xFecha: String;
   Sheet, XLApp: Variant;
   i, xContador {, iIni, iFin}: Integer;
   sCiudad : String;
Begin
   decodedate(DM1.FechaSys, wAno, wMes, wDia);
   xFecha := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2) + DM1.StrZero(inttostr(wDia), 2);
   xNomArchivo := 'PLANILLA_CITAS_' + IntToStr(nPlanilla)+ xFecha;
   sdlgGuardaArchivo.FileName := xNomArchivo;

   sCiudad :='Lima';
////////////////////////////////////////////////////////
   If sdlgGuardaArchivo.Execute Then
   Begin

      XLApp := CreateOleObject('Excel.Application');
      XLApp.Visible := True;
      XLApp.Workbooks.Add(xlWBatWorkSheet);
      XLApp.Workbooks[1].WorkSheets[1].Name := xNomArchivo; // Se nombra a la Hoja
      Sheet := XLApp.Workbooks[1].WorkSheets[xNomArchivo]; // Focus a la Hoja

   // Cabecera - Línea 1
      i := 1;
      i := 8;
      sheet.cells[i, 1] := sCiudad;
      sheet.cells[i, 2] := chr(39) + DateToStr(DM1.FechaSys);
      i := i + 2;
      sheet.cells[i, 1] := 'Sres.';
      i := i + 1;
      sheet.cells[i, 1] := 'PROSEGUR';
      i := i + 1;
      sheet.cells[i, 1] := 'Presente.-';
      i := i + 2;

      sheet.cells[i, 1] := 'RELACION DE PAGOS POR EL SERVICIO DE COMPRA DE DEUDA PARA ATENDER';

      sheet.Columns[1].ColumnWidth := 35;
      sheet.Columns[2].ColumnWidth := 10;
      sheet.Columns[3].ColumnWidth := 15;
      sheet.Columns[4].ColumnWidth := 30;
      sheet.Columns[5].ColumnWidth := 20;
      sheet.Columns[6].ColumnWidth := 12;
      sheet.Columns[7].ColumnWidth := 7;
      sheet.Columns[8].ColumnWidth := 30;
      sheet.Columns[9].ColumnWidth := 10;
      sheet.Columns[10].ColumnWidth := 12;

      // Primera Línea de Títulos del Detalle
      inc(i);
      inc(i);

      For xContador := 1 To 10 Do
      Begin
         sheet.cells[i, xContador].Interior.Color := clMoneyGreen;
         sheet.cells[i, xContador].Font.Bold := True;
         sheet.cells[i, xContador].Font.Name := 'Calibri';
         sheet.cells[i, xContador].Font.Size := 9;
      End;

      sheet.cells[i, 1] := 'CLIENTE';
      sheet.cells[i, 2] := 'DNI';
      sheet.cells[i, 3] := 'CELULAR';
      //sheet.cells[i, 4] := 'INSTITUCIÓN FINANCIERA';
      sheet.cells[i, 5] := 'N° DE CRÉDITO';
      sheet.cells[i, 6] := 'FECHA';
      //sheet.cells[i, 7] := 'HORA';
      sheet.cells[i, 8] := 'DIRECCIÓN DE CITA';

      sheet.cells[i, 9] := 'DISTRITO';
      sheet.cells[i, 10]:= 'PROVINCIA';
      sheet.cells[i, 11]:= 'DEPARTAMENTO';
      sheet.cells[i, 12]:= 'BOVEDA';

      sheet.cells[i, 13] := 'ENTIDAD FINANCIERA';
      sheet.cells[i, 14] := 'ENTIDAD RECAUDADORA';

      sheet.cells[i, 15]:= 'HORA';

      sheet.cells[i, 16]:= 'MONTO S/';

      cdsPlanillaDet.First;
      While Not cdsPlanillaDet.Eof Do
      Begin
         inc(i);
         sheet.cells[i, 1] := chr(39) + cdsPlanillaDet.FieldbyName('ASOAPENOM').AsString;
         sheet.cells[i, 2] := chr(39) + cdsPlanillaDet.FieldbyName('ASODNI').AsString;
         sheet.cells[i, 3] := chr(39) + cdsPlanillaDet.FieldbyName('CELULAR').AsString;
         sheet.cells[i, 4] := cdsPlanillaDet.FieldbyName('ABRENTBAN').AsString;
         sheet.cells[i, 5] := chr(39) +cdsPlanillaDet.FieldbyName('NROCREENT').AsString;
         sheet.cells[i, 6] := chr(39) +cdsPlanillaDet.FieldbyName('FECHACITA').AsString;
         sheet.cells[i, 7] := chr(39) +cdsPlanillaDet.FieldbyName('HORACITA').AsString;
         sheet.cells[i, 8] := chr(39) +cdsPlanillaDet.FieldbyName('LUGARCITA').AsString;
         sheet.cells[i, 9] :=  '';
         sheet.cells[i, 10] := floattostrf(cdsPlanillaDet.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);
         cdsPlanillaDet.Next;
      End;
      inc(i);
      inc(i);
      sheet.cells[i, 10] := 'S/'+floattostrf(nTOTAL, ffNumber, 15, 2);
      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');

   End;
End;


Procedure TFPlanillaDet.GeneraExcelCitasPorHoja;
Var
   wAno, wMes, wDia: Word;
   xNomArchivo: String;
   xFecha: String;
   Sheet, XLApp: Variant;
   i, k, xContador {, iIni, iFin}: Integer;
   sCiudad : String;
   nHoja : integer;
   codEntBan,codEntRec:String;
   StringList: TStringList;
   ASODNI: String;
Begin

   decodedate(DM1.FechaSys, wAno, wMes, wDia);
   xFecha := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2) + DM1.StrZero(inttostr(wDia), 2);
   xNomArchivo := 'PLANILLA_CITAS_' + IntToStr(nPlanilla)+ xFecha;
   sdlgGuardaArchivo.FileName := xNomArchivo;

   sCiudad :='Lima';
   If sdlgGuardaArchivo.Execute Then
   Begin
      StringList := TStringList.Create;
      cdsPlanillaDet.First;
      While Not cdsPlanillaDet.Eof Do
      Begin
         ASODNI := cdsPlanillaDet.FieldByName('ASODNI').AsString;
         if not StringList.IndexOf(ASODNI) >= 0 then 
         begin
            StringList.Add(ASODNI);
         end;
         cdsPlanillaDet.Next;
      End;
      
      XLApp := CreateOleObject('Excel.Application');
      XLApp.Visible := True;

      XLApp.Workbooks.Add(xlWBatWorkSheet);
      nHoja:=0;
      for k := 0 to StringList.Count - 1 do
      Begin
        ASODNI:=StringList[k];
        inc(nHoja);
        XLApp.Workbooks[1].WorkSheets[nHoja].Name := ASODNI;  //xNomArchivo; // Se nombra a la Hoja
        XLApp.Workbooks[1].WorkSheets.add(Null,XLApp.WorkSheets[nHoja],1,-4167);
        Sheet := XLApp.Workbooks[1].WorkSheets[ASODNI]; // Focus a la Hoja
        cdsPlanillaDet.First;
        i := 5;
        While Not cdsPlanillaDet.Eof Do
        Begin
           if cdsPlanillaDet.FieldbyName('ASODNI').AsString =  ASODNI Then
           Begin
              For xContador := 2 To 3 Do
              Begin
                  sheet.cells[i, xContador].Font.Bold := True;
                  sheet.cells[i, xContador].Font.Name := 'Calibri';
                  sheet.cells[i, xContador].Font.Size := 14;
              End;
              sheet.Range['B5','C5'].Borders.LineStyle:= xlContinuous;
              sheet.Range['B5','C5'].Borders.Weight:= 2;
              sheet.Range['B5','C5'].Borders.Color:= clblack;

              sheet.cells[i, 2] := 'CITA COMPRA DEUDA PROSEGUR';

              sheet.Columns[1].ColumnWidth := 5;    // BLANCO
              sheet.Columns[2].ColumnWidth := 20;   // TITULO
              sheet.Columns[3].ColumnWidth := 60;   // DATOS
              sheet.Columns[1].ColumnWidth := 5;    // BLANCO

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'CLIENTE';
              sheet.cells[i, 3] := chr(39) + cdsPlanillaDet.FieldbyName('ASOAPENOM').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'DNI';
              sheet.cells[i, 3] := chr(39) + cdsPlanillaDet.FieldbyName('ASODNI').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'CELULAR';
              sheet.cells[i, 3] := chr(39) + cdsPlanillaDet.FieldbyName('CELULAR').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'FECHA';
              sheet.cells[i, 3] := chr(39) +cdsPlanillaDet.FieldbyName('FECHACITA').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'DIRECCIÓN DE CITA';
              sheet.cells[i, 3] := chr(39) +cdsPlanillaDet.FieldbyName('LUGARCITA').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'DISTRITO';
              sheet.cells[i, 3] := chr(39) +cargarDistritos( Copy(cdsPlanillaDet.FieldbyName('ZIPIDCITA').AsString, 0,4), cdsPlanillaDet.FieldbyName('ZIPIDCITA').AsString );

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'PROVINCIA';
              sheet.cells[i, 3] := chr(39) + cargarProvincias(Copy(cdsPlanillaDet.FieldbyName('ZIPIDCITA').AsString, 0,2),Copy(cdsPlanillaDet.FieldbyName('ZIPIDCITA').AsString, 0,4));

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'DEPARTAMENTO';
              sheet.cells[i, 3] := chr(39) +cargarDepartamentos( Copy(cdsPlanillaDet.FieldbyName('ZIPIDCITA').AsString, 0,2) );

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'BOVEDA';
              sheet.cells[i, 3] := chr(39) + codBoveda.Text + ' - ' + edtBoveda.Text;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'ENTIDAD FINANCIERA';
              sheet.cells[i, 3] := chr(39) +cdsPlanillaDet.FieldbyName('ABRENTBAN').AsString;

              codEntBan := cdsPlanillaDet.FieldByName('CODENTBAN').AsString;
              codEntRec := cdsPlanillaDet.FieldByName('CODENTREC').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'ENTIDAD RECAUDADORA';
              sheet.cells[i, 3] := chr(39) + cargarEntidadRecaudadora(codEntBan, codEntRec);


              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'HORA';
              sheet.cells[i, 3] := chr(39) +cdsPlanillaDet.FieldbyName('HORACITA').AsString;

              inc(i);
              ExcelBordes(sheet, i, 2);
              ExcelBordes(sheet, i, 3);
              sheet.cells[i, 2] := 'MONTO';
              sheet.cells[i, 3] := chr(39) +'S/ '+floattostrf(cdsPlanillaDet.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);

              i:= i + 3;
           end;
           cdsPlanillaDet.Next;
        End;
      End;
      StringList.Free;
      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');

   End;
End;

function TFPlanillaDet.cargarEntidadRecaudadora(codEntBan,codEntRecDefault:String) : string;
var
   xSQL: String;
begin
   xSQL := ' select CODENTBAN,ABRENTBAN from db2admin.CRE_ENT_BAN_CER '
         +  ' where '
         +  ' (' + QuotedStr(codEntBan) + '=''00004'' and codentban in (''00006'',''00004'')) or '
         +  ' (' + QuotedStr(codEntBan) + '<>''00004'' and codentban=' + QuotedStr(codEntBan) + ') ORDER BY ABRENTBAN';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   if(DM1.cdsQry.Locate('CODENTBAN', VarArrayof([codEntRecDefault]), [])) Then
     Result := DM1.cdsQry.FieldByName('ABRENTBAN').AsString;
end;

function TFPlanillaDet.cargarDepartamentos(dptoIdDefault:String) : string;
var
   xSQL : String;
begin
   xSQL := 'SELECT DPTOID,DPTODES FROM APO158 '
         + ' where DPTOID = ' + QuotedStr(dptoIdDefault) + ' ORDER BY DPTODES ';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   if DM1.cdsQry.RecordCount > 0 Then
      result := DM1.cdsQry.FieldByName('DPTODES').AsString;
end;

function TFPlanillaDet.cargarProvincias(dptoId,provIdDefault:String) : string;
var
 xSQL: String;
begin
   xSQL := ' SELECT CIUDID, CIUDDES FROM APO123 '
        +  ' where DPTOID = ' + QuotedStr(dptoId)+ ' AND CIUDID = ' + QuotedStr(provIdDefault);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   if DM1.cdsQry.RecordCount > 0 Then
      result := DM1.cdsQry.fieldByName('CIUDDES').AsString;
end;

function TFPlanillaDet.cargarDistritos(ciudId,zipIdDefault:String) : string;
var
 xSQL: String;
begin
 xSQL := ' SELECT ZIPID,ZIPDES FROM APO122 '
        +  ' where CIUDID = ' + QuotedStr(ciudId) + ' AND ZIPID = ' + QuotedStr(zipIdDefault);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;

   if DM1.cdsQry.RecordCount > 0 Then
      result := DM1.cdsQry.fieldByName('ZIPDES').AsString;
end;


procedure TFPlanillaDet.ExcelBordes( Sheet_n: Variant; nFila, nColumna : Integer);
Begin
   Sheet_n.cells[nFila, nColumna].Borders.LineStyle:= xlContinuous;
   Sheet_n.cells[nFila, nColumna].Borders.Weight:= 2;
   Sheet_n.cells[nFila, nColumna].Borders.Color:= clblack;
   Sheet_n.cells[nFila, nColumna].Font.Size := 12;
End;


procedure TFPlanillaDet.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFPlanillaDet.btnExcelCitasClick(Sender: TObject);
begin
   GeneraExcelCitas;
end;

procedure TFPlanillaDet.dbgDatosDblClick(Sender: TObject);
var
  bmk : TBookMark;
begin
   if (sEstado='I') then
   begin
      MessageDlg(' Para actualizar pagos, debe cambiar a Estado "Enviado"...', mtError, [mbOk], 0);
      Exit;
   end;

   if (sTipo='E') and ((sEstado='E') or (sEstado='C'))  then
   Begin

      if cdsPlanillaDet.FieldbyName('ACEPTA_ESTADO').AsString<>'S' then
      begin
         MessageDlg(' Registro NO se envío para el pago de la Compra de Deuda...', mtError, [mbOk], 0);
         Exit;
      end;

     Try
        FEditaPago:= TFEditaPago.create(self);
        FEditaPago.Motivos;
        FEditaPago.xASODNI   := cdsPlanillaDet.FieldbyName('ASODNI').AsString;
        FEditaPago.xASOAPENOM:= cdsPlanillaDet.FieldbyName('ASOAPENOM').AsString;
        FEditaPago.xABRENTBAN:= cdsPlanillaDet.FieldbyName('ABRENTBAN').AsString;
        FEditaPago.xNROCREENT:= cdsPlanillaDet.FieldbyName('NROCREENT').AsString;
        FEditaPago.xMONCOMDEU:= floattostrf(cdsPlanillaDet.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);
        FEditaPago.xNumDet   := cdsPlanillaDet.FieldbyName('CODCOMDEUDET').AsInteger;
        FEditaPago.xNumPlan  := cdsPlanillaDet.FieldbyName('NUMPLAN').AsInteger;
        FEditaPago.xASOID    := cdsPlanillaDet.FieldbyName('ASOID').AsString;
        FEditaPago.xMotivo   := cdsPlanillaDet.FieldbyName('MOTNOPAGCOD').AsString;

        FEditaPago.dblcMotivo.Text:=FEditaPago.xMotivo;
        FEditaPago.cdsMotRec.Locate('MOTNOPAGCOD', VarArrayof([FEditaPago.xMotivo]), []);
        FEditaPago.cdsMotRec.Locate('MOTNOPAGCOD', VarArrayof([FEditaPago.xMotivo]), []);
        FEditaPago.dblcMotivoExit(self);

        FEditaPago.rgPago.OnClick:=nil;

        IF cdsPlanillaDet.FieldbyName('PAGADO').AsString='S' then
        begin
           FEditaPago.rgPago.ItemIndex :=0;
           FEditaPago.pnlPago.Enabled:=True;
           FEditaPago.pnlMotivo.Enabled:=False;
        end;
        IF cdsPlanillaDet.FieldbyName('PAGADO').AsString='N' then
        begin
           FEditaPago.rgPago.ItemIndex :=1;
           FEditaPago.pnlPago.Enabled:=False;
           FEditaPago.pnlMotivo.Enabled:=True;
        end;


        FEditaPago.rgPago.OnClick:=FEditaPago.rgPagoClick;

        FEditaPago.EdtMonto.Text   := floattostrf(cdsPlanillaDet.FieldbyName('MONPAG').AsFloat, ffNumber, 15, 2);
        FEditaPago.edtPagoEnt.Text := floattostrf(cdsPlanillaDet.FieldbyName('PAGOENT').AsFloat, ffNumber, 15, 2);
        FEditaPago.edtPagoEfe.Text := floattostrf(cdsPlanillaDet.FieldbyName('PAGOEFE').AsFloat, ffNumber, 15, 2);
        FEditaPago.edtDevBov.Text  := floattostrf(cdsPlanillaDet.FieldbyName('PAGOBOV').AsFloat, ffNumber, 15, 2);

        FEditaPago.cbPorExcepcion.Visible := False;
        FEditaPago.cbPorExcepcion.Checked := False;
        if cdsPlanillaDet.FieldbyName('EXCBOVEXC').AsString='S' then
        begin
           FEditaPago.cbPorExcepcion.Visible := True;
           FEditaPago.cbPorExcepcion.OnClick:=nil;
           FEditaPago.cbPorExcepcion.Checked := True;
           FEditaPago.cbPorExcepcion.OnClick:=FEditaPago.cbPorExcepcionClick;
        End;

        FEditaPago.EdtComprob.Text := cdsPlanillaDet.FieldbyName('NUMCOM').AsString;
        FEditaPago.dtpFecha.Date   := cdsPlanillaDet.FieldbyName('FECCOM').AsDateTime;
        FEditaPago.mObsPag.Text    := cdsPlanillaDet.FieldbyName('OBSERV').AsString;
        FEditaPago.sEstado         := sEstado; 
        if sEstado='C' then
        begin
           FEditaPago.pnlReg.Enabled:=False;
           FEditaPago.BitGrabar.Enabled:=False;
        end;

        FEditaPago.Showmodal;
     Finally
        FEditaPago.Free;
        Datos_Edita;
     End;
   End;
end;

procedure TFPlanillaDet.btnEnviadoClick(Sender: TObject);
var
  xSQL : String;
begin
  If MessageDlg('¿Está Seguro Grabar?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      xSQL:='update db2admin.CAJ_PLAN_COM_DEU_CAB '
           +   ' SET ESTPLAN=''E'', '
           +      ' FECACT=SYSDATE, '
           +      ' USUACT='+QuotedStr(DM1.wUsuario)
           + ' WHERE NUMPLAN='+IntToStr(nPlanilla);  // cdsPlanillaDet.FieldbyName('NUMPLAN').AsString;
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Execute;
      sEstado:='E';
      sTipo:='E';
      Botones;
      ShowMessage('Enviado');
  End;
end;

procedure TFPlanillaDet.btnCerradoClick(Sender: TObject);
var
  xSQL : String;
begin
  cdsPlanillaDet.First;
  While Not cdsPlanillaDet.Eof Do
  Begin
    if cdsPlanillaDet.FieldbyName('PAGADO').AsString='' then
    begin
       ShowMessage('Falta Actualizar el Detalle de la Compra de Deuda');
       Exit;
    End;
    cdsPlanillaDet.Next;
  End;

  If MessageDlg('¿Está Seguro de Cerrar la Planilla de compra de deuda?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      try
          DM1.DCOM1.AppServer.SolStartTransaction;
          xSQL:='BEGIN DB2ADMIN.SP_CAJ_ACT_COMPRA_DEUDA('+IntToStr(nPlanilla)+','+QuotedStr(DM1.wUsuario)+'); END;';
          DM1.DCOM1.AppServer.EjecutaSql(xSQL);
          DM1.DCOM1.AppServer.SolCommit;
          MessageDlg('Planilla cerrada correctamente', mtInformation, [mbOk], 0);
          sEstado:='C';
          Botones;
       Except
          On E: Exception do
          Begin
             DM1.DCOM1.AppServer.SolRollBack;
             MessageDlg('Error al cerrar la planilla:'+E.Message, mtError, [mbOk], 0);
          End;
       End;
  End;
end;

procedure TFPlanillaDet.btnAnularClick(Sender: TObject);
var
  xSQL : String;
begin
  If MessageDlg('¿Esta Seguro De Anular?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      xSQL:='update db2admin.CAJ_PLAN_COM_DEU_CAB '
           +   ' SET ESTPLAN=''A'', '                                                                    
           +      ' FECACT=SYSDATE, '
           +      ' USUACT='+QuotedStr(DM1.wUsuario)
           + ' WHERE NUMPLAN='+IntToStr(nPlanilla);  //cdsPlanillaDet.FieldbyName('NUMPLAN').AsString;
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Execute;

      sEstado:='A';
      Botones;
      ShowMessage('ANULADO');
  end;
end;

procedure TFPlanillaDet.BitBuscarClick(Sender: TObject);
begin
   If Length(Trim(DBLkOfiDes.Text)) = 0 Then
   Begin
      MessageDlg('Debe seleccionar una Bóveda...!', mtError, [mbOk], 0);
      Exit;
   End;

   Datos_Nuevo
end;

procedure TFPlanillaDet.btnCitasHojaClick(Sender: TObject);
begin
   GeneraExcelCitasPorHoja;
end;

procedure TFPlanillaDet.btnExcluirClick(Sender: TObject);
VAR
   sMensaje : String;
   sEstado  : String;
   xSQL     : String;
   bmk : TBookMark;
begin
  if cdsPlanillaDet.RecordCount<=0 then Exit;
  sMensaje:='¿ Seguro de Excluir al docente ' + cdsPlanillaDet.FieldbyName('ASOAPENOM').AsString + ' ?';
  If MessageDlg(sMensaje, mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      try
          xSQL:='BEGIN DB2ADMIN.SP_CAJ_ACT_RETI_COMPRA_DEUDA('+QuotedStr(cdsPlanillaDet.FieldbyName('NUMPLAN').AsString)+','+QuotedStr(cdsPlanillaDet.FieldbyName('CODCOMDEUDET').AsString)+'); END;';
          DM1.DCOM1.AppServer.EjecutaSql(xSQL);
          bmk:=cdsPlanillaDet.GetBookmark;
          Datos_Edita;
          MessageDlg('Registro retirado', mtInformation, [mbOk], 0);
       Except
          On E: Exception do
          Begin
             MessageDlg('Error al retirar el registro:'+E.Message, mtError, [mbOk], 0);
          End;
       End;
  End;
end;

procedure TFPlanillaDet.btnImpPlanClick(Sender: TObject);
var
  xSQL  : String;
Begin

  xSQL:=' SELECT ''COMPRA DE DEUDA - PLANILLA N° ''||C.NUMPLAN TITULO_PLANILLA, '
       +  '''FECHA: ''||TO_CHAR(D.FECPLAN,''DD/MM/YYYY'') TITULO_FECHA, '
       +  QuotedStr(meEstado.Text)+ ' TITULO_ESTADO, '
       +  'C.NUMPLAN, X.CODCOMDEU, CODLEADDET, X.ASOID, A.CREDID, X.MONCOMDEU, A.ASODNI, X.ASOAPENOM, X.CODESTDEU, '
       +  'X.CODCOMDEUDET, CODENT, ABRENTBAN, NROCREENT, X.TASAENTIDAD, X.TASADERRAMA, X.FLAGCOMPRA, '
       +  'X.DESESTDEU, X.FECHACITA, X.HORACITA, X.LUGARCITA, '
       +  '  C.NUMREG, C.MOTNOPAGCOD, N.MOTNOPAGDES, '
       +  '  C.MONPAG, C.OBSERV, C.PAGADO, C.FECREG, C.USUREG, NUMCOM, '
       +  '  DB2ADMIN.SF_SIO_CONTACTO_CELULAR(X.ASOID) CELULAR, A.CREMTOGIR, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN 1 ELSE 0 END TOTALPAG, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN 0 ELSE 1 END TOTALNOP, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN FECCOM ELSE NULL END FECCOM, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN ''SI'' WHEN C.PAGADO=''N'' THEN ''NO'' ELSE '' '' END ESTADO_PAG, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN ROUND(X.MONCOMDEU-NVL(C.MONPAG,0),2) else 0.00 END MONDIFE, '
       +  '  CASE WHEN NVL(ACEPTA_ESTADO,''S'')=''S'' THEN ''S'' ELSE ''N'' END ACEPTA_ESTADO, ACEPTA_FECHA, '
       +  '  CASE WHEN NVL(ACEPTA_ESTADO,''S'')=''S'' THEN ''SI'' ELSE ''NO'' END ACEPTA_ESTADO_DES, '
       +  '  CASE WHEN NVL(ACEPTA_ESTADO,''S'')=''S'' THEN 1 ELSE 2 END ACEPTA_ESTADO_ORDEN, '
       +  QuotedStr('BOVEDA: '+edtBoveda.Text)+' TIT_BOVEDA '
       +  '  FROM DB2ADMIN.CAJ_PLAN_COM_DEU_DET C, db2admin.CAJ_MOTIVOS_NO_PAGO N, '
       +  '       DB2ADMIN.CAJ_PLAN_COM_DEU_CAB'+sLink+' D, '
       +  '         (SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
       +  '         B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
       +  '         B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, D.DESESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
       +  '         FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C, DB2ADMIN.SIO_COMPRA_DEUDA_ESTADO D '
       +  '         WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
       +  '         AND B.CODENT=C.CODENTBAN(+)   '
       +  '         AND B.CREDID IS NOT NULL AND A.CODESTDEU = D.CODESTDEU) X,  '
       +  '         DB2ADMIN.CRE301 A '
       +  'WHERE C.NUMPLAN = '+mePlanilla.Text
       +  ' AND C.MOTNOPAGCOD=N.MOTNOPAGCOD(+) '
       +  ' AND C.NUMPLAN=D.NUMPLAN '
       +  ' AND C.CODCOMDEUDET=X.CODCOMDEUDET '
       +  ' AND C.ASOID=A.ASOID AND C.CREDID=A.CREDID AND A.CREESTID NOT IN (''13'') '
       +  ' ORDER BY C.NUMPLAN, ACEPTA_ESTADO_ORDEN, C.NUMREG ';
  cdsReporte.Close;
  cdsReporte.DataRequest(xSQL);
  cdsReporte.Open;

  If cdsReporte.RecordCount = 0 Then
  Begin
     MessageDlg('No existe información para el reporte, Verifique...!', mtError,[mbOk],0);
     Exit;
  End;

  //ppdRep.ShowModal;
  pprRep.Print;

end;

procedure TFPlanillaDet.DBLkOfiDesNotInList(Sender: TObject;
  LookupTable: TDataSet; NewValue: String; var Accept: Boolean);
begin
  Accept := LookupTable.Locate(TwwDBCustomLookupCombo(Sender).LookupField, NewValue, []);
  if not Accept then
     TwwDBCustomLookupCombo(Sender).DropDown;
end;

procedure TFPlanillaDet.DBLkOfiDesExit(Sender: TObject);
begin
      IF (trim(DBLkOfiDes.Text) <> '') And (cdsBoveda.Locate('CODBOV', VarArrayof([DBLkOfiDes.Text]), [])) THEN
      BEGIN
         EdtOfiDes.Text := cdsBoveda.fieldbyname('DESBOV').AsString;
      END
      ELSE
      BEGIN
         IF Length(EdtOfiDes.Text) <> 2 THEN
         BEGIN
            Beep;
            EdtOfiDes.Text := '';
         END;
      END;

end;

procedure TFPlanillaDet.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   End;
end;

procedure TFPlanillaDet.bbtnAperturaClick(Sender: TObject);
var
  xSQL : String;
  sPeriodo : String;
begin

  sPeriodo:= Copy(meFecha.Text,7,4)+Copy(meFecha.Text,4,2);
  xSQL := 'Select DB2ADMIN.FN_CNT_BUSCA_PER_ABIERTO('+quotedstr('02')+','+quotedstr(sPeriodo)+') RESULTADO from DUAL';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  If DM1.cdsQry.FieldByName('RESULTADO').AsString<>'OK' Then
  Begin
     ShowMessage( 'PERIODO CONTABLE '+sPeriodo+' SE ENCUENTRA CERRADO, NO SE PUEDEN REALIZAR CAMBIOS.');
     Exit;
  End;

  If MessageDlg('¿Está Seguro de realizar la Apertura Extraordinaria de esta planilla?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      xSQL:='BEGIN '
           + 'update db2admin.CAJ_PLAN_COM_DEU_CAB '
           +   ' SET ESTPLAN=''E'', '
           +      ' FECACT=SYSDATE, '
           +      ' USUACT='+QuotedStr(DM1.wUsuario)
           + ' WHERE NUMPLAN='+IntToStr(nPlanilla)+'; '
           +' INSERT INTO DB2ADMIN.CAJ_APE_EXT_CD_LOG( NUMPLAN, FECPLAN, ESTPLAN, FECAPE, USUAPE  ) '
           +' VALUES( '+IntToStr(nPlanilla)+', '+QuotedStr(meFecha.Text)+', ''E'', SYSDATE, '+QuotedStr(DM1.wUsuario)+' ); '
           +'END;';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Execute;
      sEstado:='E';
      sTipo:='E';
      Botones;
      ShowMessage('Enviado');
  End;

end;

End.

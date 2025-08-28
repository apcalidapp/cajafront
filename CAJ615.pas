////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ615.pas
// Formulario              : FEgrEfec
// Fecha de Creación       : 20/06/2012
// Autor                   : Hugo Noriega
// Objetivo                : Cobranzas de Efectivo de caja
////////////////////////////////////////////////////////////////////////

// Actualizaciones :
// HPP_201109_CAJ
// HPC_201210_CAJ  : 20/09/2012 - Añadir columnas a reporte
// DPP_201210_CAJ  : Se realiza el pase a producción a partir del HPC_201210_CAJ
// HPC_201301_CAJ  : 07/01/2013 - Se modifico los totales de Cobranza de FSC y Servicios (ppr1)
// SPP_201301_CAJ  : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// HPC_201302_CAJ  : 11/02/2013 - Se modifico filtro para reporte de FSC Anulados
// SPP_201302_CAJ  : Se realiza el pase a producción a partir del HPC_201302_CAJ

unit CAJ615;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ppEndUsr, ppDB, ppDBPipe, ppParameter,
  ppBands, ppClass, ppCtrls, ppVar, ppPrnabl, ppCache, ppComm, ppRelatv,
  ppProd, ppReport, wwdbdatetimepicker, ppViewr;

type
  TFCobEfec = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtpFecha: TwwDBDateTimePicker;
    dtpHasta: TwwDBDateTimePicker;
    ppr1: TppReport;
// Inicio: SPP_201301_CAJ
    ppParameterList1: TppParameterList;
    ppdb1: TppDBPipeline;
    ppd1: TppDesigner;
// Fin: DPP_201210_CAJ
    bbtnCobEfe: TBitBtn;
// Fin: SPP_201301_CAJ
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppDBText9: TppDBText;
    ppLabel15: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLine22: TppLine;
    ppLabel16: TppLabel;
    ppLine26: TppLine;
    ppLabel17: TppLabel;
    ppLabel19: TppLabel;
    ppLabel18: TppLabel;
// Inicio: SPP_201301_CAJ
    ppLine1: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLine20: TppLine;
    ppLabel24: TppLabel;
// Fin: SPP_201301_CAJ
    ppDetailBand1: TppDetailBand;
    ppsE: TppShape;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine12: TppLine;
    ppLine21: TppLine;
    ppLine23: TppLine;
    ppDBText10: TppDBText;
    ppLine27: TppLine;
    ppdbEstado: TppDBText;
// Inicio: SPP_201301_CAJ
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppLine11: TppLine;

    ppLine13: TppLine;
    ppLine14: TppLine;
    ppSummaryBand1: TppSummaryBand;
    ppShape2: TppShape;
    ppDBCalc1: TppDBCalc;
// Fin: SPP_201301_CAJ
    ppLabel1: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppLine29: TppLine;
    ppLine30: TppLine;
    ppLabel20: TppLabel;
    ppDBCalc6: TppDBCalc;
    ppLine25: TppLine;
    ppLine28: TppLine;
    ppLine31: TppLine;
    ppLine32: TppLine;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppLine33: TppLine;
// Inicio: SPP_201301_CAJ
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLine2: TppLine;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine24: TppLine;
// Fin: SPP_201301_CAJ
    procedure bbtnCobEfeClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ppDetailBand1BeforePrint(Sender: TObject);
    procedure ppr1PreviewFormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCobEfec: TFCobEfec;

implementation

{$R *.dfm}

Uses CAJDM1;

procedure TFCobEfec.bbtnCobEfeClick(Sender: TObject);
var
   xSQL, cOfi : String;
   dSum   : Double;
   nCon   : Integer;
   cFecha : String;
begin
   if dtpFecha.Date>Date then
   begin
      ShowMessage('Mensaje : No se puede procesar Fechas Futuras. La Fecha Maxima es '+DateToStr(Date)+'...');
      Exit;
   end;

   if dtpHasta.Date>Date then
   begin
      ShowMessage('Mensaje : No se puede procesar Fechas Futuras. La Fecha Maxima es '+DateToStr(Date)+'...');
      Exit;
   end;

   if dtpFecha.Date>dtpHasta.Date then
   begin
      ShowMessage('Mensaje : Fecha de Inicio NO puede ser mayor a Fecha Final ...');
      Exit;
   end;

// Inicio: DPP_201210_CAJ - No visualizar estado cuando se muestra un dia
   if dtpFecha.Text=dtpHasta.Text then
   begin
      cFecha:='Fecha '+dtpFecha.Text;
      ppdbEstado.Visible:=True;
      ppsE.Visible:=True;
   end
   else
   begin
      cFecha:='Desde '+dtpFecha.Text+' Hasta '+dtpHasta.Text;
      ppdbEstado.Visible:=False;
      ppsE.Visible:=False;
   end;
// Fin: DPP_201210_CAJ

   Screen.Cursor:=crHourGlass;

// Inicio: DPP_201210_CAJ - 18/09/2012 : Añadir columnas a reporte
   xSQL:='SELECT '''+cFecha+''' FECHA, B.OFDESNOM, A.USUARIO, C.USERNOM, '
        +  'SUM( CASE WHEN TIPO=''CRE'' THEN TOTASO  ELSE 0 END ) ASO_CRE, '
        +  'SUM( CASE WHEN TIPO=''CRE'' THEN IMPORTE ELSE 0 END ) IMP_CRE, '
        +  'SUM( CASE WHEN TIPO=''APO'' THEN TOTASO  ELSE 0 END ) ASO_APO, '
        +  'SUM( CASE WHEN TIPO=''APO'' THEN IMPORTE ELSE 0 END ) IMP_APO, '

        +  'SUM( CASE WHEN TIPO=''SES'' THEN TOTASO  ELSE 0 END ) ASO_SES, '
        +  'SUM( CASE WHEN TIPO=''SES'' THEN IMPORTE ELSE 0 END ) IMP_SES, '
        +  'SUM( CASE WHEN TIPO=''SED'' THEN TOTASO  ELSE 0 END ) ASO_SED, '
        +  'SUM( CASE WHEN TIPO=''SED'' THEN IMPORTE ELSE 0 END ) IMP_SED, '
        +  'SUM( CASE WHEN TIPO=''FSC'' THEN TOTASO  ELSE 0 END ) ASO_FSC, '
        +  'SUM( CASE WHEN TIPO=''FSC'' THEN IMPORTE ELSE 0 END ) IMP_FSC, '
// Inicio: SPP_201301_CAJ
        +  'SUM( CASE WHEN TIPO in (''CRE'',''APO'',''SES'',''FSC'') THEN IMPORTE ELSE 0 END ) IMP_TOTAL, '
        +  '0.00 IMP_SUM, 0.00 NUMERO, 0.00 SUM_GEN, '
        +  '100000000-SUM( CASE WHEN TIPO in (''CRE'',''APO'',''SES'',''FSC'') THEN IMPORTE ELSE 0 END ) IMP_TOT_GEN, '
// Fin: SPP_201301_CAJ
        +  'CASE WHEN MAX(D.USUARIO) IS NOT NULL THEN ''C'' ELSE ''A'' END ESTADO, '
        +  'CASE WHEN MAX(D.USUARIO) IS NOT NULL THEN 0 ELSE 1 END CERRAR '
        +'FROM '
        +'( '
        +'SELECT CREFPAG FECHA, OFDESID, USUARIO, ASOID, SUM(CREMTOCOB) IMPORTE, 1 TOTASO, ''CRE'' TIPO '
        +'FROM CRE310 '
        +'WHERE CREFPAG>='''+dtpFecha.Text+''' and CREFPAG<='''+dtpHasta.Text+''' '
        +  'AND FORPAGID IN (''02'') AND NOT CREESTID IN (''13'',''04'') '
        +'GROUP BY CREFPAG, OFDESID, USUARIO, ASOID '
        +'UNION ALL '
        +'SELECT TRANSFOPE FECHA, OFDESID, USUARIO, ASOID, SUM(TRANSMTO) IMPORTE, 1 TOTASO, ''APO'' TIPO '
        +'FROM APO301 '
        +'WHERE TRANSFOPE>='''+dtpFecha.Text+''' AND TRANSFOPE<='''+dtpHasta.Text+''' '
        +  'and FORPAGOID=''02'' '
        +'GROUP BY TRANSFOPE, OFDESID, USUARIO, ASOID '

        +'UNION ALL '
        +'SELECT A.CCFEMIS, B.OFDESID, A.NCOUSER, CLIEID, '
        +   'SUM(CASE WHEN A.TMONID = ''N'' AND A.NCOESTADO = ''C'' THEN A.NCOMTOORI ELSE 0 END ) IMPORTE, 1 TOTASO, ''SES'' TIPO '
        +'FROM CXC303 A, CAJ_CON_APE_CIE B '
        +'WHERE A.CIAID = ''02'' AND A.NCOESTADO in (''C'') '
        +  'AND CCFEMIS >='''+dtpFecha.Text+''' AND CCFEMIS<='''+dtpHasta.Text+''' '
        +  'AND A.TMONID = ''N'' '
        +  'AND A.NCOUSER = B.USUARIO(+) AND A.CCFEMIS=B.FECTRANS(+) '
        +'GROUP BY A.CCFEMIS, B.OFDESID, A.NCOUSER, CLIEID '
        +'UNION ALL '
        +'SELECT A.CCFEMIS, B.OFDESID, A.NCOUSER, CLIEID, '
        +  'SUM(CASE WHEN A.TMONID = ''D'' AND A.NCOESTADO = ''C'' THEN A.NCOMTOORI ELSE 0 END ) IMPORTE, 1 TOTASO, ''SED'' TIPO '
        +'FROM CXC303 A, CAJ_CON_APE_CIE B '
        +'WHERE A.CIAID = ''02'' AND A.NCOESTADO in (''C'') '
        +  'AND CCFEMIS >='''+dtpFecha.Text+''' AND CCFEMIS<='''+dtpHasta.Text+''' '
        +  'AND A.TMONID = ''D'' '
        +  'AND A.NCOUSER = B.USUARIO(+) AND A.CCFEMIS=B.FECTRANS(+) '
        +'GROUP BY A.CCFEMIS, B.OFDESID, A.NCOUSER, CLIEID '
        +'UNION ALL '
        +'SELECT FEC_COB_DEU, B.OFDESID, USU_COB_DEU, ASOID, SUM(IMP_COB_DEU), 1 TOTASO, ''FSC'' TIPO '
        +'from COB_FSC_PAGOS_AL_FSC A, CAJ_CON_APE_CIE B '
        +'where FEC_CRE_COB_FSC>='''+dtpFecha.Text+''' AND FEC_CRE_COB_FSC<='''+dtpHasta.Text+''' '
// Inicio: SPP_201302_CAJ  : 11/02/2013 - Se modifico filtro para reporte de FSC Anulados
        +  'AND FORPAGID=''02'' AND EST_COB_COD NOT IN (''13'',''04'',''99'') '
// Fin: SPP_201302_CAJ  : 11/02/2013 - Se modifico filtro para reporte de FSC Anulados
        +  'AND A.USU_COB_DEU = B.USUARIO(+) AND A.FEC_COB_DEU=B.FECTRANS(+) '
        +'GROUP BY FEC_COB_DEU, B.OFDESID, USU_COB_DEU, ASOID '

        +'ORDER BY OFDESID '

        +') A, APO110 B, TGE006 C, CAJA902 D '
        +'WHERE A.OFDESID=B.OFDESID(+) AND A.USUARIO=C.USERID(+) '
        +  'and A.OFDESID=D.OFDESID(+) and FECTRANS(+)='''+dtpHasta.Text+''' '
        +  'and A.USUARIO=D.USUARIO(+) '
        +'GROUP BY A.OFDESID, B.OFDESNOM, A.USUARIO, C.USERNOM '
        +'ORDER BY B.OFDESNOM, C.USERNOM';
// Fin: DPP_201210_CAJ - 18/09/2012 : Añadir columnas a reporte

   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest( xSQL );
   DM1.cdsConsulta.Open;

   if DM1.cdsConsulta.RecordCount<=0 then
   begin
      Screen.Cursor:=crDefault;
      ShowMessage('Mensaje : No Existe Información para la Fecha Selecionada...');
      Exit;
   end;

   DM1.cdsConsulta.indexfieldnames:='OFDESNOM;IMP_TOT_GEN';

   nCon:=1;
   dSum:=0;
   DM1.cdsConsulta.first;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   while not DM1.cdsConsulta.Eof do
   begin
      DM1.cdsConsulta.Edit;
      dSum:=dSum+DM1.cdsConsulta.FieldByName('IMP_TOTAL').AsFloat;
      DM1.cdsConsulta.Next;
      if (cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString) OR (DM1.cdsConsulta.Eof) then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        if not DM1.cdsConsulta.Eof then
           DM1.cdsConsulta.Prior;
        DM1.cdsConsulta.Edit;
        DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat:=dSum;
        DM1.cdsConsulta.Next;
        dSum:=0;
        nCon:=nCon+1;
      end;
   end;

   DM1.cdsConsulta.Last;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   dSum:=DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat;
   while not DM1.cdsConsulta.Bof do
   begin
      DM1.cdsConsulta.Edit;
      DM1.cdsConsulta.FieldByName('SUM_GEN').AsFloat:=100000000-dSum;
      DM1.cdsConsulta.Prior;
      if cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        dSum:=DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat;
      end;
   end;

   DM1.cdsConsulta.indexfieldnames:='SUM_GEN;OFDESNOM;IMP_TOT_GEN';

   nCon:=1;
   DM1.cdsConsulta.first;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   while not DM1.cdsConsulta.Eof do
   begin
      DM1.cdsConsulta.Edit;
      DM1.cdsConsulta.FieldByName('NUMERO').AsFloat:=nCon;
      DM1.cdsConsulta.Next;
      if (cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString) OR (DM1.cdsConsulta.Eof) then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        nCon:=nCon+1;
      end;
   end;
   Screen.Cursor:=crDefault;
// SPP_201301_CAJ  : 07/01/2012 - Se modifico los totales de Cobranza de FSC y Servicios (ppr1)
   ppr1.Print
// SPP_201301_CAJ  : 07/01/2012 - Se modifico los totales de Cobranza de FSC y Servicios (ppr1)
   //ppd1.ShowModal;

end;

procedure TFCobEfec.FormActivate(Sender: TObject);
begin
  dtpFecha.Date:=DM1.FechaSys;
  dtpHasta.Date:=DM1.FechaSys;
end;

procedure TFCobEfec.ppDetailBand1BeforePrint(Sender: TObject);
begin
  if DM1.cdsConsulta.FieldByName('ESTADO').AsString='A' then
     ppsE.Brush.Color:=clLime
  else
     ppsE.Brush.Color:=clRed;
end;

procedure TFCobEfec.ppr1PreviewFormCreate(Sender: TObject);
begin
   ppr1.PreviewForm.WindowState:=WsMaximized;
   TppViewer(ppr1.PreviewForm.Viewer).ZoomPercentage:=100;

end;

procedure TFCobEfec.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If key=#13 Then
   begin
      key:=#0;
      perform(CM_DialogKey,VK_TAB,0);
   end;
end;
// Fin: HPP_201109_CAJ

procedure TFCobEfec.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// Inicio: HPP_201111_CAJ
   DM1.cdsConsulta.Close;
// Fin: HPP_201111_CAJ
end;

end.

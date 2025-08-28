unit CAJ205;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ205.pas
// Formulario              : FCntCompraDeu
// Fecha de Creación       : 30/12/2021
// Autor                   : Hugo Noriega
// Objetivo                : Contabilidad
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// CAJ_202104_HPC : Opción Compra de Deuda - Contabilidad

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Wwdatsrc, DBClient, wwclient, Buttons, Wwdbigrd, Grids,
  Wwdbgrid, fcButton, fcImgBtn, StdCtrls, wwdblook, ExtCtrls, Spin,
  ppParameter, ppCtrls, ppBands, ppClass, ppVar, ppPrnabl, ppCache, ppProd,
  ppReport, ppEndUsr, ppComm, ppRelatv, ppDB, ppDBPipe,ComObj,Excel2000;

type
  TFCntCompraDeu = class(TForm)
    bbtnVerCNT: TfcImageBtn;
    bbtnCerrarCNT: TfcImageBtn;
    bbtnTransfCNT: TfcImageBtn;
    cdsDatos: TwwClientDataSet;
    dsDatos: TwwDataSource;
    pnlCrear: TPanel;
    BitSalir: TBitBtn;
    pnlDatos: TPanel;
    dbgDatos: TwwDBGrid;
    dbgDepIButton: TwwIButton;
    seAnio: TSpinEdit;
    seMes: TSpinEdit;
    bbtnGenCNT: TfcImageBtn;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ppdb1: TppDBPipeline;
    ppd1: TppDesigner;
    ppr1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDBText3: TppDBText;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel3: TppLabel;
    pplTitulo: TppLabel;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText14: TppDBText;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine2: TppLine;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppLabel1: TppLabel;
    ppDBText13: TppDBText;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLine1: TppLine;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppLabel2: TppLabel;
    ppParameterList1: TppParameterList;
    fcImageBtn1: TfcImageBtn;
    ppdbDet: TppDBPipeline;
    ppdDet: TppDesigner;
    cdsDet: TwwClientDataSet;
    dsDet: TwwDataSource;
    pprDet: TppReport;
    ppParameterList2: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppLabel4: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppLine5: TppLine;
    ppSummaryBand1: TppSummaryBand;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppLine6: TppLine;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLabel24: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppDBText22: TppDBText;
    ppLabel25: TppLabel;
    ppDBText23: TppDBText;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    Label5: TLabel;
    bbtnReproceso: TfcImageBtn;
    BitExporta: TBitBtn;
    sdlgGuardaArchivo: TSaveDialog;
    procedure FormActivate(Sender: TObject);
    procedure dbgDepIButtonClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtnGenCNTClick(Sender: TObject);
    procedure bbtnVerCNTClick(Sender: TObject);
    procedure fcImageBtn1Click(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure dbgDatosDblClick(Sender: TObject);
    procedure bbtnReprocesoClick(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
  private
    { Private declarations }
    sLink : String;
//  sdlgGuardaArchivo: TSaveDialog;
    cdsReporte: TwwClientDataSet;
  public
    { Public declarations }
    procedure MostrarDatos;
    Procedure ReporteContabiliza;
    Procedure GeneraExcelContabilidadCD;

  end;

var
  FCntCompraDeu: TFCntCompraDeu;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFCntCompraDeu.FormActivate(Sender: TObject);
begin
   sLink:='';
   MostrarDatos;
end;

procedure TFCntCompraDeu.MostrarDatos;
var
  xSQL : String;
begin
  xSQL:='SELECT CIAID, TDIARID, CNTANOMM, ESTADO, FECCNT, FECCRE, USUCRE, FECREG, USEREG '
       + ' FROM DB2ADMIN.CAJ_BOVEDA_CNT '
       +'ORDER BY CIAID, TDIARID, CNTANOMM DESC';
  cdsDatos.Close;
  cdsDatos.DataRequest(xSQL);
  cdsDatos.Open;

  dbgDatos.Selected.Clear;
  dbgDatos.Selected.Add('CIAID'    + #9 + '8' + #9 + 'Compañía');
  dbgDatos.Selected.Add('TDIARID'  + #9 + '8' + #9 + 'Origen');
  dbgDatos.Selected.Add('CNTANOMM' + #9 + '8' + #9 + 'Periodo');
  dbgDatos.Selected.Add('FECCNT'   + #9 + '10' + #9 + 'Fecha CNT');
  dbgDatos.Selected.Add('FECCRE'   + #9 + '16' + #9 + 'Fecha y Hora~Registro');
  dbgDatos.Selected.Add('USUCRE'   + #9 + '15' + #9 + 'Usuario de~Registro');
  dbgDatos.Selected.Add('FECREG'   + #9 + '16' + #9 + 'Fecha y Hora~Reproceso');
  dbgDatos.Selected.Add('USEREG'   + #9 + '15' + #9 + 'Usuario de~Reproceso');
  dbgDatos.ApplySelected;

end;


procedure TFCntCompraDeu.dbgDepIButtonClick(Sender: TObject);
begin
   seAnio.Enabled:=True;
   seMes.Enabled :=True;
   bbtnReproceso.Visible:=False;
   bbtnGenCNT.Visible   :=True;
   pnlCrear.Visible:=True;
   pnlDatos.Enabled:=False;
end;

procedure TFCntCompraDeu.BitBtn1Click(Sender: TObject);
begin
   pnlCrear.Visible:=False;
   pnlDatos.Enabled:=True;
   MostrarDatos;
end;

procedure TFCntCompraDeu.bbtnGenCNTClick(Sender: TObject);
var
  xSQL : String;
  xCia : String;
  xTdi : String;
  xPer : String;
  xEst : String;
begin

  xCia := '02';
  xTdi := '67';
  if seMes.Value>=10 then
     xPer := seAnio.Text+seMes.Text
  else
     xPer := seAnio.Text+ '0'+seMes.Text;
  xEst := 'I';


  // Verifica que Periodo esté Abierto
  xSQL := 'Select DB2ADMIN.FN_CNT_BUSCA_PER_ABIERTO('+quotedstr('02')+','+quotedstr(xPer)+') RESULTADO from DUAL';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  If DM1.cdsQry.FieldByName('RESULTADO').AsString<>'OK' Then
  Begin
     ShowMessage(DM1.cdsQry.FieldByName('RESULTADO').AsString);
     Exit;
  End;

  xSQL:='SELECT * FROM DB2ADMIN.CAJ_BOVEDA_CNT '
       +' WHERE CIAID='    + QuotedStr(xCia)
       +'   AND TDIARID='  + QuotedStr(xTdi)
       +'   AND CNTANOMM=' + QuotedStr(xPer);
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;

  if DM1.cdsQry.RecordCount>0 then
  begin
      MessageDlg('El Periodo Existe..!', mtError, [mbOk], 0);
      Exit;
  end;

  xSQL:='Begin '
       + '   DB2ADMIN.SP_CAJ_CNT_COMPRA_DEUDA('
       +        quotedstr('02')  + ', '
       +        quotedstr('67')  + ', '
       +        quotedstr(xPer)  + ', '
       +        quotedstr(DM1.wUsuario) + ');'
       + '   End;';
  Try
     DM1.DCOM1.APPSERVER.EjecutaSQL(xSQL);
  Except
     Screen.Cursor := crDefault;
     ShowMessage('No se pudo Generar los asientos Contables');
     Exit;
  End;

  xSQL:='INSERT INTO DB2ADMIN.CAJ_BOVEDA_CNT ( CIAID, TDIARID, CNTANOMM, ESTADO, FECCRE, USUCRE, FECCNT ) '
       +'VALUES( '+ QuotedStr(xCia)+ ', ' +QuotedStr(xTdi)+ ', ' +QuotedStr(xPer) + ', '
                  + QuotedStr(xEst)+ ', SYSDATE, '+QuotedStr( DM1.wUsuario )+ ', TRUNC(SYSDATE) )';
  DM1.DCOM1.AppServer.EjecutaSql(xSQL);
  pnlCrear.Visible:=False;
  pnlDatos.Enabled:=True;
  ShowMessage('Ok');
  MostrarDatos;
end;

procedure TFCntCompraDeu.bbtnVerCNTClick(Sender: TObject);
begin
   ReporteContabiliza;
end;


Procedure TFCntCompraDeu.ReporteContabiliza;
Var
   xSQL, xSQLCNT311, cTDesWhere, xPeriodo ,xTDiarid, cTitulo : String;
Begin

   Screen.Cursor := crHourGlass;
   xPeriodo := cdsDatos.FIELDBYNAME('CNTANOMM').AsString;
   xTDiarid := cdsDatos.FIELDBYNAME('TDIARID').AsString;
   cTitulo:='COMPRA DE DEUDA - CAJ';
   xSQL:='SELECT * FROM ( '
        +'SELECT * FROM CNT311 '
        + 'WHERE CIAID>=''02'' AND CNTANOMM = ''' + xPeriodo + ''' '
        + 'AND TDIARID =''' + xTDiarid + ''' '
        +'UNION ALL '
        + 'SELECT * FROM CNT301 '
        + 'WHERE CIAID>=''02'' AND CNTANOMM = ''' + xPeriodo + ''' '
        + 'AND TDIARID =''' + xTDiarid + ''' '
        + ' ) '
        + 'ORDER BY CIAID, TDIARID, CNTCOMPROB, CNTREG';

   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;

   Screen.Cursor := crDefault;

   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      ppdb1.DataSource := Nil;
      ppr1.DataPipeline := Nil;
      ppdb1.DataSource := DM1.dsQry;
      ppr1.DataPipeline := ppdb1;
      pplTitulo.Caption := cTitulo;
      ppr1.Print;
      ppr1.Stop;
      ppdb1.DataSource := Nil;
      ppr1.DataPipeline := Nil;
   End
   Else
   Begin
      MessageDlg('No se ha Generado Contabilización !', mtError, [mbOk], 0);
   End;
End;

procedure TFCntCompraDeu.fcImageBtn1Click(Sender: TObject);
var
   xFecIni : String;
   xFecFin : String;
   xSQL : String;
   xPer : String;
begin
   xPer := Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,5,2)+'/'+ Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,1,4);

   xFecIni:='01/'+xPer;

   xSQL:='Select last_day( '+QuotedStr(xFecIni)+' ) FECFIN from dual';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xFecFin := DM1.cdsQry.FIELDBYNAME('FECFIN').AsString;

   xSQL:='SELECT D.FECPLAN, '
        +'  C.NUMPLAN,   '
        +'          X.ASOID,  '
        +'          A.CREDID,  '
        +'          A.ASODNI,   '
        +'          X.ASOAPENOM,   '
        +'          C.FECREG,   '
        +'          C.USUREG,  '
        +'          NUMCOM,  '
        +'          CASE WHEN C.PAGADO = ''S'' THEN FECCOM ELSE NULL END FECCOM,  '
        +'          X.MONCOMDEU,   '
        +'          NVL(C.PAGOENT,0) + NVL(C.PAGOEFE, 0) MONPAG,   '
        +'          CASE WHEN C.PAGADO = ''S'' THEN ROUND(X.MONCOMDEU - (NVL(C.PAGOENT,0) + NVL(C.PAGOEFE, 0)), 2) else 0.00 END MONDIFE,  '
        +'          DENSE_RANK() OVER(ORDER BY FECCOM) AS ASIENTO,  '
        +           QuotedStr( cdsDatos.FIELDBYNAME('CNTANOMM').AsString )+ ' PERIODO '
        +'     FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB'+sLink+' D,  '
        +'          DB2ADMIN.CAJ_PLAN_COM_DEU_DET'+sLink+' C,   '
        +'         (SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
        +'         B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
        +'         B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, D.DESESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
        +'         FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C, DB2ADMIN.SIO_COMPRA_DEUDA_ESTADO D '
        +'         WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
        +'         AND B.CODENT=C.CODENTBAN(+)   '
        +'         AND B.CREDID IS NOT NULL AND A.CODESTDEU = D.CODESTDEU) X,  '
        +'         DB2ADMIN.CRE301'+sLink+'  A  '
        +'    WHERE D.ESTPLAN = ''C'' '
        +'      AND D.NUMPLAN = C.NUMPLAN '
        +'      AND C.FECCOM>=' + QuotedStr(xFecIni)
        +'      AND C.FECCOM<=' + QuotedStr(xFecFin)
        +'      AND PAGADO=''S''  '
        +'      AND C.CODCOMDEUDET = X.CODCOMDEUDET   '
        +'      AND X.ASOID = A.ASOID AND X.CREDID = A.CREDID'
        +'      AND CREESTID NOT IN (''13'')   '
        +'    order by C.FECCOM, NUMPLAN, FECREG';
   Screen.Cursor := crHourGlass;
   cdsDet.Close;
   cdsDet.DataRequest(xSQL);
   cdsDet.Open;
   Screen.Cursor := crDefault;

   If cdsDet.RecordCount > 0 Then
   Begin
      ppdbDet.DataSource := dsDet;
      //ppdDet.ShowModal;
      pprDet.Print;
      pprDet.Stop;
   End;
end;

procedure TFCntCompraDeu.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFCntCompraDeu.dbgDatosDblClick(Sender: TObject);
begin
   seAnio.Value := strtoint(Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,1,4));
   seMes.Value  := strtoint(Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,5,2));
   seAnio.Enabled:=False;
   seMes.Enabled:=False;
   bbtnReproceso.Visible:=True;
   bbtnGenCNT.Visible   :=False;
   pnlCrear.Visible:=True;
   pnlDatos.Enabled:=False;
end;

procedure TFCntCompraDeu.bbtnReprocesoClick(Sender: TObject);
var
  xSQL : String;
  xCia : String;
  xTdi : String;
  xPer : String;
  xEst : String;
begin
  xCia := '02';
  xTdi := '67';
  if seMes.Value>=10 then
     xPer := seAnio.Text+seMes.Text
  else
     xPer := seAnio.Text+ '0'+seMes.Text;
  xEst := 'I';

  // Verifica que Periodo esté Abierto
  xSQL := 'Select DB2ADMIN.FN_CNT_BUSCA_PER_ABIERTO('+quotedstr('02')+','+quotedstr(xPer)+') RESULTADO from DUAL';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  If DM1.cdsQry.FieldByName('RESULTADO').AsString<>'OK' Then
  Begin
     ShowMessage(DM1.cdsQry.FieldByName('RESULTADO').AsString);
     Exit;
  End;

  xSQL:='SELECT * FROM DB2ADMIN.CAJ_BOVEDA_CNT '
       +' WHERE CIAID='    + QuotedStr(xCia)
       +'   AND TDIARID='  + QuotedStr(xTdi)
       +'   AND CNTANOMM=' + QuotedStr(xPer);
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;

  if DM1.cdsQry.RecordCount<0 then
  begin
      MessageDlg('El Periodo No Existe..!', mtError, [mbOk], 0);
      Exit;
  end;

  xSQL:='Begin '
       + '   DB2ADMIN.SP_CAJ_CNT_COMPRA_DEUDA('
       +        quotedstr('02')  + ', '
       +        quotedstr('67')  + ', '
       +        quotedstr(xPer)  + ', '
       +        quotedstr(DM1.wUsuario) + ');'
       + '   End;';
  Try
     DM1.DCOM1.APPSERVER.EjecutaSQL(xSQL);
  Except
     Screen.Cursor := crDefault;
     ShowMessage('No se pudo Generar los asientos Contables');
     Exit;
  End;

  xSQL:='UPDATE DB2ADMIN.CAJ_BOVEDA_CNT '
       + '  SET USEREG='+QuotedStr( DM1.wUsuario )+', '
       +     '  FECCNT=TRUNC(SYSDATE), '
       +     '  FECREG=SYSDATE '
       +'WHERE CIAID='   + QuotedStr(xCia)
       + ' AND TDIARID=' + QuotedStr(xTdi)
       + ' AND CNTANOMM='+ QuotedStr(xPer);
  DM1.DCOM1.AppServer.EjecutaSql(xSQL);
  pnlCrear.Visible:=False;
  pnlDatos.Enabled:=True;
  ShowMessage('Ok');
  MostrarDatos;

end;
//MMUCHA - INICIO
procedure TFCntCompraDeu.BitExportaClick(Sender: TObject);
var
   xFecIni : String;
   xFecFin : String;
   xSQL : String;
   xPer : String;
begin


   xPer := Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,5,2)+'/'+ Copy(cdsDatos.FIELDBYNAME('CNTANOMM').AsString,1,4);

   xFecIni:='01/'+xPer;

   xSQL:='Select last_day( '+QuotedStr(xFecIni)+' ) FECFIN from dual';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xFecFin := DM1.cdsQry.FIELDBYNAME('FECFIN').AsString;

   xSQL:='SELECT D.FECPLAN, '
        +'  C.NUMPLAN,   '
        +'          X.ASOID,  '
        +'          A.CREDID,  '
        +'          A.ASODNI,   '
        +'          X.ASOAPENOM,   '
        +'          C.FECREG,   '
        +'          C.USUREG,  '
        +'          NUMCOM,  '
        +'          CASE WHEN C.PAGADO = ''S'' THEN FECCOM ELSE NULL END FECCOM,  '
        +'          X.MONCOMDEU,   '
        +'          NVL(C.PAGOENT,0) + NVL(C.PAGOEFE, 0) MONPAG,   '
        +'          CASE WHEN C.PAGADO = ''S'' THEN ROUND(X.MONCOMDEU - (NVL(C.PAGOENT,0) + NVL(C.PAGOEFE, 0)), 2) else 0.00 END MONDIFE,  '
        +'          DENSE_RANK() OVER(ORDER BY FECCOM) AS ASIENTO,  '
        +           QuotedStr( cdsDatos.FIELDBYNAME('CNTANOMM').AsString )+ ' PERIODO '
        +'     FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB'+sLink+' D,  '
        +'          DB2ADMIN.CAJ_PLAN_COM_DEU_DET'+sLink+' C,   '
        +'         (SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
        +'         B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
        +'         B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, D.DESESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
        +'         FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C, DB2ADMIN.SIO_COMPRA_DEUDA_ESTADO D '
        +'         WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
        +'         AND B.CODENT=C.CODENTBAN(+)   '
        +'         AND B.CREDID IS NOT NULL AND A.CODESTDEU = D.CODESTDEU) X,  '
        +'         DB2ADMIN.CRE301'+sLink+'  A  '
        +'    WHERE D.ESTPLAN = ''C'' '
        +'      AND D.NUMPLAN = C.NUMPLAN '
        +'      AND C.FECCOM>=' + QuotedStr(xFecIni)
        +'      AND C.FECCOM<=' + QuotedStr(xFecFin)
        +'      AND PAGADO=''S''  '
        +'      AND C.CODCOMDEUDET = X.CODCOMDEUDET   '
        +'      AND X.ASOID = A.ASOID AND X.CREDID = A.CREDID'
        +'      AND CREESTID NOT IN (''13'')   '
        +'    order by C.FECCOM, NUMPLAN, FECREG';
   Screen.Cursor := crHourGlass;
   cdsDet.Close;
   cdsDet.DataRequest(xSQL);
   cdsDet.Open;
   Screen.Cursor := crDefault;

  { If cdsDet.RecordCount > 0 Then
   Begin
      ppdbDet.DataSource := dsDet;
      pprDet.Print;
      pprDet.Stop;
   End;
   }
   GeneraExcelContabilidadCD

end;

Procedure TFCntCompraDeu.GeneraExcelContabilidadCD;
Var
   wAno, wMes, wDia: Word;
   xNomArchivo: String;
   xFecha: String;
   Sheet, XLApp: Variant;
   i, xContador : Integer;
   sCiudad : String;
   nPagado, nNoPagado : Integer;
Begin
   decodedate(DM1.FechaSys, wAno, wMes, wDia);
   xFecha := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2) + DM1.StrZero(inttostr(wDia), 2);
   xNomArchivo := 'CONTABILIDAD_'+ xFecha;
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

      i := 1;
      inc(i);
      sheet.cells[i, 1] := 'CAJA-BÓVEDA';
      sheet.cells[i, 4] := 'COMPRA DEUDA - PAGADOS';
      sheet.cells[i, 6] := 'PERIODO:';
      sheet.cells[i, 7] := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2);
      sheet.cells[i, 1].Font.Bold := True;
      sheet.cells[i, 4].Font.Bold := True;
      sheet.cells[i, 6].Font.Bold := True;
      sheet.cells[i, 7].Font.Bold := True;
      inc(i);inc(i);
      sheet.Columns[4].ColumnWidth := 35;
      sheet.Columns[7].HorizontalAlignment:= xlHAlignCenter; // Texto centrado

      For xContador := 1 To 7 Do
      Begin
         sheet.cells[i, xContador].Interior.Color := clMoneyGreen;
         sheet.cells[i, xContador].Font.Bold := True;
         sheet.cells[i, xContador].Font.Name := 'Calibri';
         sheet.cells[i, xContador].Font.Size := 10;
      End;

      sheet.cells[i, 1] := 'PLANILLA';
      sheet.cells[i, 2] := 'FECHA PAGO';
      sheet.cells[i, 3] := 'DNI';
      sheet.cells[i, 4] := 'DOCENTE';
      sheet.cells[i, 5] := 'COMPRA';
      sheet.cells[i, 6] := 'PAGADO';
      sheet.cells[i, 7] := 'DIFERENCIA';
      nPagado  :=0;
      nNoPagado:=0;
      cdsDet.First;
      
      While Not cdsDet.Eof Do
      Begin
         inc(i);

         sheet.cells[i, 1] := cdsDet.FieldbyName('NUMPLAN').AsString;
         sheet.cells[i, 2] := chr(39) + cdsDet.FieldbyName('FECPLAN').AsString;
         sheet.cells[i, 3] := chr(39) + cdsDet.FieldbyName('ASODNI').AsString;
         sheet.cells[i, 4] := chr(39) + cdsDet.FieldbyName('ASOAPENOM').AsString;
         sheet.cells[i, 5] := floattostrf(cdsDet.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);
         sheet.cells[i, 6] := floattostrf(cdsDet.FieldbyName('MONPAG').AsFloat, ffNumber, 15, 2);
         sheet.cells[i, 7] := floattostrf(cdsDet.FieldbyName('MONDIFE').AsFloat, ffNumber, 15, 2);
         cdsDet.Next;
      End;
      inc(i);
      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');
   End;
End;

//MMUCHA - FIN




end.

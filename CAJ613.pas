Unit CAJ613;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ613
// Formulario           :   fComAnulados
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Reportes de Anulados de Caja : Comprobantes y montos asignados

// Actualizaciones      :
// HPC_201101_CAJ  31/01/2011 F6-Muestra e imprime los PAGOS ANULADOS en un determinado rango de fecha.
// HPP_201106_CAJ  HPC_201105_CAJ 24/05/2011
//                Se modificó la opción  para que pueda generar dos tipos de reportes:
//                1. Cuotas anuladas / 2. Montos asignados anulados
// HPC_201111_CAJ  21/09/2011 -  Al imprimir montos asignados anulados, debe mostrar el motivo
// HPP_201112_CAJ   : Se realiza el pase a producción a partir del pase HPC_201111_CAJ
// HPC_201209_CAJ   : Anadir en Reporte de Anulados : Datos del Supervisor que ANULA hora
// DPP_201209_CAJ   : El pase se realiza a partir del pase HPC_201209_CAJ
// HPC_201302_CAJ   : Anadir Anulados por FSC
// SPP_201302_CAJ   : Se realiza el pase a producción a partir del HPC_201302_CAJ

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ppBands, ppClass, ppCtrls, ppVar, ppPrnabl, ppCache, ppProd,
   ppReport, ppDB, ppComm, ppRelatv, ppDBPipe, StdCtrls, ComCtrls, Grids,
   DBGrids, fcButton, fcImgBtn, fcShapeBtn, Buttons, ExtCtrls, 
   ppStrtch, ppMemo, ppEndUsr, ppParameter; // DPP_201209_CAJ

Type
   TfComAnulados = Class(TForm)
      DataAnulados: TppDBPipeline;
      RepoAnulados: TppReport;
      DtpFecIni: TDateTimePicker;
      DtpFecFin: TDateTimePicker;
      Label2: TLabel;
      Label1: TLabel;
      BitImprimir: TBitBtn;
      BitExporta: TBitBtn;
      z2bbtnSalir: TfcShapeBtn;
      dtgData: TDBGrid;
      rgTipo: TRadioGroup;
      ppdbAnu: TppDBPipeline;
      pprAnu: TppReport;
    ppd1: TppDesigner;
    ppParameterList1: TppParameterList;
    ppParameterList2: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppDBText6: TppDBText;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel19: TppLabel;
    ppLabel22: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBMemo1: TppDBMemo;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppLine3: TppLine;
    ppLabel17: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    ppLine4: TppLine;
    ppDBCalc1: TppDBCalc;
    ppLabel18: TppLabel;
    ppHeaderBand18: TppHeaderBand;
    ppLabel395: TppLabel;
    ppLabel396: TppLabel;
    ppLabel397: TppLabel;
    ppLabel398: TppLabel;
    ppLabel399: TppLabel;
    ppSystemVariable52: TppSystemVariable;
    ppSystemVariable53: TppSystemVariable;
    ppSystemVariable54: TppSystemVariable;
    xLabel01: TppLabel;
    ppLabel401: TppLabel;
    ppLabel402: TppLabel;
    ppLabel403: TppLabel;
    xLabel02: TppLabel;
    ppDetailBand18: TppDetailBand;
    ppShape49: TppShape;
    ppDBText151: TppDBText;
    ppDBText152: TppDBText;
    ppDBText153: TppDBText;
    ppDBText154: TppDBText;
    ppDBText155: TppDBText;
    ppDBText158: TppDBText;
    ppDBText159: TppDBText;
    ppLabel409: TppLabel;
    ppDBText160: TppDBText;
    ppDBText1: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppLabel21: TppLabel;
    ppFooterBand18: TppFooterBand;
    ppSummaryBand18: TppSummaryBand;
    ppDBCalc146: TppDBCalc;
    ppLine72: TppLine;
    ppLabel405: TppLabel;
    ppLabel406: TppLabel;
    ppLine73: TppLine;
    ppDBCalc147: TppDBCalc;
    ppLabel407: TppLabel;
    ppLabel408: TppLabel;
    ppGroup15: TppGroup;
    ppGroupHeaderBand15: TppGroupHeaderBand;
    ppDBText156: TppDBText;
    ppGroupFooterBand15: TppGroupFooterBand;
    ppDBCalc148: TppDBCalc;
    ppLine76: TppLine;
    ppLabel418: TppLabel;
    ppLabel419: TppLabel;
    ppLine77: TppLine;
    ppDBCalc149: TppDBCalc;
    ppLabel420: TppLabel;
    ppLabel421: TppLabel;
    ppGroup16: TppGroup;
    ppGroupHeaderBand16: TppGroupHeaderBand;
    ppLabel422: TppLabel;
    ppDBText157: TppDBText;
    ppLabel413: TppLabel;
    ppLabel414: TppLabel;
    ppLabel415: TppLabel;
    ppLabel416: TppLabel;
    ppLabel417: TppLabel;
    ppLine74: TppLine;
    ppLine75: TppLine;
    ppLabel410: TppLabel;
    ppLabel411: TppLabel;
    ppLabel1: TppLabel;
    ppLabel20: TppLabel;
    ppGroupFooterBand16: TppGroupFooterBand;
   // Fin: HPP_201112_CAJ
      Procedure FormActivate(Sender: TObject);
      Procedure BitImprimirClick(Sender: TObject);
      Procedure BitExportaClick(Sender: TObject);
      Procedure z2bbtnSalirClick(Sender: TObject);
   Private
      { Private declarations }
   Public
      { Public declarations }
   End;

Var
   fComAnulados: TfComAnulados;

Implementation

Uses CAJDM1;

{$R *.dfm}

Procedure TfComAnulados.FormActivate(Sender: TObject);
Begin
   DtpFecIni.Date := DM1.FechaSys;
   DtpFecFin.Date := DM1.FechaSys;
End;

Procedure TfComAnulados.BitImprimirClick(Sender: TObject);
Var
   xSQL: String;
Begin
   Screen.Cursor := crHourGlass;

   if rgTipo.ItemIndex=0 then
   begin
      // Inicio: DPP_201209_CAJ   : Anadir en Reporte de Anulados : Datos del Supervisor que ANULA
      // Se agregó el nombre de cajero que generó la Solicitud
      xSQL := 'SELECT A.ASOID,A.USEID,A.ASOCODMOD,A.ASOAPENOM,ASODNI,TRANSNOPE,OBSANULA,TRANSMTO,REGISTROS, '
            + '      TIPO, FECANULA, USUANULA, C.OFDESID, D.OFDESNOM, A.USR_CREA '
            + ' FROM ( SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,TRANSNOPE,OBSANULA, '
            + '               SUM(TRANSMTO) TRANSMTO,COUNT(*) REGISTROS,''APORTES'' TIPO,'
            + '               FECANULA, MAX(USUANULA) USUANULA, MAX(USUARIO) USR_CREA '
            + '          FROM APO313 '
            + '         WHERE TO_DATE(FECANULA) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '           AND FORPAGOID=''02'' '
            + '         GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,TRANSNOPE,OBSANULA, FECANULA '
            + '        UNION '
            + '        SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,DOCUMENTO,MOTANUL, SUM(MONTOSOL) MONTOSOL, '
            + '               COUNT(*) REGISTROS,''DESEMBOLSOS'' TIPO, FECANUL FECANULA, '
            + '               MAX(USRANUL) USUANULA, MAX(USUARIO) USR_CREA '
            + '          FROM DESEFE '
            + '         WHERE TO_DATE(FECANUL) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '           AND ANULADO=''S'' '
            + '           AND DOCUMENTO IS NOT NULL '
            + '         GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MOTANUL, FECANUL '
            + '        UNION '
            + '        SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,CREDOCPAG,CREMENANU,SUM(CREMTOCOB) CREMTOCOB,'
            + '               COUNT(*) REGISTROS,''CUOTAS'' TIPO, FECANULA FECANULA, '
            + '               MAX(USRANULA) USUANULA, MAX(USUARIO) USR_CREA '
            + '          FROM COB901 '
            + '         WHERE TO_DATE(FECANULA) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '           AND FORPAGID=''02'' '
            + '           AND CREESTID=''13'' '
            + '         GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,CREDOCPAG,CREMENANU, FECANULA '
// Inicio: SPP_201302_CAJ   : Anadir Anulados por FSC
            + '        UNION '
            + '        SELECT ASOID, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE, OBS_COB_ANU, SUM(IMP_COB_DEU) MONTOSOL, COUNT(*) TOTASO, ''FSC'' TIPO, MAX(FEC_HOR_ANU), MAX(USU_ANU), MAX(USU_COB_DEU) '
            + '         from COB_FSC_PAGOS_AL_FSC A, CAJ_CON_APE_CIE B '
            + '         where FEC_CRE_COB_FSC>='+ QuotedStr(DateToStr(DtpFecIni.Date)) +' AND FEC_CRE_COB_FSC<='+ QuotedStr(DateToStr(DtpFecFin.Date))
            + '           AND FORPAGID=''02'' AND EST_COB_COD IN (''13'') '
            + '           AND A.USU_COB_DEU = B.USUARIO(+) AND A.FEC_COB_DEU=B.FECTRANS(+) '
            + '         GROUP BY ASOID, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE, OBS_COB_ANU '
            + '      ) A, '
// Fin: SPP_201302_CAJ   : Anadir Anulados por FSC
            + '       APO201 B, TGE006 C, APO110 D'
            + ' WHERE A.ASOID   =B.ASOID(+) '
            + '   AND A.USUANULA=C.USERID(+) '
            + '   AND C.OFDESID =D.OFDESID(+) '
            + 'ORDER BY OFDESID,OFDESNOM,TIPO,FECANULA ';
      // Fin: DPP_201209_CAJ   : Anadir en Reporte de Anulados : Datos del Supervisor que ANULA

      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      Screen.Cursor := crDefault;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         xLabel01.Caption := 'REPORTE DE COMPROBANTES ANULADOS - A NIVEL NACIONAL';
         xLabel02.Caption := 'Del ' + DateTostr(DtpFecIni.Date) + ' Al ' + DateTostr(DtpFecFin.Date);
         RepoAnulados.Print;
         RepoAnulados.Cancel;
      End
      Else
         MessageDlg(' NO EXISTE INFORMACION PARA ESTE RANGO!!! ', mtInformation, [mbOk], 0);
      DM1.cdsQry.Close;
   end
   else
   begin
      // Inicio: DPP_201209_CAJ   : Anadir en Reporte de Anulados : Datos del Supervisor que ANULA
      xSQL:='select a.fectrans, a.usuario, a.ofdesid, D.OFDESNOM, a.tip_asign_id, '
           +  'F.tip_asign_des, a.monasign, a.fecanul, a.MOTANU, a.USUANUL, a.HREG, '
           +  '''Del '+DateToStr(DtpFecIni.Date)+ ' AND ' + DateToStr(DtpFecFin.Date)+ ''' Rango '
           +'from caja900 a, APO110 D, CAJ_TIPO_ASIGNACION F '
           +'WHERE TO_DATE(fectrans) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date))
           + ' and ' + QuotedStr(DateToStr(DtpFecFin.Date))
           + ' and anulado=''S'' '
           + ' and a.OFDESID=d.OFDESID(+) '
           + ' and a.tip_asign_id=f.tip_asign_id(+) '
           +'order by a.fectrans';
      // Fin: DPP_201209_CAJ   : Anadir en Reporte de Anulados : Datos del Supervisor que ANULA
      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(xSQL);
      DM1.cdsQry6.Open;

      Screen.Cursor := crDefault;
      If DM1.cdsQry6.RecordCount > 0 Then
      Begin
         ppdbAnu.DataSource:=DM1.dsQry6;
         pprAnu.Print; // DPP_201209_CAJ
         //ppd1.ShowModal;  // DPP_201209_CAJ  
         pprAnu.Cancel;
         ppdbAnu.DataSource:=nil;
      End
      Else
         MessageDlg(' NO EXISTE INFORMACION PARA ESTE RANGO!!! ', mtInformation, [mbOk], 0);
      DM1.cdsQry6.Close;
   end;
End;

Procedure TfComAnulados.BitExportaClick(Sender: TObject);
Var
   xSQL: String;
Begin
   Screen.Cursor := crHourGlass;

   if rgTipo.ItemIndex=0 then
   begin
   // Se agregó el nombre de cajero que generó la Solicitud
      xSQL := 'SELECT A.ASOID,A.USEID,A.ASOCODMOD,A.ASOAPENOM,ASODNI,TRANSNOPE,SUBSTR(OBSANULA,1,100) OBSANULA,TRANSMTO,REGISTROS, '
            + '       TIPO,FECANULA,USUANULA,C.OFDESID,D.OFDESNOM, A.USR_CREA '
            + '  FROM ( SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,TRANSNOPE,OBSANULA, '
            + '                SUM(TRANSMTO) TRANSMTO,COUNT(*) REGISTROS,''APORTES'' TIPO,TO_DATE(FECANULA) FECANULA, '
            + '                MAX(USUANULA) USUANULA, MAX(USUARIO) USR_CREA '
            + '           FROM APO313 '
            + '          WHERE TO_DATE(FECANULA) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '            AND FORPAGOID=''02'' '
            + '          GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,TRANSNOPE,OBSANULA,TO_DATE(FECANULA) '
            + '         UNION '
            + '         SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,DOCUMENTO,MOTANUL, SUM(MONTOSOL) MONTOSOL,COUNT(*) REGISTROS,''DESEMBOLSOS'' TIPO,'
            + '                TO_DATE(FECANUL) FECANULA, MAX(USRANUL) USUANULA, MAX(USUARIO) USR_CREA '
            + '           FROM DESEFE '
            + '          WHERE TO_DATE(FECANUL) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '            AND ANULADO=''S'' '
            + '            AND DOCUMENTO IS NOT NULL '
            + '          GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MOTANUL,TO_DATE(FECANUL) '
            + '         UNION '
            + '         SELECT ASOID,USEID,ASOCODMOD,ASOAPENOM,CREDOCPAG,CREMENANU,SUM(CREMTOCOB) CREMTOCOB,'
            + '                COUNT(*) REGISTROS,''CUOTAS'' TIPO,TO_DATE(FECANULA) FECANULA, '
            + '                MAX(USRANULA) USUANULA, MAX(USUARIO) USR_CREA '
            + '           FROM COB901 '
            + '          WHERE TO_DATE(FECANULA) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date)) + ' AND ' + QuotedStr(DateToStr(DtpFecFin.Date))
            + '            AND FORPAGID=''02'' '
            + '            AND CREESTID=''13'' '
            + '          GROUP BY ASOID,USEID,ASOCODMOD,ASOAPENOM,CREDOCPAG,CREMENANU,TO_DATE(FECANULA) '
// Inicio: SPP_201302_CAJ   : Anadir Anulados por FSC
            + '        UNION '
            + '        SELECT ASOID, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE, OBS_COB_ANU, SUM(IMP_COB_DEU) MONTOSOL, COUNT(*) TOTASO, ''FSC'' TIPO, to_date(MAX(FEC_HOR_ANU)), MAX(USU_ANU), MAX(USU_COB_DEU) '
            + '         from COB_FSC_PAGOS_AL_FSC A, CAJ_CON_APE_CIE B '
            + '         where FEC_CRE_COB_FSC>='+ QuotedStr(DateToStr(DtpFecIni.Date)) +' AND FEC_CRE_COB_FSC<='+ QuotedStr(DateToStr(DtpFecFin.Date))
            + '           AND FORPAGID=''02'' AND EST_COB_COD IN (''13'') '
            + '           AND A.USU_COB_DEU = B.USUARIO(+) AND A.FEC_COB_DEU=B.FECTRANS(+) '
            + '         GROUP BY ASOID, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE, OBS_COB_ANU '
            + '      ) A, '
// Fin: SPP_201302_CAJ  : Anadir Anulados por FSC
            + '        APO201 B,TGE006 C, APO110 D '
            + '  WHERE A.ASOID=B.ASOID(+) '
            + '     AND A.USUANULA=C.USERID(+) '
            + '     AND C.OFDESID=D.OFDESID(+) '
            + '   ORDER BY OFDESID,OFDESNOM,TIPO,FECANULA ';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      Screen.Cursor := crDefault;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         Try
            dtgData.DataSource := DM1.dsQry;
            DM1.HojaExcel('DETALLES_ANULADOS', DM1.dsQry, dtgData);
         Except
            On Ex: Exception Do
               Application.MessageBox(PChar(Ex.Message), 'ERROR', 16);
         End;
      End
      Else
         MessageDlg(' NO EXISTE INFORMACION PARA ESTE RANGO!!! ', mtInformation, [mbOk], 0);
      DM1.cdsQry.Close;
   end
   else
   begin
      xSQL:='select a.fectrans, a.usuario, a.ofdesid, D.OFDESNOM, a.tip_asign_id, '
         // Inicio: HPP_201112_CAJ
         +  'F.tip_asign_des, a.monasign, a.fecanul, a.MOTANU,'
         // Fin: HPP_201112_CAJ
         +  '''Del '+DateToStr(DtpFecIni.Date)+ ' AND ' + DateToStr(DtpFecFin.Date)+ ''' Rango '
         +'from caja900 a, APO110 D, CAJ_TIPO_ASIGNACION F '
         +'WHERE TO_DATE(fectrans) BETWEEN ' + QuotedStr(DateToStr(DtpFecIni.Date))
         + ' and ' + QuotedStr(DateToStr(DtpFecFin.Date))
         + ' and anulado=''S'' '
         + ' and a.OFDESID=d.OFDESID(+) '
         + ' and a.tip_asign_id=f.tip_asign_id(+) '
         +'order by a.fectrans';
      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(xSQL);
      DM1.cdsQry6.Open;

      Screen.Cursor := crDefault;
      If DM1.cdsQry6.RecordCount > 0 Then
      Begin
         Try
            dtgData.DataSource := DM1.dsQry6;
            DM1.HojaExcel('MONTOS_ASIGNADOS_ANULADOS', DM1.dsQry6, dtgData);
         Except
            On Ex: Exception Do
               Application.MessageBox(PChar(Ex.Message), 'ERROR', 16);
         End;
      End
      Else
         MessageDlg(' NO EXISTE INFORMACION PARA ESTE RANGO!!! ', mtInformation, [mbOk], 0);
      DM1.cdsQry6.Close;
   end;
End;

Procedure TfComAnulados.z2bbtnSalirClick(Sender: TObject);
Begin
   Close;
End;

End.


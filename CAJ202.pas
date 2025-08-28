unit CAJ202;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ202.pas
// Formulario              : FPlanillaCD
// Fecha de Creación       : 29/10/2021
// Autor                   : Hugo Noriega
// Objetivo                : Opción Compra de Deuda
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// CAJ_202103_HPC : 29/10/2021 - Opción Compra de Deuda
// CAJ_202104_HPC : Opción Compra de Deuda - Contabilidad
// HPC_202202_CAJ :  Cambios de agendamiento

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, DB, Wwdatsrc,
  DBClient, wwclient, wwdbdatetimepicker, ExtCtrls, Excel2000, ComObj,
  ppEndUsr, ppProd, ppClass, ppReport, ppComm, ppRelatv, ppDB, ppDBPipe,
  ppDBBDE, ppBands, ppPrnabl, ppCtrls, ppCache, ppParameter, ppVar,
  ppStrtch, ppMemo;

type
  TFPlanillaCD = class(TForm)
    dbgCabecera: TwwDBGrid;
    bbtnNuevo: TBitBtn;
    BitSalir: TBitBtn;
    cdsPlanillaCab: TwwClientDataSet;
    dsPlanillaCab: TwwDataSource;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    btnImprimir: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    DtpFecIni: TwwDBDateTimePicker;
    DtpFecFin: TwwDBDateTimePicker;
    cdsReporte: TwwClientDataSet;
    dsReporte: TwwDataSource;
    sdlgGuardaArchivo: TSaveDialog;
    BitExporta: TBitBtn;
    ppdbRep: TppBDEPipeline;
    ppdRep: TppDesigner;
    pprRep: TppReport;
    ppParameterList1: TppParameterList;
    gbConta: TGroupBox;
    bbtnContab: TBitBtn;
    btnAgendados: TBitBtn;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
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
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppLabel17: TppLabel;
    ppDBText12: TppDBText;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLine11: TppLine;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBText11: TppDBText;
    ppDBText10: TppDBText;
    ppDBText13: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppShape2: TppShape;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppDBCalc6: TppDBCalc;
    ppLabel28: TppLabel;
    ppDBCalc7: TppDBCalc;
    procedure FormActivate(Sender: TObject);
    procedure bbtnNuevoClick(Sender: TObject);
    procedure dbgCabeceraDblClick(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
    procedure bbtnContabClick(Sender: TObject);
    procedure btnAgendadosClick(Sender: TObject);
    procedure dbgCabeceraDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
  private
    { Private declarations }
    sLink : String;
  public
    { Public declarations }
    procedure MostrarDatos;
    Procedure GeneraExcel;

  end;

var
  FPlanillaCD: TFPlanillaCD;

implementation

uses CAJ203, CAJDM1, CAJ205, CAJ206;

{$R *.dfm}

procedure TFPlanillaCD.FormActivate(Sender: TObject);
begin
  DtpFecIni.Date := DM1.FechaSys;
  DtpFecFin.Date := DM1.FechaSys;
  DtpFecIni.MaxDate := DM1.FechaSys;
  DtpFecFin.MaxDate := DM1.FechaSys;
  sLink:='';
  sLink:=' ';
  MostrarDatos
end;

procedure TFPlanillaCD.MostrarDatos;
var
   xSQL : String;
begin
  cursor:= crHourGlass;
  xSQL:='SELECT A.NUMPLAN, A.FECPLAN, A.USUCRE, A.FECCRE, TMONID, MONTOT, ESTPLAN, '
       +       'A.FECACT, A.USUACT, B.DESESTDEU, C.DESBOV, A.CODBOV, '
       +       'CASE WHEN TRUNC(SYSDATE)-A.FECPLAN>2 and ESTPLAN<>''C'' THEN ''S'' ELSE ''N'' END ALERTA '
       +' FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB'+sLink+' A, '
       +'      DB2ADMIN.CAJ_COMPRA_DEUDA_ESTADO'+sLink+' B, '
       +'      DB2ADMIN.CAJ_BOVEDA_MAE C '
       +' WHERE A.ESTPLAN = B.CODESTDEU(+) '
       +'   AND A.CODBOV  = C.CODBOV(+) '
       +' ORDER BY NUMPLAN DESC';
  cdsPlanillaCab.Close;
  cdsPlanillaCab.DataRequest(xSQL);
  cdsPlanillaCab.Open;
  cursor:= crDefault;

  dbgCabecera.Selected.Clear;
  dbgCabecera.Selected.Add('NUMPLAN'   + #9 +  '8' + #9 + 'Planilla~Número');
  dbgCabecera.Selected.Add('FECPLAN'   + #9 + '12' + #9 + 'Fecha Planilla');
  dbgCabecera.Selected.Add('USUCRE'    + #9 + '14' + #9 + 'Usuario~Crea Planilla'); // periodo de boleta
  dbgCabecera.Selected.Add('MONTOT'    + #9 + '15' + #9 + 'Monto de ~Planilla S/'); // año
  dbgCabecera.Selected.Add('DESESTDEU' + #9 + '12' + #9 + 'Estado'); // Mes del Periodo
  dbgCabecera.Selected.Add('USUACT'    + #9 + '14' + #9 + 'Usuario~Actualiza'); // periodo de boleta
  dbgCabecera.Selected.Add('FECACT'    + #9 + '18' + #9 + 'Fecha~Actualiza'); // periodo de boleta
  dbgCabecera.Selected.Add('DESBOV'    + #9 + '16' + #9 + 'Bóveda'); // periodo de boleta

  dbgCabecera.ApplySelected;

  TNumericField(cdsPlanillaCab.fieldbyname('MONTOT')).DisplayFormat:='###,###.#0';

end;


procedure TFPlanillaCD.bbtnNuevoClick(Sender: TObject);
begin
   Try
      FPlanillaDet:= TFPlanillaDet.create(self);
      FPlanillaDet.sTipo:='N';
      FPlanillaDet.meFecha.Text:='';
      FPlanillaDet.Showmodal
   Finally
      FPlanillaDet.Free;
      MostrarDatos
   End;
end;


procedure TFPlanillaCD.dbgCabeceraDblClick(Sender: TObject);
var
  bmk : TBookMark;
begin
   Try
      FPlanillaDet:= TFPlanillaDet.create(self);
      FPlanillaDet.nPlanilla   :=cdsPlanillaCab.fieldbyname('NUMPLAN').AsInteger;
      FPlanillaDet.sTipo       :='E';
      FPlanillaDet.sEstado     :=cdsPlanillaCab.fieldbyname('ESTPLAN').AsString;
      FPlanillaDet.meFecha.Text:=cdsPlanillaCab.fieldbyname('FECPLAN').AsString;
      FPlanillaDet.nMonTot     :=cdsPlanillaCab.fieldbyname('MONTOT').AsFloat;
      FPlanillaDet.sBoveda     :=cdsPlanillaCab.fieldbyname('CODBOV').AsString;
      FPlanillaDet.Showmodal;
   Finally
      bmk:=cdsPlanillaCab.GetBookmark;
      MostrarDatos;
      cursor:= crHourGlass;
      cdsPlanillaCab.GotoBookmark(bmk);
      cdsPlanillaCab.FreeBookmark(bmk);
      FPlanillaDet.Free;
      cursor:= crDefault;
   End;
end;

procedure TFPlanillaCD.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFPlanillaCD.btnImprimirClick(Sender: TObject);
var
  xSQL : String;
  //nPlanilla : String;
begin
  If Trim(DtpFecIni.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha inicial...!', mtError, [mbOk], 0);
    DtpFecIni.SetFocus;
    Exit;
  End;
  If Trim(DtpFecFin.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha final...!', mtError, [mbOk], 0);
    DtpFecFin.SetFocus;
    Exit;
  End;
  //nPlanilla :='2';

  xSQL:=' SELECT '
       +  'D.FECPLAN, C.NUMPLAN, X.CODCOMDEU, X.CODLEADDET, X.ASOID, A.CREDID, X.MONCOMDEU, A.ASODNI, X.ASOAPENOM, X.CODESTDEU, '
       +  'X.CODCOMDEUDET, A.CODENT, ABRENTBAN, NROCREENT, X.TASAENTIDAD, X.TASADERRAMA, X.FLAGCOMPRA, '
       +  'X.DESESTDEU, C.FECHACITA, C.HORACITA, X.LUGARCITA, '
       +  '  C.NUMREG, C.MOTNOPAGCOD, N.MOTNOPAGDES, '
       +  '  C.MONPAG, NVL(C.PAGOENT,C.MONPAG) PAGOENT, C.PAGOEFE, '
       +  '  C.OBSERV, C.PAGADO, C.FECREG, C.USUREG, NUMCOM, '
       +  '  DB2ADMIN.SF_SIO_CONTACTO_CELULAR(X.ASOID) CELULAR, A.CREMTOGIR, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN 1 ELSE 0 END TOTALPAG, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN 0 ELSE 1 END TOTALNOP, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN FECCOM ELSE NULL END FECCOM, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN ''SI'' WHEN C.PAGADO=''N'' THEN ''NO'' ELSE '' '' END ESTADO_PAG, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN X.MONCOMDEU-(C.PAGOENT + C.PAGOEFE) WHEN C.PAGADO=''N'' THEN X.MONCOMDEU ELSE 0.00 END MONDIFE, '
       +  '  CASE WHEN NVL(ACEPTA_ESTADO,''S'')=''S'' THEN ''S'' ELSE ''N'' END ACEPTA_ESTADO, ACEPTA_FECHA, '
       +  '  ''DESDE ''||'+QuotedStr(DateToStr(DtpFecIni.Date))+ '||'' HASTA ''||'+QuotedStr(DateToStr(DtpFecFin.Date))+' RANGO '
       +  '  FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB'+sLink+' D, DB2ADMIN.CAJ_PLAN_COM_DEU_DET'+sLink+' C, db2admin.CAJ_MOTIVOS_NO_PAGO'+sLink+' N, '
       +  '         (SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
       +  '         B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
       +  '         B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, D.DESESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
       +  '         FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C, DB2ADMIN.SIO_COMPRA_DEUDA_ESTADO D '
       +  '         WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
       +  '         AND B.CODENT=C.CODENTBAN(+)   '
       +  '         AND B.CREDID IS NOT NULL AND A.CODESTDEU = D.CODESTDEU) X,  '
       +  '         DB2ADMIN.CRE301 A '
       +  'WHERE D.FECPLAN>='+QuotedStr(DateToStr(DtpFecIni.Date))
       +  ' AND D.FECPLAN<='+QuotedStr(DateToStr(DtpFecFin.Date))
       +  ' AND D.ESTPLAN=''C'' '
       +  ' AND D.NUMPLAN=C.NUMPLAN '
       +  ' AND C.CODCOMDEUDET=X.CODCOMDEUDET '
       +  ' AND C.MOTNOPAGCOD=N.MOTNOPAGCOD(+) '
       +  ' AND X.ASOID = A.ASOID '
       +  ' AND X.CREDID=A.CREDID '
       + 'order by C.NUMPLAN, C.NUMREG ';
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


Procedure TFPlanillaCD.GeneraExcel;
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
   xNomArchivo := 'REPORTE_' + xFecha;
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
      sheet.cells[i, 1] := 'OPERACIONES DE COMPRA DE DEUDA';
      inc(i);
      inc(i);
      sheet.cells[i, 1] :='Desde: '+DateToStr(DtpFecIni.Date)+' Hasta: '+DateToStr(DtpFecFin.Date);

      sheet.Columns[1].ColumnWidth := 35;    // NOMBRE
      sheet.Columns[2].ColumnWidth := 12;    // DOC
      sheet.Columns[3].ColumnWidth := 30;    // BANCO
      sheet.Columns[4].ColumnWidth := 15;    // CREDITO
      sheet.Columns[5].ColumnWidth := 16;    // MONTO

      sheet.Columns[6].ColumnWidth  := 10;
      sheet.Columns[7].ColumnWidth  := 15;
      sheet.Columns[8].ColumnWidth  := 15;
      sheet.Columns[9].ColumnWidth  := 15;
      sheet.Columns[10].ColumnWidth := 12;
      sheet.Columns[11].ColumnWidth := 12;
      sheet.Columns[12].ColumnWidth := 55;
      sheet.Columns[13].ColumnWidth := 80;

      sheet.Columns[2].HorizontalAlignment:= xlHAlignCenter; // Texto centrado
      sheet.Columns[6].HorizontalAlignment:= xlHAlignCenter; // Texto centrado
      sheet.Columns[11].HorizontalAlignment:= xlHAlignCenter; // Texto centrado

      // Primera Línea de Títulos del Detalle
      inc(i);
      inc(i);

      For xContador := 1 To 13 Do
      Begin
         sheet.cells[i, xContador].Interior.Color := clMoneyGreen;
         sheet.cells[i, xContador].Font.Bold := True;
         sheet.cells[i, xContador].Font.Name := 'Calibri';
         sheet.cells[i, xContador].Font.Size := 10;
      End;

      sheet.cells[i, 1] := 'NOMBRES Y APELLIDOS';
      sheet.cells[i, 2] := 'DNI';
      sheet.cells[i, 3] := 'INSTITUCIÓN FINANCIERA A ABONAR';
      sheet.cells[i, 4] := 'N° DE CRÉDITO';
      sheet.cells[i, 5] := 'MONTO A PAGAR';

      sheet.cells[i, 6] := 'PAGADO';
      sheet.cells[i, 7] := 'PAGO A ENTIDAD';
      sheet.cells[i, 8] := 'EFE. ENTREGADO';
      sheet.cells[i, 9] := 'DEV. BÓVEDA';
      sheet.cells[i,10] := 'N° VOUCHER';
      sheet.cells[i,11] := 'FECHA PAGO';
      sheet.cells[i,12] := 'MOTIVO NO PAGO';
      sheet.cells[i,13] := 'OBSERVACIONES';

      nPagado  :=0;
      nNoPagado:=0;
      cdsReporte.First;
      While Not cdsReporte.Eof Do
      Begin
         inc(i);

         sheet.cells[i, 1] := chr(39) + cdsReporte.FieldbyName('ASOAPENOM').AsString;
         sheet.cells[i, 2] := chr(39) + cdsReporte.FieldbyName('ASODNI').AsString;
         sheet.cells[i, 3] := cdsReporte.FieldbyName('ABRENTBAN').AsString;
         sheet.cells[i, 4] := chr(39) +cdsReporte.FieldbyName('NROCREENT').AsString;
         sheet.cells[i, 5] := floattostrf(cdsReporte.FieldbyName('MONCOMDEU').AsFloat, ffNumber, 15, 2);

         sheet.cells[i, 6] := cdsReporte.FieldbyName('ESTADO_PAG').AsString;
         if cdsReporte.FieldbyName('ESTADO_PAG').AsString='SI' then
         begin
            sheet.cells[i, 7] := floattostrf(cdsReporte.FieldbyName('PAGOENT').AsFloat,  ffNumber, 15, 2);
            sheet.cells[i, 8] := floattostrf(cdsReporte.FieldbyName('PAGOEFE').AsFloat, ffNumber, 15, 2);
            sheet.cells[i, 9] := floattostrf(cdsReporte.FieldbyName('MONDIFE').AsFloat, ffNumber, 15, 2);
            sheet.cells[i,10] := chr(39) +cdsReporte.FieldbyName('NUMCOM').AsString;
            sheet.cells[i,11] := chr(39) +cdsReporte.FieldbyName('FECCOM').AsString;
            inc(nPagado);                         
         end
         else
         begin
            sheet.cells[i, 9] := floattostrf(cdsReporte.FieldbyName('MONDIFE').AsFloat, ffNumber, 15, 2);
            sheet.cells[i,12] := cdsReporte.FieldbyName('MOTNOPAGDES').AsString;
            Inc(nNoPagado);
         end;
         sheet.cells[i,13] := cdsReporte.FieldbyName('OBSERV').AsString;

         cdsReporte.Next;
      End;
      inc(i);
      inc(i);
      //sheet.cells[i, 7] := 'S/'+floattostrf(nTOTAL, ffNumber, 15, 2);
      sheet.cells[i, 5] := 'No Pagados '+floattostrf(nNoPagado, ffNumber, 10, 0);
      sheet.cells[i, 7] := 'Pagados '+floattostrf(nPagado, ffNumber, 15, 0);
      inc(i);

      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');
   End;
End;

procedure TFPlanillaCD.BitExportaClick(Sender: TObject);
var
  xSQL : String;
  //nPlanilla : String;
begin
  If Trim(DtpFecIni.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha inicial...!', mtError, [mbOk], 0);
    DtpFecIni.SetFocus;
    Exit;
  End;
  If Trim(DtpFecFin.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha final...!', mtError, [mbOk], 0);
    DtpFecFin.SetFocus;
    Exit;
  End;
  //nPlanilla :='2';
  xSQL:='SELECT D.FECPLAN, C.NUMPLAN, X.CODCOMDEU, CODLEADDET, X.ASOID, A.CREDID, X.MONCOMDEU, A.ASODNI, X.ASOAPENOM, X.CODESTDEU, X.FECREG, '
       +  'X.CODCOMDEUDET, X.CODCOMDEU, A.CODENT, ABRENTBAN, NROCREENT, TASAENTIDAD, TASADERRAMA, FLAGCOMPRA, '
       +  'X.DESESTDEU, X.FECHACITA, X.HORACITA, X.LUGARCITA, '
       +  '  C.NUMREG, C.MOTNOPAGCOD, N.MOTNOPAGDES, '
       +  '  C.MONPAG, C.OBSERV, C.PAGADO, NVL(C.PAGOENT,C.MONPAG) PAGOENT, C.PAGOEFE, '
       +  '  C.FECREG, C.USUREG, NUMCOM, FECCOM, '
       +  '  SF_SIO_CONTACTO_CELULAR(X.ASOID) CELULAR, A.CREMTOGIR, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN ''SI'' WHEN C.PAGADO=''N'' THEN ''NO'' ELSE '' '' END ESTADO_PAG, '
       +  '  CASE WHEN C.PAGADO=''S'' THEN X.MONCOMDEU-(C.PAGOENT + C.PAGOEFE) WHEN C.PAGADO=''N'' THEN X.MONCOMDEU ELSE 0.00 END MONDIFE, '
       +  '  CASE WHEN NVL(ACEPTA_ESTADO,''S'')=''S'' THEN ''S'' ELSE ''N'' END ACEPTA_ESTADO, ACEPTA_FECHA '
       +  '  FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB D, DB2ADMIN.CAJ_PLAN_COM_DEU_DET C, db2admin.CAJ_MOTIVOS_NO_PAGO N, '
       +  '         (SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, C.ABRENTBAN, B.FECHACITA, '
       +  '         B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, C.NOMENTBAN, B.CODENTREC, C.CODENTBAN, '
       +  '         B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, D.DESESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
       +  '         FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B, DB2ADMIN.CRE_ENT_BAN_CER C, DB2ADMIN.SIO_COMPRA_DEUDA_ESTADO D '
       +  '         WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S''  '
       +  '         AND B.CODENT=C.CODENTBAN(+)   '
       +  '         AND B.CREDID IS NOT NULL AND A.CODESTDEU = D.CODESTDEU) X,  '
       +  '         DB2ADMIN.CRE301 A '
       +  'WHERE D.FECPLAN>='+QuotedStr(DateToStr(DtpFecIni.Date))
       +  '  AND D.FECPLAN<='+QuotedStr(DateToStr(DtpFecFin.Date))
       +  '  AND D.ESTPLAN=''C'' '
       +  ' AND D.NUMPLAN=C.NUMPLAN '
       +  ' AND C.MOTNOPAGCOD=N.MOTNOPAGCOD(+) '
       +  ' AND C.CODCOMDEUDET = X.CODCOMDEUDET '
       +  ' AND X.ASOID = A.ASOID '
       +  ' AND X.CREDID = A.CREDID '
       + 'order by NUMPLAN, NUMREG';
  cdsReporte.Close;
  cdsReporte.DataRequest(xSQL);
  cdsReporte.Open;

  If cdsReporte.RecordCount = 0 Then
  Begin
     MessageDlg('No existe información para el reporte, Verifique...!', mtError,[mbOk],0);
     Exit;
  End;
  
  GeneraExcel
end;

procedure TFPlanillaCD.bbtnContabClick(Sender: TObject);
begin
   Try
      FCntCompraDeu:= TFCntCompraDeu.create(self);
      FCntCompraDeu.Showmodal;
   Finally
      FCntCompraDeu.Free;
   End;
end;

procedure TFPlanillaCD.btnAgendadosClick(Sender: TObject);
begin
   Try
      FCambioAgendados:= TFCambioAgendados.create(self);

      FCambioAgendados.MostrarDatos;
      
      if FCambioAgendados.cdsAgendados.RecordCount<=0 then
      begin
         ShowMessage('No existen cambios de agendamiento');
         Exit;
      end;

      FCambioAgendados.Showmodal
   Finally
      FCambioAgendados.Free;
   End;
end;

procedure TFPlanillaCD.dbgCabeceraDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
  if cdsPlanillaCab.FieldByName('ALERTA').AsString='S' Then
  begin
        dbgCabecera.Canvas.Font.Color := clRed;
        dbgCabecera.DefaultDrawDataCell(rect,Field,State);
  end;
end;

End.

UNIT CAJ401c;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401c.pas
// Formulario              : fConcDes
// Fecha de Creación       : 01/01/2011
// Autor                   : Hugo Noriega
// Objetivo                : Concilización de caja
////////////////////////////////////////////////////////////////////////
// Actualizaciones      :
// HPP_200902_CAJ
// HPP_200903_CAJ
// HPP_200904_CAJ
// HPP_200912_CAJ    llenar monto asignado al abrir caja
// HPP_200913_CAJ    Memorándum 054-2009-DM-CB   -   SAR-2009-1014   -   DAD-JD-2009-0179
// HPP_201101_CAJ    Control de Cierre.
// HPC_201101_CAJ    VARIABLE DEL IMPORTE DEVUELTO AL FSC
// HPP_201103_CAJ    LA SUMATORIA DEL PAGO DE DEVOLUCION AL FSC (MONDEVFSC)
// HPP_201108_CAJ    Devoluciones de excesos
// HPC_201111_CAJ    21/09/2011 -  Al anular monto asignado, que se registre el motivo
// HPP_201112_CAJ    : Se realiza el pase a producción a partir del pase HPC_201111_CAJ
// HPC_201113_CAJ    : 26/09/2011 -  Cambio en el formato de Impresión en Conciliación de Caja
// HPP_201113_CAJ    : Se realiza el pase a producción a partir del pase HPC_201113_CAJ
// HPC_201117_CAJ    : SAR-2011000538  O.AT:2011000755   26/12/2012     Ingreso de Sobrante y Faltante Físico
// DPP_201201_CAJ    : Se realiza el pase a producción a partir del pase HPC_201117_CAJ
// HPC_201202_CAJ    : Regulariza Cierre Extraordinario con importe por sobrante, faltante o dev.bóveda
// DPP_201204_CAJ    : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201209_CAJ    : Añadir el Usuario que anula el Monto asignado
// DPP_201209_CAJ    : El pase se realiza a partir del pase HPC_201209_CAJ
// HPC_201210_CAJ    : 18/09/2012 : Imprimir Control de Apertura y Cierres
//                   : 18/09/2012 : Solo Nivel 3 puede registrar faltante fisico
// DPP_201210_CAJ    : Se realiza el pase a producción a partir del HPC_201210_CAJ
// HPC_201303_CAJ    : Se controla depositos en cuenta por beneficios
// SPP_201303_CAJ    : Se realiza el pase a producción a partir del HPC_201303_CAJ
// HPC_201402_CAJ    : Se controla el cierre de caja oasis antes del cierre de caja front.
// SPP_201402_CAJ    : Se realiza el pase a producción a partir del HPC_201402_CAJ.
// HPC_201405_CAJ    : Se agregó un criterio adicional para evitar la duplicidad en la suma de desembolsos. 
// SPP_201403_CAJ    : Cambios de acuerdo a los documentos HPC_201404 y HPC_201405.
// HPC_201406_CAJ    : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
// SPP_201404_CAJ    : Se realiza el pase a producción a partir del pase HPC_201406_CAJ
// HPC_201703_CAJ    : Agregar nuevo concepto de egreso en proceso de conciliación de caja y
//                     reporte de Liquidación de cierre de caja.
// HPC_201902_CAJ    : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
// CAJ_202201_HPC      ejoras en el modulo de Caja
// CAJ_202301_HPC    : Adicion de Comisión y redondeo en la conciliación
// HPC_202504_CAJ    : Retirar el registro obligatorio del saldo mayor a cero al momento de apertura de caja
INTERFACE

USES
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Grids,
   Wwdbigrd, Wwdbgrid, fcButton, fcImgBtn, fcShapeBtn, Mask, wwdbedit, ppDB,
   ppDBPipe, ppBands, ppVar, ppCtrls, ppStrtch, ppMemo, ppPrnabl, ppClass,
   ppCache, ppComm, ppRelatv, ppProd, ppReport, DB, DBClient, wwclient, StrUtils,
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   wwdblook, ppEndUsr, ppSubRpt, ppParameter;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

TYPE
   TfConcDes = CLASS(TForm)
      cdsValor: TwwClientDataSet;
      dsValor: TDataSource;
      ppRepLiq: TppReport;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      dbp1: TppDBPipeline;
      dsEgresos: TDataSource;
      cdsEgresos: TClientDataSet;
      dsIngresos: TDataSource;
      cdsIngresos: TClientDataSet;
      grbConciliacion: TGroupBox;
      lblUsr: TLabel;
      lblTit: TLabel;
      Z1bbtnRep01: TSpeedButton;
      pnlAsig: TPanel;
      dbeMtoOto: TwwDBEdit;
      z2bbtnCancelar: TfcShapeBtn;
      BitGrabar: TfcShapeBtn;
      dtgDetAsig: TwwDBGrid;
      Panel5: TPanel;
      dpkFecOpe: TwwDBDateTimePicker;
      Panel1: TPanel;
      dtgValor: TwwDBGrid;
      pIngMonto: TPanel;
      Shape1: TShape;
      dbeValor: TwwDBEdit;
      bitValor: TfcShapeBtn;
      Panel2: TPanel;
      Shape3: TShape;
      Shape2: TShape;
      dtgIng: TwwDBGrid;
      dtgEgr: TwwDBGrid;
      BitPrint: TBitBtn;
      BitSalir: TBitBtn;
      bitGraCie: TfcShapeBtn;
      DBLkOfiDes: TwwDBLookupCombo;
      pnlOfiDes: TPanel;
      EdtOfiDes: TEdit;
      DBLUsuarios: TwwDBLookupCombo;
      BitCerrarCajas: TfcShapeBtn;
      dbeDevBov: TwwDBEdit;
      DBLCTipoAsignacion: TwwDBLookupCombo;
      edTipoAsignacion: TEdit;
      bbtnSobranteFis: TBitBtn;
      bbtnFaltanteFis: TBitBtn;
      bbtnSaleMonedeo: TBitBtn;
    ppd1: TppDesigner;
    ppdDet01: TppDBPipeline;
    ppdDet02: TppDBPipeline;
    ppParameterList1: TppParameterList;
    ppdRem: TppDBPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    pMemo01: TppMemo;
    pMemo02: TppMemo;
    ppLabel4: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppCajero: TppLabel;
    ppFecha: TppLabel;
    ppOficina: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppDetailBand2: TppDetailBand;
    ppDBText2: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppSubReport3: TppSubReport;
    ppChildReport3: TppChildReport;
    ppTitleBand3: TppTitleBand;
    ppDetailBand4: TppDetailBand;
    ppDBText1: TppDBText;
    ppLabel5: TppLabel;
    ppSummaryBand4: TppSummaryBand;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppShape2: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppDetailBand3: TppDetailBand;
    ppDBText4: TppDBText;
    ppLine1: TppLine;
    ppLine4: TppLine;
    ppSummaryBand3: TppSummaryBand;
    ppLabel6: TppLabel;
    ppFirma01: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLine5: TppLine;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand2: TppSummaryBand;
    ppPageStyle1: TppPageStyle;
//INICIO CAJ_202201_HPC
    btnapecajext: TBitBtn;
//FIN CAJ_202201_HPC
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      PROCEDURE BitSalirClick(Sender: TObject);
      PROCEDURE Z1bbtnRep01Click(Sender: TObject);
      PROCEDURE dbeMtoOtoExit(Sender: TObject);
      PROCEDURE dbeMtoOtoKeyPress(Sender: TObject; VAR Key: Char);
      PROCEDURE dbeDevApoKeyPress(Sender: TObject; VAR Key: Char);
      PROCEDURE bitGraCieClick(Sender: TObject);
      PROCEDURE BitPrintClick(Sender: TObject);
      PROCEDURE z2bbtnCancelarClick(Sender: TObject);
      PROCEDURE FormActivate(Sender: TObject);
      PROCEDURE FormKeyPress(Sender: TObject; VAR Key: Char);
      PROCEDURE bitValorClick(Sender: TObject);
      PROCEDURE dbeValorKeyPress(Sender: TObject; VAR Key: Char);
      PROCEDURE dbeValorExit(Sender: TObject);
      PROCEDURE BitGrabarClick(Sender: TObject);
      PROCEDURE dtgDetAsigDrawDataCell(Sender: TObject; CONST Rect: TRect;
         Field: TField; State: TGridDrawState);
      PROCEDURE DBLkOfiDesChange(Sender: TObject);
      PROCEDURE EdtOfiDesChange(Sender: TObject);
      PROCEDURE FormClose(Sender: TObject; VAR Action: TCloseAction);
//INICIO CAJ_202201_HPC
      PROCEDURE BitcerrarcajasClick(Sender: TObject);
//FIN CAJ_202201_HPC
      PROCEDURE dpkFecOpeChange(Sender: TObject);
      PROCEDURE dtgValorDblClick(Sender: TObject);
      procedure DBLCTipoAsignacionChange(Sender: TObject);
      procedure bbtnSobranteFisClick(Sender: TObject);
      procedure bbtnFaltanteFisClick(Sender: TObject);
      procedure bbtnSaleMonedeoClick(Sender: TObject);
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      procedure dtgEgrDblClick(Sender: TObject);
//INICIO CAJ_202201_HPC
   // botón para apertura extraordinaria de caja
    procedure btnapecajextClick(Sender: TObject);
//Inicio CAJ_202301_HPC
    procedure dpkFecOpeExit(Sender: TObject);
//Fin CAJ_202301_HPC
//FIN CAJ_202201_HPC
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

   Private
      { Private declarations }
      xIMtoAsignado_BOV,xIMtoAsignado_REM, xIMtoCuo, xIMtoApo, xIMtoSer, xIMtoSerDol: Currency;
      xImpDevFSC:Currency;
      xDepositos, xDeposiRem: Currency;
      //Inicio HPC_201703_CAJ: nuevo concepto de egreso
      xDeposiBNGesFon: Currency;
      //Fin HPC_201703_CAJ

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      xRedondeoCuotas: Currency;
      nOrden01, nOrden02 : Integer;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
//Inicio CAJ_202301_HPC
      xRedondeoDeposito, xComisionDeposito:Currency;
//Fin CAJ_202301_HPC
      
      xDevBoveda, xISF, xEFF : Currency;
      xEMtoDepCta, xEMtoDesem, xEMtoDev, xEDevApo, xEMonMovi,xEDevExcFSC: Currency;
      xUser: STRING;
      xPuedeActivarBotonGrabar: boolean;
      PROCEDURE crgGrid(xSQL: STRING);
      PROCEDURE crgDenom;
      PROCEDURE mstDenom;
      PROCEDURE crgIngDenom;
      FUNCTION ValidaCierre: Boolean;
      PROCEDURE CargarCajeros();
      Procedure ActGrids;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      procedure Detalle_inserta01(sLinea : string );
      procedure Detalle_inserta02(sLinea : string );
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

   Public
      { Public declarations }
      FUNCTION crgValor(xCampo, xTabla, xWhere: STRING): Currency;
      FUNCTION MonDeposito(xFecOpe, xUser: STRING): Currency;
   END;

VAR
   fConcDes: TfConcDes;

IMPLEMENTATION

USES CAJDM1,
     CAJ201e,
     CAJ630,
//INICIO CAJ_202201_HPC
     // se añade unidad CAJA401c1
     CAJ310, CAJ401f, Math, CAJA401c1;
//FIN CAJ_202201_HPC

{$R *.dfm}

(******************************************************************************)

PROCEDURE TfConcDes.BitSalirClick(Sender: TObject);
BEGIN
   Close;
END;

(******************************************************************************)

PROCEDURE TfConcDes.crgDenom;
VAR
   xSQL: STRING;
BEGIN
   cdsValor.Close;
   cdsValor.Open;
   cdsValor.EmptyDataSet;
   DM1.cdsAsoX.Close;
   DM1.cdsAsoX.DataRequest('SELECT * FROM CAJA903 ORDER BY ORDEN');
   DM1.cdsAsoX.Open;
   DM1.cdsAsoX.First;
   WHILE NOT DM1.cdsAsoX.Eof DO
   BEGIN
      cdsValor.Append;
      cdsValor.FieldByName('cdsValor').AsFloat := DM1.cdsAsoX.FieldByName('DENOM').AsFloat;
      cdsValor.FieldByName('cdsCantidad').AsFloat := 0;
      cdsValor.FieldByName('cdsMonto').AsFloat := 0;
      DM1.cdsAsoX.Next;
   END;
   TNumericField(cdsValor.FieldByName('cdsValor')).DisplayFormat := '##0.#0';
   TNumericField(cdsValor.FieldByName('cdsCantidad')).DisplayFormat := '##0.#0';
   TNumericField(cdsValor.FieldByName('cdsMonto')).DisplayFormat := '###,###,##0.#0';
   dtgValor.ColumnByName('cdsCantidad').FooterValue := 'Total';
   dtgValor.ColumnByName('cdsMonto').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   xSQL := 'SELECT * '
      + '  FROM CAJA901 '
      + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
      + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
      + ' ORDER BY DENOMVAL DESC';

   DM1.cdsListaCred.Close;
   DM1.cdsListaCred.DataRequest(xSQL);
   DM1.cdsListaCred.Open;
   IF DM1.cdsListaCred.RecordCount > 0 THEN
   BEGIN
      DM1.cdsListaCred.First;
      WHILE NOT DM1.cdsListaCred.Eof DO
      BEGIN
         IF cdsValor.Locate('cdsValor', VarArrayof([DM1.cdsListaCred.FieldByName('DENOMVAL').value]), []) THEN
         BEGIN
            cdsValor.Edit;
            cdsValor.FieldByName('cdsCantidad').Value := DM1.cdsListaCred.FieldByName('DENOMCAN').AsFloat;
            cdsValor.FieldByName('cdsMonto').Value := DM1.cdsListaCred.FieldByName('DENOMACU').AsFloat;
            cdsValor.Post;
         END;
         DM1.cdsListaCred.Next;
      END;
   END;
   mstDenom;

END;

(******************************************************************************)

PROCEDURE TfConcDes.crgGrid(xSQL: STRING);
VAR
   xMonAsign: Currency;
BEGIN

   xMonAsign := 0;

   DM1.cdsCEdu.Close;
   DM1.cdsCEdu.DataRequest(xSQL);
   DM1.cdsCEdu.Open;
   TNumericField(DM1.cdsCEdu.fieldbyname('MONASIGN')).DisplayFormat := '###,###,##0.#0';
   DM1.cdsCEdu.First;
   WHILE NOT DM1.cdsCEdu.Eof DO
   BEGIN
      IF DM1.cdsCEdu.fieldbyname('ANULADO').AsString <> 'S' THEN
         xMonAsign := xMonAsign + DM1.cdsCEdu.fieldbyname('MONASIGN').AsCurrency;
      DM1.cdsCEdu.Next;
   END;

   dtgDetAsig.Selected.Clear;
   dtgDetAsig.Selected.Add('FECTRANS'#9'10'#9'FECHA~TRANS');
   dtgDetAsig.Selected.Add('MONASIGN'#9'10'#9'MONTO~ASIGNADO');
   dtgDetAsig.Selected.Add('TIP_ASIGN_ID'#9'10'#9'TIPO~ASIGNACION');
   dtgDetAsig.Selected.Add('FECANUL'#9'10'#9'FECHA~ANULACION');
   dtgDetAsig.Selected.Add('ANULADO'#9'10'#9'ANULADO');
   dtgDetAsig.Selected.Add('OFDESID'#9'10'#9'OFIDES');
   dtgDetAsig.Selected.Add('USUANUL'#9'12'#9'USU.ANULA');
   dtgDetAsig.ApplySelected;

   dtgDetAsig.ColumnByName('HREG').FooterValue := 'Total';
   dtgDetAsig.ColumnByName('MONASIGN').FooterValue := FloatToStrF(xMonAsign, ffNumber, 20, 2);

   dtgDetAsig.RefreshDisplay;
END;
(******************************************************************************)

FUNCTION TfConcDes.crgValor(xCampo, xTabla, xWhere: STRING): Currency;
VAR
   xSql: STRING;
BEGIN
   xSql := 'SELECT SUM(' + xCampo + ') TOTAL FROM ' + xTabla + ' WHERE ' + xWhere;
   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest(xSql);
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount > 0 THEN
      Result := DM1.cdsConsulta.FieldByName('TOTAL').AsCurrency
   ELSE
      Result := 0;
   DM1.cdsConsulta.Close;
END;
(******************************************************************************)

PROCEDURE TfConcDes.mstDenom;
VAR
   xTotal: Currency;
BEGIN
   xTotal := 0;
   cdsValor.First;
   WHILE NOT cdsValor.Eof DO
   BEGIN
      xTotal := xTotal + cdsValor.FieldByName('cdsMonto').AsFloat;
      cdsValor.Next;
   END;
   dtgValor.ColumnByName('cdsCantidad').FooterValue := 'Total';
   dtgValor.ColumnByName('cdsMonto').FooterValue := FloatToStrF(xTotal, ffNumber, 20, 2);

END;
(******************************************************************************)

FUNCTION TfConcDes.ValidaCierre: Boolean;
VAR
   xSQL: STRING;
   xCtrUno, xCtrDos: Integer;
BEGIN
   Result := False;
   //MMUCHA - INICIO
   {
   xSQL := 'SELECT ASOID '
         + '  FROM EVAL_RES_CAB '
         + ' WHERE FECEVAL=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND IDRESEVAL IN (''0'',''1'') '
         + '   AND OFDESID=' + QuotedStr(DM1.xOfiDes)
         + '   AND CREDID IS NULL ';
   xCtrUno := 0;
   IF DM1.CountReg(xSQL) > 0 THEN xCtrUno := 1;
   }
   //MMUCHA - FIN

   xCtrUno := 0;
   xSQL := 'SELECT ASOID '
         + '  FROM CRE301 '
         + ' WHERE CREFOTORG=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND TIPDESEID=''04'' '
         + '   AND OFDESID=' + QuotedStr(DM1.xOfiDes)
         + '   AND CREESTID NOT IN (''04'',''13'') '
         + '   AND CAJAUSU IS NULL ';
   xCtrDos := 0;
   
   IF DM1.CountReg(xSQL) > 0 THEN xCtrDos := 1;
   Result := (xCtrUno + xCtrDos > 0);
END;
(******************************************************************************)

PROCEDURE TfConcDes.Z1bbtnRep01Click(Sender: TObject);
BEGIN
   ActGrids;
   bbtnSobranteFis.Enabled:=True;
   bbtnFaltanteFis.Enabled:=True;
   Screen.Cursor := crDefault;
END;

(******************************************************************************)

PROCEDURE TfConcDes.dbeMtoOtoExit(Sender: TObject);
BEGIN
   IF trim(dbeMtoOto.Text) = '' THEN exit;
   dbeMtoOto.Text := DM1.FormatoNumeros(dbeMtoOto.Text)
END;

(******************************************************************************)

PROCEDURE TfConcDes.dbeMtoOtoKeyPress(Sender: TObject; VAR Key: Char);
BEGIN
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;
   IF Key = #13 THEN
      BitGrabar.SetFocus;
END;

(******************************************************************************)

PROCEDURE TfConcDes.dtgValorDblClick(Sender: TObject);
VAR
   xSQL: STRING;
BEGIN

   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest('SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount > 0 THEN
   BEGIN
      Exit;
   END;

   IF DM1.NivelUsuario(DM1.wUsuario) <> 3 THEN
   BEGIN
      xSQL := 'SELECT CREFOTORG,TIPDESEID,FLGCAJA '
         + '  FROM CRE301 '
         + ' WHERE CREFOTORG=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND OFDESID=' + QuotedStr(DM1.xOfiDes)
         + '   AND CREESTID<>''13'' '
         + '   AND TIPDESEID=''04'' '
         + '   AND FLGCAJA=''E'' ';
      IF DM1.CountReg(xSQL) > 0 THEN
      BEGIN
         MessageDlg(' EXISTEN DESEMBOLSOS EN CAJA NO COFIRMADOS PARA ESTA FECHA !!!', mtError, [mbOk], 0);
         Exit;
      END;
      xSQL := 'SELECT FECTRANS,USUARIO,ESTADO '
         + '  FROM CAJ_AUT_CIE '
         + ' WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND USUARIO=' + QuotedStr(DM1.wUsuario)
         + '   AND OFDESID=' + QuotedStr(DM1.xOfiDes)
      + '   AND ESTADO=''0'' ';
      IF DM1.CountReg(xSQL) > 0 THEN
      ELSE
      BEGIN
         IF ValidaCierre THEN
         BEGIN
            MessageDlg('EXISTE SOLICITUDES/CREDITOS EN PROCESO DE APROBACION/DESEMBOLSO !!!', mtError, [mbOk], 0);
            Exit;
         END;
      END;
   END;

   pIngMonto.Visible := True;
   dbeValor.Text := cdsValor.FieldByName('cdsMonto').AsString;
   dbeValor.SetFocus;

END;

PROCEDURE TfConcDes.dbeDevApoKeyPress(Sender: TObject; VAR Key: Char);
BEGIN
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;
END;

PROCEDURE TfConcDes.bitGraCieClick(Sender: TObject);
VAR
   xSQL, xTexto, xMontoMaximo,xSql3: STRING;
   Boton: Integer;
   nSaldoFin, nMonMaxCie : Double;
   nSaldoMaximo:  Double; //MMUCHA
BEGIN

  //MMUCHA - INICIO
  if ((Length(dbeDevBov.Text)<=0)OR (DM1.Valores(dbeDevBov.Text)<0))then
  begin
       MessageDlg('Procesar antes de registrar la Devolución a Boveda', mtError, [mbOk], 0);
       Exit;
   end;
  //xSql3:='SELECT VALNUM1 FROM DB2ADMIN.CRE_TABLA_PARAMETRO WHERE CODTAB=''CAJA'' AND CODDET=''1'' ';
  xSql3:='SELECT MONTOMAX VALNUM1 FROM TGE105_MNT_MAX_OFI WHERE OFDESID=' + QuotedStr(Trim(DM1.xOfiDes)) + ' ';
  DM1.cdsQry6.Close;
  DM1.cdsQry6.DataRequest(xSql3);
  DM1.cdsQry6.Open;
  nSaldoMaximo:=DM1.cdsQry6.FieldByName('VALNUM1').AsFloat;
  if (DM1.Valores(dbeDevBov.Text) > nSaldoMaximo) then
     begin
       MessageDlg(' Monto ingresado, supera al Saldo Máximo para Cierre de Caja', mtError, [mbOk], 0);
       Exit;
     end;
  DM1.cdsQry6.Close;
  //MMUCHA - FIN

   xSQL := 'SELECT CREFOTORG,TIPDESEID,FLGCAJA '
         + '  FROM CRE301 '
         + ' WHERE CREFOTORG = ' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND OFDESID   = ' + QuotedStr(DBLkOfiDes.Text)
         + '   AND CREESTID  <> ''13'' '
         + '   AND TIPDESEID = ''04'' '
         + '   AND FLGCAJA   = ''E'' '
         + '   AND CAJAUSU   = ' + QuotedStr(DM1.wUsuario);
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg(' EXISTEN DESEMBOLSOS EN CAJA NO COFIRMADOS PARA ESTA FECHA !!!', mtError, [mbOk], 0);
      exit;
   END;

   xSQL := 'SELECT FECTRANS,USUARIO,ESTADO '
         + '  FROM CAJ_AUT_CIE '
         + ' WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND USUARIO=' + QuotedStr(DM1.wUsuario)
         + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
         + '   AND ESTADO=''0'' ';
   IF DM1.CountReg(xSQL) > 0 THEN
   ELSE
   BEGIN
      IF ValidaCierre THEN
      BEGIN
         MessageDlg('EXISTE SOLICITUDES/CREDITOS EN PROCESO DE APROBACION/DESEMBOLSO !!!', mtError, [mbOk], 0);
         Exit;
      END;
   END;             

   // Inicio: SPP_201402_CAJ

      xSQL:='SELECT FECOPE, USUCAJ, ESTADO, ESTCONTA '
         +' FROM CAJ_LOG_ING  WHERE CIAID=''02'' '
         +' AND FECOPE=' + QuotedStr(DateToStr(DM1.FechaSys))
         +' AND USUCAJ=' + QuotedStr(DM1.wUsuario)
         +' AND ESTADO=''I'' ';
      IF DM1.CountReg(xSQL) > 0 THEN
         BEGIN
             xSQL:='SELECT FECOPE, USUCAJ, ESTADO, ESTCONTA '
                   +' FROM CAJ_LOG_ING  WHERE CIAID=''02'' '
                   +' AND FECOPE=' + QuotedStr(DateToStr(DM1.FechaSys))
                   +' AND USUCAJ=' + QuotedStr(DM1.wUsuario)
                   +' AND ESTADO=''C'' '
                   +' AND ESTCONTA=''S'' ';
             IF DM1.CountReg(xSQL) = 0 THEN
                BEGIN
                   MessageDlg(' CAJA OASIS NO FUE CERRADA, VERIFIQUE... !!!', mtError, [mbOk], 0);
                   Exit;
                END;
         END;
   // Fin: SPP_201402_CAJ


   IF DM1.Valores(dbeDevBov.Text) > 0 THEN
   BEGIN
      IF DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) = 0 THEN
      BEGIN
         MessageDlg('Falta Ingresar Balancin De Devolución a Boveda ..!', mtError, [mbOk], 0);
         Exit;
      END;
   END;

   // Inicio: HPC_202504_CAJ
   // Se retira el registro obligatorio del saldo mayor a cero al momento de apertura de caja
   // IF DM1.Valores(dtgDetAsig.ColumnByName('MONASIGN').FooterValue) = 0 THEN
   // BEGIN
   //    MessageDlg('Falta Ingresar El Monto Asignado ..!', mtError, [mbOk], 0);
   //    Exit;
   // END;
   // Fin: HPC_202504_CAJ

   xSQL:='select TIP_TRAN, IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE (TIP_TRAN=''ISF'' or TIP_TRAN=''EFF'') '
        +'  AND USUARIO=' + QuotedStr(DM1.wUsuario)
        +'  AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        +'  AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S'' '
        +'  and NVL(ANULADO,''N'')<>''S'' '
        +'  and NVL(IMPORTE,0)>0 ';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   if DM1.cdsQry6.RecordCount=2 then
   begin
      ShowMessage('No puede haber registrado un Sobrante y un Faltante al mismo tiempo, '+chr(13)
                 +'    se borrarán ambos registros para que regularice correctamente    ');
      xSQL := 'delete from CAJ_REG_DEP_REM '
            + 'where (TIP_TRAN=''ISF'' or TIP_TRAN=''EFF'') '
            + '  and USUARIO=' + QuotedStr(DM1.wUsuario)
            + '  and FECHA='   + QuotedStr(dpkFecOpe.Text)
            + '  and OFDESID=' + QuotedStr(DBLkOfiDes.Text)
            + '  and NVL(ANULADO,''N'')<>''S''';
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      ActGrids;
      Screen.Cursor := crDefault;
      exit;
   end;

   xSQL := 'SELECT USUARIO,FECTRANS '
         + '  FROM CAJA902 '
         + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
         + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
         + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);
   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest(xSQL);
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount > 0 THEN
   BEGIN
      MessageDlg('Liquidación De Cierre De Caja , Ya Fue Grabada ..!', mtError, [mbOk], 0);
      Exit;
   END
   ELSE
   BEGIN

      nSaldoFin :=StrtoFloat(stringreplace( dbeDevBov.Text, ',', '', [rfReplaceAll] ));
      xMontoMaximo:=DM1.CrgDescrip('OFDESID='+QuotedStr(DBLkOfiDes.Text)+'AND CODEST=1','TGE105_MNT_MAX_OFI', 'MONTOMAX' );
      if xMontoMaximo<>'' then
      begin
       nMonMaxCie:= StrToFloat(xMontoMaximo);
      end
      else
      begin
       ShowMessage('No se ha configurado el saldo máximo para el cierre de caja');
       Exit;
      end;

      IF nSaldoFin>nMonMaxCie then
      begin
         ShowMessage('El Saldo debe ser menor o igual a S/'+DM1.FormatoNumeros(FloatToStr(nMonMaxCie))+' Soles');
         Exit;
      end;


      if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text)<>0 then
      begin
         if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue)-DM1.Valores(dbeDevBov.Text)>0 then
            MessageDlg('EL MONTO SOBRANTE ES :  ' + DM1.FormatoNumeros(FloatToStr(DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text) ))+'. Revisar ...!', mtError, [mbOk], 0)
         else
            MessageDlg('EL MONTO FALTANTE ES :  ' + DM1.FormatoNumeros(FloatToStr(DM1.Valores(dbeDevBov.Text) - DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) ))+'. Revisar ...!', mtError, [mbOk], 0);
         Exit;
      end;

      xTexto := 'EL MONTO SOBRANTE ES :  ' + DM1.FormatoNumeros(FloatToStr(DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text))) + '  ¿SEGURO DE REALIZAR EL CIERRE DE CAJA?';
      Boton := Application.MessageBox(pChar(xTexto), 'Creditos', MB_YESNO + MB_ICONQUESTION);
      IF Boton = ID_YES THEN
      BEGIN
         cdsValor.First;
         WHILE NOT cdsValor.Eof DO
         BEGIN
            xSQL := 'INSERT INTO CAJA901(USUARIO,FECTRANS,DENOMVAL,DENOMCAN,DENOMACU,HREG,OFDESID) '
               + 'VALUES (' + QuotedStr(DM1.wUsuario) + ',' + QuotedStr(DateToStr(DM1.FechaSys)) + ','
               + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsValor').AsString))) + ','
               + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsCantidad').AsString))) + ','
               + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsMonto').AsString))) + ','
               + QuotedStr(COPY(TimeToStr(Time), 1, 9)) + ',' + QuotedStr(DBLkOfiDes.Text) + ')';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            cdsValor.Next;
         END;

         xSQL := 'INSERT INTO CAJA902(USUARIO,FECTRANS, '
            + '                    MONASIGN, MONASIGN_BOV, MONASIGN_REM,'
            + '                    MONCUOT,MONDEVFSC, MONAPOR,MONDESEM, '
            + '                    MONDEVOL, MONDEVAPO,MONDEVEXCFSC, '
            + '                    HREG,OFDESID, '
            + '                    MONMOVI,MONSER, '
            + '                    MONSERDOL,MONDEPCTA, DEPEFE, DEPREM, '
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
            + '                    DEVBOV, INGSOB, EGRFAL, FECREG, MONDEPBNGF, '  //Inicio HPC_201703_CAJ: nuevo concepto de egreso - Fin HPC_201703_CAJ
//Inicio CAJ_202301_HPC
            + '                    MONREDREC, REDONDEO, COMISION) '
//Fin CAJ_202301_HPC
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
            + '            VALUES (' + QuotedStr(DM1.wUsuario) + ',' + QuotedStr(DateToStr(DM1.FechaSys)) + ','
            + FloatToStr(xIMtoAsignado_BOV+xIMtoAsignado_REM) + ','+ FloatToStr(xIMtoAsignado_BOV) + ','+ FloatToStr(xIMtoAsignado_REM) + ','
            + FloatToStr(xIMtoCuo) + ','
            + FloatToStr(xImpDevFSC) + ','
            + FloatToStr(xIMtoApo) + ',' + FloatToStr(xEMtoDesem) + ','
            + FloatToStr(xEMtoDev) + ',' + FloatToStr(xEDevApo) + ','+ FloatToStr(xEDevExcFsc) + ','
            + QuotedStr(COPY(TimeToStr(Time), 1, 9)) + ',' + QuotedStr(DBLkOfiDes.Text) + ','
            + FloatToStr(xEMonMovi) + ',' + FloatToStr(xIMtoSer) + ','
            + FloatToStr(xIMtoSerDol) + ',' + FloatToStr(xEMtoDepCta) + ','
            + FloatToStr(xDepositos)+', '+FloatToStr(xDeposiRem)+', '
            + FloatToStr(xDevBoveda)+', '+FloatToStr(xISF)+', '+FloatToStr(xEFF)
            + ', sysdate '
            //Inicio HPC_201703_CAJ: nuevo concepto de egreso
            + ', '+FloatToStr(xDeposiBNGesFon)
            //Fin HPC_201703_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
            + ', ' + FloatToStr(xRedondeoCuotas)
//Inicio CAJ_202301_HPC
            + ', ' + FloatToStr(xRedondeoDeposito)
            + ', ' + FloatToStr(xComisionDeposito)
//Fin CAJ_202301_HPC
            + ' )';
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         bitGraCie.Enabled := False;
         xPuedeActivarBotonGrabar := false;
      END;

   END;

END;

PROCEDURE TfConcDes.BitPrintClick(Sender: TObject);
VAR
   xCad, xSQL, xUser: STRING;
   xSaldo, tSaldo, rSaldo: Currency;
   xTotalEgresos: Currency;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   I : integer;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
BEGIN

   IF DateToStr(DM1.FechaSys) = dpkFecOpe.Text THEN
   BEGIN
      xSQL := 'SELECT FECTRANS,USUARIO,ESTADO '
            + '  FROM CAJ_AUT_CIE '
            + ' WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys))
            + '   AND USUARIO =' + QuotedStr(DM1.wUsuario)
            + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
            + '   AND ESTADO=''0'' ';
      IF DM1.CountReg(xSQL) > 0 THEN
      ELSE
      BEGIN
         IF ValidaCierre THEN
         BEGIN
            MessageDlg('EXISTE SOLICITUDES/CREDITOS EN PROCESO DE APROBACION/DESEMBOLSO !!!', mtError, [mbOk], 0);
            Exit;
         END;
      END;
   END;

   IF (DM1.NivelUsuario(DM1.wUsuario) >= 2) AND (DM1.xOfiDes = '01') THEN
   BEGIN
      xUser := DM1.wUsuario;
      DM1.wUsuario := DBLUsuarios.Text;
   END;

   xSQL := 'SELECT USUARIO,FECTRANS '
         + '  FROM CAJA902 '
         + ' WHERE USUARIO  =' + QuotedStr(DM1.wUsuario)
         + '   AND FECTRANS =' + QuotedStr(dpkFecOpe.Text)
         + '   AND OFDESID  =' + QuotedStr(DBLkOfiDes.Text);
   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest(xSQL);
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount = 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, DEBE SER GRABADA ..!', mtError, [mbOk], 0);
      Exit;
   END;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   xSQL := 'Select LPDPNUMCON ORDEN, asoapenom DETALLE FROM APO201 WHERE ASOID=''ZZZZZZZ''';
   DM1.cdsReporteDet01.Close;
   DM1.cdsReporteDet01.DataRequest(xSQL);
   DM1.cdsReporteDet01.Open;
   xSQL := 'Select LPDPNUMCON ORDEN, asoapenom DETALLE FROM APO201 WHERE ASOID=''ZZZZZZZ''';
   DM1.cdsReporteDet02.Close;
   DM1.cdsReporteDet02.DataRequest(xSQL);
   DM1.cdsReporteDet02.Open;

   xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, BANCOID, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL, '
       +   'CASE WHEN NVL(ANULADO,''N'')=''N'' THEN IMPORTE ELSE 0 END IMPORTE_REAL '
       +'from CAJ_REG_DEP_REM '
       +'WHERE TIP_TRAN=''REM'' '
       + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
       + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
       +'ORDER BY ITEM';
   DM1.cdsReporteRem.Close;
   DM1.cdsReporteRem.DataRequest(xSQL);
   DM1.cdsReporteRem.Open;

   nOrden01:=0;
   nOrden02:=0;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

   pMemo01.Text := '';
   pMemo02.Text := '';
   xSQL := 'SELECT * FROM CAJA900 '
         + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
         + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
         + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
         + '   AND ANULADO IS NULL '
         + ' ORDER BY HREG';
   DM1.cdsListaCred.Close;
   DM1.cdsListaCred.DataRequest(xSQL);
   DM1.cdsListaCred.Open;
   IF DM1.cdsListaCred.RecordCount > 0 THEN
   BEGIN

      cursor:= crHourGlass;
      ppFecha.Caption := 'FECHA CIERRE  : ' + DM1.cdsListaCred.FieldByName('FECTRANS').AsString;
      ppCajero.Caption := 'CAJERO(A)     : ' + UpperCase(DM1.RecuperaDatos('USERTABLE', 'USERID', Trim(DM1.wUsuario), 'USERNOM')); // HPP_200903
      ppOficina.Caption := 'OFICINA       : ' + DM1.RecuperaDatos('APO110', 'OFDESID', Trim(DBLkOfiDes.Text), 'OFDESNOM'); // HPP_200903
      ppFirma01.Caption := 'CAJERO(A)     : ' + UpperCase(DM1.RecuperaDatos('USERTABLE', 'USERID', Trim(DM1.wUsuario), 'USERNOM')); // HPP_200903
      tSaldo := 0;

      pMemo01.Lines.Add('INGRESOS : ');
      pMemo01.Lines.Add('---------');
      pMemo01.Lines.Add('');
      DM1.cdsListaCred.First;
      WHILE NOT DM1.cdsListaCred.Eof DO
      BEGIN
         tSaldo := tSaldo + DM1.cdsListaCred.FieldByName('MONASIGN').AsFloat;
         xCad := DM1.cdsListaCred.FieldByName('FECTRANS').AsString + ' '
               + DM1.StrSpace(DM1.cdsListaCred.FieldByName('HREG').AsString, 8) + ' - '
               + DM1.cdsListaCred.FieldByName('TIP_ASIGN_ID').AsString + '     '
               + DM1.StrSpace(FormatFloat('###,###.#0', DM1.cdsListaCred.FieldByName('MONASIGN').AsFloat), 21);

         pMemo01.Lines.Add(xCad);
         DM1.cdsListaCred.Next;
      END;
      pMemo01.Lines.Add('CUOTAS PAGADAS                ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONCUOT', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 21));
      pMemo01.Lines.Add('APORTES PAGADOS               ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONAPOR', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 21));
      tSaldo := tSaldo + (crgValor('MONCUOT', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text)) + crgValor('MONAPOR', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text)));
      pMemo01.Lines.Add('COBRANZA X SERVICIOS          ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONSER', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 21));
      tSaldo := tSaldo + crgValor('MONSER', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text));
      pMemo01.Lines.Add('PAGOS X DEVOLUCION AL FSC     ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONDEVFSC','CAJA902','FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 21));
      tSaldo := tSaldo + crgValor('MONDEVFSC', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text));
      pMemo01.Lines.Add('SOBRANTE FISICO               ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('INGSOB','CAJA902','FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 21));
      tSaldo := tSaldo + crgValor('INGSOB', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text));

      pMemo01.Lines.Add('');
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      pMemo01.Lines.Add('Total Ingresos             S/ ' + DM1.StrSpace(FormatFloat('###,###.#0', tSaldo), 21));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      DM1.cdsListaCred.Close;
      pMemo01.Lines.Add('');
      pMemo01.Lines.Add('');
      pMemo01.Lines.Add('EGRESOS  :');
      pMemo01.Lines.Add('---------');
      pMemo01.Lines.Add('');


      // Inicio HPC_201703_CAJ nuevo concepto de egreso
      pMemo01.Lines.Add('DEPÓSITOS CUENTA AHORROS BN - GESFON  ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', + crgValor('MONDEPBNGF', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));

      // Inicio: SPP_201303_CAJ - Se controla depositos en cuenta por beneficios
      pMemo01.Lines.Add('DEPÓSITOS CUENTA AHORROS DEVOLUCIONES ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONTO', 'CAJ_TRA_DET', 'FECDEPCTA = ' + QuotedStr(dpkFecOpe.Text) + ' AND (LENGTH(TRIM(CREDID)) <> 15 AND LENGTH(TRIM(CREDID)) <> 11) AND NVL(FLGFSC,''N'')=''N'' AND USURES =' + QuotedStr(DM1.wUsuario))), 13));
      pMemo01.Lines.Add('DEPÓSITOS CUENTA AHORROS DEV.EXC.FSC  ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONTO', 'CAJ_TRA_DET', 'FECDEPCTA = ' + QuotedStr(dpkFecOpe.Text) + ' AND (LENGTH(TRIM(CREDID)) <> 15 AND LENGTH(TRIM(CREDID)) <> 11) AND NVL(FLGFSC,''N'')=''S'' AND USURES =' + QuotedStr(DM1.wUsuario))), 13));
      pMemo01.Lines.Add('DEPÓSITOS CUENTA AHORROS BENEFICIO    ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONTO', 'CAJ_TRA_DET', 'FECDEPCTA = ' + QuotedStr(dpkFecOpe.Text) + ' AND (LENGTH(TRIM(CREDID)) = 11 ) AND NVL(FLGFSC,''N'')=''N'' AND USURES =' + QuotedStr(DM1.wUsuario))), 13));
      // Fin: SPP_201303_CAJ

      pMemo01.Lines.Add('DEPÓSITOS CUENTA AHORROS CRÉDITOS     ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONTO', 'CAJ_TRA_DET', 'FECDEPCTA = ' + QuotedStr(dpkFecOpe.Text) + ' AND LENGTH(TRIM(CREDID)) = 15 AND USURES =' + QuotedStr(DM1.wUsuario))), 13));


      pMemo01.Lines.Add('DESEMBOLSO DE CRÉDITOS                ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONDESEM', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('DEVOLUCIONES(CUOTAS)                  ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONDEVOL', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('DEVOLUCIONES(APORTES)                 ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONDEVAPO', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('DEVOLUCIONES(EXCESOS FSC)             ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONDEVEXCFSC', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('MOVILIDAD                             ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONPAG', 'CAJ_ORD_PAG_CAB', 'TO_DATE(FECPAGO) = ' + QuotedStr(dpkFecOpe.Text) + ' AND USUASIGNA = ' + QuotedStr(DM1.wUsuario) + ' AND CPTOID = ' + QuotedStr('EG0049'))), 13));
      pMemo01.Lines.Add('ENTREGAS POR RENDIR                   ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONPAG', 'CAJ_ORD_PAG_CAB', 'TO_DATE(FECPAGO) = ' + QuotedStr(dpkFecOpe.Text) + ' AND USUASIGNA = ' + QuotedStr(DM1.wUsuario) + ' AND CPTOID <> ' + QuotedStr('EG0049'))), 13));
      pMemo01.Lines.Add('DEVUELTO DEPÓSITOS BANCO              ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('DEPEFE', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('DEVUELTO REMESAS                      ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('DEPREM', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('DEVOLUCIÓN BÓVEDA                     ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('DEVBOV', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('FALTANTE FÍSICO                       ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('EGRFAL', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      pMemo01.Lines.Add('REDONDEO DINERARIO                    ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('MONREDREC', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
//Inicio CAJ_202301_HPC
      pMemo01.Lines.Add('REDONDEO POR DEPO. EN CTA. DE AHORROS ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('REDONDEO', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
      pMemo01.Lines.Add('COMISIÓN POR DEPO. EN CTA. DE AHORROS ' + DM1.StrSpace(FormatFloat('###,###,##0.#0', crgValor('COMISION', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
//Fin CAJ_202301_HPC
      pMemo01.Lines.Add('');

      // Fin HPC_201703_CAJ

      xTotalEgresos := crgValor('MONDESEM', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('MONDEVOL', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('MONDEPCTA', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('MONDEVAPO', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
       //SE ADICIONA LAS DEVOLUCIONES POR EXCESOS DEL FSC
         + crgValor('MONDEVEXCFSC', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('MONMOVI', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('MONOTROS', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('DEPEFE + DEPREM', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('DEVBOV', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('EGRFAL', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         //Inicio HPC_201703_CAJ: nuevo concepto de egreso
         + crgValor('MONDEPBNGF', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         //Fin HPC_201703_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         + crgValor('MONREDREC', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
//Inicio CAJ_202301_HPC
         + crgValor('REDONDEO', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
         + crgValor('COMISION', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))
//Fin CAJ_202301_HPC
         ;

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      pMemo01.Lines.Add('Total Egresos              S/ ' + DM1.StrSpace(FormatFloat('###,###.#0', xTotalEgresos), 21));
      pMemo01.Lines.Add('');
      pMemo01.Lines.Add('');
      pMemo01.Lines.Add('---------------------------------------------------');
      pMemo01.Lines.Add('SALDO                      S/ ' + DM1.StrSpace(FormatFloat('###,###.#0', tSaldo - xTotalEgresos), 21));
      pMemo01.Lines.Add('---------------------------------------------------');
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      xSQL := 'SELECT * '
            + '  FROM CAJA901 '
            + ' WHERE USUARIO  =' + QuotedStr(DM1.wUsuario)
            + '   AND FECTRANS =' + QuotedStr(dpkFecOpe.Text)
            + '   AND OFDESID  =' + QuotedStr(DBLkOfiDes.Text)
            + ' ORDER BY DENOMVAL DESC';
      DM1.cdsListaCred.DataRequest(xSQL);
      DM1.cdsListaCred.Open;
      IF DM1.cdsListaCred.RecordCount > 0 THEN
      BEGIN
         xSaldo := 0;
         DM1.cdsListaCred.First;
         WHILE NOT DM1.cdsListaCred.Eof DO
         BEGIN
            xSaldo := xSaldo + DM1.cdsListaCred.FieldByName('DENOMACU').AsFloat;
            xCad := DM1.StrSpace(FormatFloat('###,##0.#0', DM1.cdsListaCred.FieldByName('DENOMVAL').AsFloat), 10) + ' - ' + DM1.StrSpace(FormatFloat('###,##0', DM1.cdsListaCred.FieldByName('DENOMCAN').AsFloat), 10) + '        ' + DM1.StrSpace(FormatFloat('###,##0.#0', DM1.cdsListaCred.FieldByName('DENOMACU').AsFloat), 15);
            pMemo02.Lines.Add(xCad);
            DM1.cdsListaCred.Next;
         END;
         pMemo02.Lines.Add('                                --------------   ');
         pMemo02.Lines.Add('       Total                S/ ' + DM1.StrSpace(FormatFloat('###,##0.#0', xSaldo), 15));
         DM1.cdsListaCred.Close;

         pMemo02.Lines.Add('');
         pMemo02.Lines.Add('');
         pMemo02.Lines.Add('');
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         //pMemo02.Lines.Add('________________________________________________');
         pMemo02.Lines.Add('------------------------------------------------');
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         pMemo02.Lines.Add('');
         pMemo02.Lines.Add('(**)COBRANZA X SERVICIOS DOLARES ' + DM1.StrSpace(FormatFloat('US$###,##0.#0', crgValor('MONSERDOL', 'CAJA902', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + 'AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text))), 13));
         pMemo02.Lines.Add(' ** Importe para control, no se');
         pMemo02.Lines.Add('    incluye en el calculo');
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         pMemo02.Lines.Add('');
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      END;

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      For I := 0 To pMemo01.Lines.Count -1 DO
          Detalle_inserta01(pMemo01.Lines[i]);

      For I := 0 To pMemo02.Lines.Count -1 DO
          Detalle_inserta02(pMemo02.Lines[i]);
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      cursor:= crDefault;
      ppRepLiq.Print;
      ppRepLiq.Cancel;

   END
   ELSE
   BEGIN
      DM1.cdsListaCred.Close;
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, DEBE SER GRABADA ..!', mtError, [mbOk], 0);
      Exit;
   END;
   IF (DM1.NivelUsuario(xUser) >= 2) AND (DM1.xOfiDes = '01') THEN DM1.wUsuario := xUser;
END;

PROCEDURE TfConcDes.z2bbtnCancelarClick(Sender: TObject);
VAR
   xSQL: STRING;
BEGIN

// Anular asignación solo por nivel 3.
   If DM1.NivelUsuario(DM1.wUsuario) <> 3 Then
      Begin
          MessageDlg('USUARIO NO AUTORIZADO A ESTA OPCION..!!', mtError, [mbOk], 0);
          Exit;
      End;

   IF DM1.cdsCEdu.fieldbyname('ANULADO').AsString = 'S' THEN
   BEGIN
      MessageDlg('Ya Fue Anulado ..!', mtError, [mbOk], 0);
      Exit;
   END;
   xSQL := 'SELECT USUARIO,FECTRANS '
         + '  FROM CAJA902 '
         + ' WHERE USUARIO  =' + QuotedStr(DM1.wUsuario)
         + '   AND FECTRANS =' + QuotedStr(dpkFecOpe.Text)
         + '   AND OFDESID  =' + QuotedStr(DBLkOfiDes.Text);
   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest(xSQL);
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount > 0 THEN
   BEGIN
      MessageDlg('Liquidación De Cierre De Caja , Ya Fue Grabada ..!', mtError, [mbOk], 0);
      Exit;
   END;

   IF MessageDlg('¿ Esta Seguro De Anular El Monto Asignado ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
   BEGIN
      DM1.xSgr := 'ANUASIG';
      fMenObs := NIL;
      fMenObs := tfMenObs.Create(Self);
      fMenObs.Caption := 'Anulación De Montos Asignados ';
      fMenObs.Showmodal;
      if DM1.xSgr='ANUASIG-G' then
      begin
          xSQL := 'UPDATE CAJA900 '
                + '   SET ANULADO =''S'','
                + '       FECANUL =' + QuotedStr(DateToStr(DM1.FechaSys))+', '
                + '       MOTANU  =' + QuotedStr(fMenObs.mObsDat.Text)+', '
                + '       USUANUL =' + QuotedStr(DM1.wUsuario)
                + ' WHERE USUARIO =' + QuotedStr(DM1.cdsCEdu.fieldbyname('USUARIO').AsString)
                + '   AND HREG    =' + QuotedStr(DM1.cdsCEdu.fieldbyname('HREG').AsString);
          DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      end;
      fMenObs.Free;

      xSQL := 'SELECT USUARIO, FECTRANS, MONASIGN, FECANUL, ANULADO, OFDESID, HREG, NVL(TIP_ASIGN_ID,''BOV'') TIP_ASIGN_ID, MOTANU MOTIVO_ANUL, USUANUL '
            +'   FROM CAJA900 '
            + ' WHERE USUARIO  =' + QuotedStr(DM1.cdsCEdu.fieldbyname('USUARIO').AsString)
            + '   AND FECTRANS =' + QuotedStr(dpkFecOpe.Text)
            + '   AND OFDESID  =' + QuotedStr(DBLkOfiDes.Text)
            + ' ORDER BY HREG';

      crgGrid(xSQL);
   END;

END;

PROCEDURE TfConcDes.FormActivate(Sender: TObject);
VAR
   xSQL: STRING;
BEGIN
   bbtnSobranteFis.Enabled:=False;
   bbtnFaltanteFis.Enabled:=False;

   xPuedeActivarBotonGrabar := false;
   IF (DM1.NivelUsuario(DM1.wUsuario) >= 2) AND (DM1.xOfiDes = '01') THEN
   BEGIN
      Z1bbtnRep01.Top := 55;
      Z1bbtnRep01.Left := 269;
      lblTit.Visible := True;
      lblUsr.Visible := True;
      DBLkOfiDes.Visible := True;
      pnlOfiDes.Visible := True;
      DBLUsuarios.Visible := True;
      DBLkOfiDes.SetFocus;
      xSQL := 'SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
      DM1.cdsOfdes.Close;
      DM1.cdsOfdes.DataRequest(xSQL);
      DM1.cdsOfdes.Open;
   END
   ELSE
      DBLkOfiDes.Text := DM1.xOfiDes;

   dpkFecOpe.Date := DM1.FechaSys;
   dbeMtoOto.Text := '0.00';
   dbeMtoOto.Text := DM1.FormatoNumeros(dbeMtoOto.Text);
   xSQL := 'SELECT USUARIO, FECTRANS, MONASIGN, FECANUL, ANULADO, OFDESID, HREG, NVL(TIP_ASIGN_ID,''BOV'') TIP_ASIGN_ID, USUANUL  '
      + '  FROM CAJA900 '
      + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
      + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
   + ' ORDER BY HREG';
   crgGrid(xSQL);
   crgDenom;

   DBLCTipoAsignacion.LookupTable := DM1.cdsQry5;
   DBLCTipoAsignacion.LookupField := 'TIP_ASIGN_ID';

   xSql := 'SELECT TIP_ASIGN_ID,TIP_ASIGN_DES FROM CAJ_TIPO_ASIGNACION ';
   DM1.cdsQry5.Close;
   DM1.cdsQry5.DataRequest(xSql);
   DM1.cdsQry5.Open;

   DBLCTipoAsignacion.Selected.Clear;
   DBLCTipoAsignacion.Selected.Add('TIP_ASIGN_ID'#9'5'#9'Código'#9#9);
   DBLCTipoAsignacion.Selected.Add('TIP_ASIGN_DES'#9'10'#9'Descripción'#9#9);
END;

PROCEDURE TfConcDes.FormKeyPress(Sender: TObject; VAR Key: Char);
BEGIN
   IF Key = #13 THEN
   BEGIN
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   END;
END;

PROCEDURE TfConcDes.bitValorClick(Sender: TObject);
BEGIN
   cdsValor.Edit;
   cdsValor.FieldByName('cdsMonto').AsFloat := DM1.Valores(dbeValor.Text);
   cdsValor.FieldByName('cdsCantidad').AsFloat := cdsValor.FieldByName('cdsMonto').AsFloat / cdsValor.FieldByName('cdsValor').AsFloat;
   mstDenom;
   pIngMonto.Visible := False;
END;

PROCEDURE TfConcDes.dbeValorKeyPress(Sender: TObject; VAR Key: Char);
BEGIN
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;

   IF Key = #13 THEN
      bitValor.SetFocus;

END;

PROCEDURE TfConcDes.dbeValorExit(Sender: TObject);
BEGIN
   dbeValor.Text := DM1.FormatoNumeros(dbeValor.Text)
END;

PROCEDURE TfConcDes.BitGrabarClick(Sender: TObject);
VAR
//INICIO CAJ_202201_HPC
   xSQL, xtexto: STRING;
//FIN CAJ_202201_HPC
BEGIN

   IF DM1.Valores(Trim(dbeMtoOto.Text)) <= 0 THEN
   BEGIN
      MessageDlg(' DEBE INGRESAR UN MONTO ASIGNADO PARA BOVEDA ', mtError, [mbOk], 0);
      Exit;
   END;

   IF Trim(DBLCTipoAsignacion.Text) = '' THEN
   BEGIN
      MessageDlg(' SELECCIONE UN TIPO DE ASIGNACION ', mtError, [mbOk], 0);
      Exit;
   END;

   IF DM1.NivelUsuario(DM1.wUsuario) = 3 THEN
   BEGIN
      IF Length(Trim(dpkFecOpe.Text)) = 0 THEN
      BEGIN
         MessageDlg(' DEBE INGRESAR UNA FECHA DE CIERRE ', mtError, [mbOk], 0);
         Exit;
      END;

      IF Length(Trim(DBLkOfiDes.Text)) = 0 THEN
      BEGIN
         MessageDlg(' DEBE INGRESAR UN ORIGEN DE OPERACIONES ', mtError, [mbOk], 0);
         Exit;
      END;

      IF Length(Trim(DBLUsuarios.Text)) = 0 THEN
      BEGIN
         MessageDlg(' DEBE INGRESAR UN(A) CAJERO(A) ', mtError, [mbOk], 0);
         Exit;
      END;

      DM1.cdsConsulta.Close;
      DM1.cdsConsulta.DataRequest('SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
      DM1.cdsConsulta.Open;
      IF DM1.cdsConsulta.RecordCount > 0 THEN
      BEGIN
         MessageDlg('Liquidación De Cierre De Caja Para Este Origén De Operaciones, Ya Fue Grabada ..!', mtError, [mbOk], 0);
         Exit;
      END
      ELSE
      BEGIN
         IF MessageDlg('¿ Esta Seguro De Grabar El Monto Asignado ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
         BEGIN
            xSQL := 'INSERT INTO DB2ADMIN.CAJA900(USUARIO, FECTRANS, MONASIGN, HREG, OFDESID, TIP_ASIGN_ID)'
            +' VALUES('+QuotedStr(DBLUsuarios.Text)+','+QuotedStr(dpkFecOpe.Text)+','+FloatToStr(DM1.Valores(Trim(dbeMtoOto.Text)))+','
            +QuotedStr(COPY(DM1.HoraSys,1,9))+','+QuotedStr(DBLkOfiDes.Text)+','+QuotedStr(DBLCTipoAsignacion.Text)+')';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            dbeMtoOto.Text := '0.00';
            xSQL := 'SELECT USUARIO, FECTRANS, MONASIGN, FECANUL, ANULADO, OFDESID, HREG, NVL(TIP_ASIGN_ID,''BOV'') TIP_ASIGN_ID, USUANUL FROM DB2ADMIN.CAJA900'
            +' WHERE USUARIO = '+QuotedStr(DBLUsuarios.Text)+' AND FECTRANS = '+QuotedStr(dpkFecOpe.Text)
            +' AND OFDESID = '+QuotedStr(DBLkOfiDes.Text)+' ORDER BY HREG';
            crgGrid(xSQL);
         END;
      END;
   END
   ELSE
   BEGIN
      IF dpkFecOpe.Text <> DateToStr(DM1.FechaSys) THEN
      BEGIN
         MessageDlg(' No Se Puede Ingresar Un Monto Asignado Para Un Día Anterior Al Actual ', mtError, [mbOk], 0);
         dbeMtoOto.Text := '0.00';
         Exit;
      END;
      DM1.cdsConsulta.Close;
      DM1.cdsConsulta.DataRequest('SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
      DM1.cdsConsulta.Open;
      IF DM1.cdsConsulta.RecordCount > 0 THEN
      BEGIN
         MessageDlg('Liquidación De Cierre De Caja Para Este Origén De Operaciones, Ya Fue Grabada ..!', mtError, [mbOk], 0);
         Exit;
      END
      ELSE
      BEGIN
         If DBLCTipoAsignacion.Text = 'BOV' Then xTexto := 'BOVEDA';
         If DBLCTipoAsignacion.Text = 'REM' Then xTexto := 'REMESA';
         IF MessageDlg('¿ Esta Seguro De Grabar El Monto Asignado ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
         BEGIN
            // Se añade doble confirmación
            IF MessageDlg(' El monto asignado para '+xTexto+' es: S/ '+dbeMtoOto.Text+#13+'¿ Esta Seguro De Confirmar el Monto ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
            Begin
               xSQL := 'INSERT INTO DB2ADMIN.CAJA900(USUARIO,FECTRANS,MONASIGN,HREG,OFDESID,TIP_ASIGN_ID)'
               +' VALUES('+QuotedStr(DM1.wUsuario)+','+QuotedStr(DateToStr(DM1.FechaSys))+','+FloatToStr(DM1.Valores(Trim(dbeMtoOto.Text)))+','
               + QuotedStr(COPY(DM1.HoraSys,1,9))+','+QuotedStr(DBLkOfiDes.Text)+','+QuotedStr(DBLCTipoAsignacion.Text)+')';
               DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               dbeMtoOto.Text := '0.00';
               xSQL := 'SELECT USUARIO, FECTRANS, MONASIGN, FECANUL, ANULADO, OFDESID, HREG, NVL(TIP_ASIGN_ID,''BOV'') TIP_ASIGN_ID, USUANUL '
               + '  FROM CAJA900 '
               + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
               + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
               + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
               + ' ORDER BY HREG';
               DBLCTipoAsignacion.Text:='';
               crgGrid(xSQL);
            End;
//FIN CAJ_202201_HPC
         END;
      END;

   END;
END;

PROCEDURE TfConcDes.dtgDetAsigDrawDataCell(Sender: TObject;
   CONST Rect: TRect; Field: TField; State: TGridDrawState);
BEGIN
   IF DM1.cdsCEdu.fieldbyname('ANULADO').AsString = 'S' THEN
   BEGIN
      dtgDetAsig.Canvas.Font.Color := clRed;
      dtgDetAsig.DefaultDrawDataCell(rect, Field, State);
   END;
END;

FUNCTION TfConcDes.MonDeposito(xFecOpe, xUser: STRING): Currency;
VAR
   xSQL: STRING;
BEGIN
//-- Inicio SPP_201403_CAJ
{   xSQL := 'SELECT NVL(SUM(MONTO),0) MONTO FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,OBSDEP,FECORDPAG,ASOID,ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B ' +
      'WHERE USERID=' + QuotedStr(xUser) + ' AND A.NROFICIO=B.NROFICIO AND A.ORDPAGO=B.NUMORDPAG AND B.FECORDPAG=' + QuotedStr(xFecOpe) + ' AND DOCDEPCTA IS NOT NULL ) ';SPP_201403_CAJ
}
   xSQL := 'SELECT NVL(SUM(MONTO),0) MONTO FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,OBSDEP,FECORDPAG,ASOID,ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B ' +
      'WHERE USERID=' + QuotedStr(xUser) + ' AND A.NROFICIO=B.NROFICIO AND A.FECASIG=B.FECDEPCTA AND A.ORDPAGO=B.NUMORDPAG AND B.FECORDPAG=' + QuotedStr(xFecOpe) + ' AND DOCDEPCTA IS NOT NULL ) ';

//-- Fin SPP_201403_CAJ
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   Result := DM1.cdsQry.FieldByName('MONTO').AsCurrency;
   DM1.cdsQry.Close;
END;

PROCEDURE TfConcDes.DBLkOfiDesChange(Sender: TObject);
BEGIN
   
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
END;

PROCEDURE TfConcDes.EdtOfiDesChange(Sender: TObject);
BEGIN
   CargarCajeros();
END;

PROCEDURE TFConcDes.CargarCajeros();
VAR
   xSQL: STRING;
BEGIN
   xSQL := 'SELECT A.USUARIO USERID '
      + '  FROM CAJ_CON_APE_CIE A '
      + ' WHERE A.OFDESID = ' + QuotedStr(DBLkOfiDes.Text) + ' '
      + '   AND TRUNC(A.FECTRANS) = ' + QuotedStr(dpkFecOpe.Text);

   DM1.cdsCtasBco.Close;
   DM1.cdsCtasBco.DataRequest(xSQL);
   DM1.cdsCtasBco.Open;
   IF DM1.cdsCtasBco.RecordCount > 0 THEN
      DBLUsuarios.Enabled := True
   ELSE
      DBLUsuarios.Enabled := False;

   if DM1.cdsCEdu.Active=true then DM1.cdsCEdu.EmptyDataSet;
   dtgDetAsig.ColumnByName('MONASIGN').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgDetAsig.RefreshDisplay;

   if cdsValor.Active=true then cdsValor.EmptyDataSet;
   dtgValor.ColumnByName('cdsMonto').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgValor.RefreshDisplay;

   if cdsIngresos.Active=true then cdsIngresos.EmptyDataSet;
   dtgIng.ColumnByName('IMPORTE').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgIng.RefreshDisplay;

   if cdsEgresos.Active=true then cdsEgresos.EmptyDataSet;
   dtgEgr.ColumnByName('IMPORTE').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgEgr.RefreshDisplay;

   dbeDevBov.Text := FormatFloat('###,###,##0.#0', 0);
END;

PROCEDURE TfConcDes.FormClose(Sender: TObject; VAR Action: TCloseAction);
BEGIN
   IF (DM1.NivelUsuario(xUser) >= 2) AND (DM1.xOfiDes = '01') THEN
   BEGIN
      DM1.wUsuario := xUser;
   END;
   DM1.cdsCViv.Close;
   DM1.cdsCtasBco.Close;
   DM1.cdsOfdes.Close;
   DM1.cdsConsulta.Close;
   DM1.cdsNieto.Close;
   DM1.cdsQry6.Close;
   DM1.cdsConsulta.Close;
   DM1.cdsCEdu.Close;
   DM1.cdsListaCred.Close;
   DM1.cdsAsoX.Close;
   DM1.cdsQry5.Close;
   Action := caFree;
END;

PROCEDURE TfConcDes.crgIngDenom;
VAR
   xSQL: STRING;
   xMonto: Currency;
BEGIN
   xSQL := 'SELECT DENOMVAL,DENOMCAN,DENOMACU '
      + '  FROM CAJA901 '
      + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
      + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
   + ' ORDER BY DENOMVAL DESC';
   DM1.cdsCViv.Close;
   DM1.cdsCViv.DataRequest(xSQL);
   DM1.cdsCViv.Open;
   xMonto := 0;
   IF DM1.cdsCViv.RecordCount > 0 THEN
   BEGIN
      xMonto := 0;
      cdsValor.EmptyDataSet;
      DM1.cdsCViv.First;
      WHILE NOT DM1.cdsCViv.Eof DO
      BEGIN
         cdsValor.Append;
         cdsValor.FieldByName('cdsValor').AsFloat := DM1.cdsCViv.FieldByName('DENOMVAL').AsFloat;
         cdsValor.FieldByName('cdsCantidad').AsFloat := DM1.cdsCViv.FieldByName('DENOMCAN').AsFloat;
         cdsValor.FieldByName('cdsMonto').AsFloat := DM1.cdsCViv.FieldByName('DENOMACU').AsFloat;
         xMonto := xMonto + DM1.cdsCViv.FieldByName('DENOMACU').AsFloat;
         cdsValor.Post;
         DM1.cdsCViv.Next;
      END;
   END;
   TNumericField(cdsValor.FieldByName('cdsValor')).DisplayFormat := '##0.#0';
   TNumericField(cdsValor.FieldByName('cdsCantidad')).DisplayFormat := '##0.#0';
   TNumericField(cdsValor.FieldByName('cdsMonto')).DisplayFormat := '###,###,##0.#0';
   dtgValor.ColumnByName('cdsCantidad').FooterValue := 'Total';
   dtgValor.ColumnByName('cdsMonto').FooterValue := FloatToStrF(xMonto, ffNumber, 20, 2);
   DM1.cdsCViv.Close;

END;

PROCEDURE TfConcDes.BitCerrarCajasClick(Sender: TObject);
VAR
   xSQL: STRING;
BEGIN

   IF Length(Trim(dpkFecOpe.Text)) = 0 THEN
   BEGIN
      MessageDlg(' DEBE INGRESAR UNA FECHA DE CIERRE ', mtError, [mbOk], 0);
      Exit;
   END;

   IF Length(Trim(DBLkOfiDes.Text)) = 0 THEN
   BEGIN
      MessageDlg(' DEBE INGRESAR UN ORIGEN DE OPERACIONES ', mtError, [mbOk], 0);
      Exit;
   END;

   IF Length(Trim(DBLUsuarios.Text)) = 0 THEN
   BEGIN
      MessageDlg(' DEBE INGRESAR UN(A) CAJERO(A) ', mtError, [mbOk], 0);
      Exit;
   END;

   xSQL := 'SELECT USUARIO,FECTRANS '
      + 'FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;

   //Asignación
   xSQL := 'select USUARIO,FECTRANS '
      + 'from CAJA900 '
      + 'where USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));

      If dtgIng.DataSource.DataSet.RecordCount+dtgEgr.DataSource.DataSet.RecordCount=0 Then Z1bbtnRep01.OnClick(Z1bbtnRep01);


   IF DM1.CountReg(xSQL) = 0 THEN
   BEGIN
      DM1.cdsCEdu.First;
      WHILE NOT DM1.cdsCEdu.Eof DO
      BEGIN
         xSQL := 'INSERT INTO DB2ADMIN.CAJA900(USUARIO,FECTRANS,MONASIGN,OFDESID,HREG,TIP_ASIGN_ID)'
         +' VALUES('+QuotedStr(DBLUsuarios.Text)+','+QuotedStr(dpkFecOpe.Text)+','+FloatToStr(DM1.cdsCEdu.fieldbyname('MONASIGN').AsCurrency)
         +','+QuotedStr(DBLkOfiDes.Text)+','+QuotedStr(DM1.HoraSys)+','+QuotedStr(DM1.cdsCEdu.fieldbyname('TIP_ASIGN_ID').Value)+')';
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         DM1.cdsCEdu.Next;
      END;
   END;

   // Distribución de dinero
   xSQL := 'SELECT USUARIO,FECTRANS '
      + 'FROM CAJA901 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + ' and OFDESID=' + QuotedStr(DBLkOfiDes.Text);
   IF DM1.CountReg(xSQL) = 0 THEN
   BEGIN
      cdsValor.First;
      WHILE NOT cdsValor.Eof DO
      BEGIN
         xSQL := 'INSERT INTO CAJA901(USUARIO,FECTRANS,DENOMVAL,DENOMCAN,DENOMACU,HREG,OFDESID) '
            + 'VALUES (' + QuotedStr(DBLUsuarios.Text) + ',' + QuotedStr(dpkFecOpe.Text) + ','
            + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsValor').AsString))) + ','
            + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsCantidad').AsString))) + ','
            + FloatToStr(DM1.Valores(Trim(cdsValor.FieldByName('cdsMonto').AsString))) + ','
            + QuotedStr(COPY(TimeToStr(Time), 1, 9)) + ',' + QuotedStr(DBLkOfiDes.Text) + ')';
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         cdsValor.Next;
      END;
   END;

   // Cierre Final
   xSQL := 'SELECT USUARIO,FECTRANS '
      + 'FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) = 0 THEN
   BEGIN


      xSQL := 'INSERT INTO CAJA902(USUARIO,FECTRANS, '
         + '                    MONASIGN, MONASIGN_BOV,MONASIGN_REM,'
         + '                    MONCUOT,MONDEVFSC,MONAPOR,MONDESEM, '
         + '                    MONDEVOL, MONDEVAPO, MONDEVEXCFSC, '
         + '                    HREG, OFDESID, '
         + '                    MONMOVI, MONSER, '
         + '                    MONSERDOL,MONDEPCTA, DEPEFE, DEPREM, '
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         + '                    DEVBOV, INGSOB, EGRFAL, FECREG, MONDEPBNGF,  ' //Inicio HPC_201703_CAJ: nuevo concepto de egreso - Fin HPC_201703_CAJ
         + '                    MONREDREC,REDONDEO,COMISION ) '
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         + 'VALUES (' + QuotedStr(DBLUsuarios.Text) + ',' + QuotedStr(dpkFecOpe.Text) + ','
         + FloatToStr(xIMtoAsignado_BOV+xIMtoAsignado_REM) + ','+ FloatToStr(xIMtoAsignado_BOV) + ','+ FloatToStr(xIMtoAsignado_REM) + ','
         + FloatToStr(xIMtoCuo) + ','
         + FloatToStr(xImpDevFSC) + ','
         + FloatToStr(xIMtoApo) + ',' + FloatToStr(xEMtoDesem) + ','
         + FloatToStr(xEMtoDev) + ',' + FloatToStr(xEDevApo) + ','+ FloatToStr(xEDevExcFSC)+','
         + QuotedStr(COPY(TimeToStr(Time), 1, 9)) + ',' + QuotedStr(DBLkOfiDes.Text) + ','
         + FloatToStr(xEMonMovi) + ',' + FloatToStr(xIMtoSer) + ','
         + FloatToStr(xIMtoSerDol) + ',' + FloatToStr(xEMtoDepCta) + ', '
         + FloatToStr(xDepositos)+', '+FloatToStr(xDeposiRem)+ ', '
         + FloatToStr(xDevBoveda)+', '+FloatToStr(xISF)+', '+FloatToStr(xEFF)
         + ', sysdate '
         //Inicio HPC_201703_CAJ: nuevo concepto de egreso
         + ', '+FloatToStr(xDeposiBNGesFon)
         //Fin HPC_201703_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
         + ', ' + FloatToStr(xRedondeoCuotas)
         + ', ' + FloatToStr(xRedondeoDeposito)
         + ', ' + FloatToStr(xComisionDeposito)
         + ' )';
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
   END;


   MessageDlg('CIERRE DE CAJA SE REALIZO CON EXITO!!!', mtInformation, [mbOk], 0);
   BitCerrarCajas.Enabled := False;
   Z1bbtnRep01.OnClick(Z1bbtnRep01);
END;


PROCEDURE TfConcDes.dpkFecOpeChange(Sender: TObject);
BEGIN
//Inicio CAJ_202301_HPC
//   CargarCajeros();
//Fin CAJ_202301_HPC
END;

procedure TfConcDes.DBLCTipoAsignacionChange(Sender: TObject);
begin
      IF DM1.cdsQry5.Locate('TIP_ASIGN_ID', VarArrayof([DBLCTipoAsignacion.Text]), []) THEN
      BEGIN
         edTipoAsignacion.Text := DM1.cdsQry5.fieldbyname('TIP_ASIGN_DES').AsString;
      END
      ELSE
      BEGIN
         IF Length(DBLCTipoAsignacion.Text) <= 0 THEN
            edTipoAsignacion.Text := '';
      END;
end;

procedure TfConcDes.bbtnSobranteFisClick(Sender: TObject);
var
   xSQL : String;
// Inicio  SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
   sUsuAct : String;
// Fin   SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
begin
   // Inicio: SPP_201402_CAJ          
// Inicio SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
   If (DM1.NivelUsuario(DM1.wUsuario)=1) Or (DM1.NivelUsuario(DM1.wUsuario)=3) Then
   Else
       Begin
          MessageDlg('Opción sólo para Niveles 1 y 3', mtError,[mbOk],0);
          Exit;
       End;

   If DM1.NivelUsuario(DM1.wUsuario)=1 Then
      If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)+' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
         Begin
             MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
             Exit;
         End;
   // Fin: SPP_201402_CAJ

   if fConcDes.DBLUsuarios.Text<>'' then
      sUsuAct := fConcDes.DBLUsuarios.Text
   else
      sUsuAct := dm1.wUsuario;


   xSQL := ' select USUARIO,FECTRANS '
          +' from CAJA902 '
          +' where USUARIO=' + QuotedStr(sUsuAct)
          +'   and FECTRANS=' + QuotedStr(dpkFecOpe.Text)
          +'   and OFDESID=' + QuotedStr(DBLkOfiDes.Text);
// Fin   SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest(xSQL);
   DM1.cdsConsulta.Open;
   if DM1.cdsConsulta.RecordCount > 0 THEN
   begin
      MessageDlg('Liquidación de Cierre de Caja , ya fue Grabada ..!', mtError, [mbOk], 0);
      Exit;
   end;

   if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text)=0 then
   begin
// Inicio SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
      xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
           +'from CAJ_REG_DEP_REM '
           +'WHERE TIP_TRAN=''ISF'' '
           + ' AND USUARIO=' + QuotedStr(sUsuAct)
           + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
           + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
// Fin  SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(xSQL);
      DM1.cdsQry6.Open;
      if DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat>0 then
      begin
         if MessageDlg('El Sobrante Físico registrado no coincide con el Saldo'+char(13)
                      +'             ¿Borrar el Sobrante Físico?              ', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
         begin
// Inicio SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
            xSQL := 'delete from CAJ_REG_DEP_REM '
                  + 'where TIP_TRAN=''ISF'' '
                  + '  and USUARIO=' + QuotedStr(sUsuAct)
                  + '  and FECHA='   + QuotedStr(dpkFecOpe.Text)
                  + '  and OFDESID=' + QuotedStr(DBLkOfiDes.Text)
                  + '  and NVL(ANULADO,''N'')<>''S''';
// Fin  SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            ActGrids;
            Screen.Cursor := crDefault;
            Exit;
         end
         else
            Exit;
      end
      else
      begin
         MessageDlg('NO EXISTE EL SOBRANTE FISICO, REGISTRE DENOMINACIÓN DE BILLETE!! ', mtError,[mbOk],0);
         Exit;
      end;
   end;

   if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text)<0 then
   begin
      MessageDlg('NO EXISTE EL SOBRANTE FISICO, REGISTRE COMO FALTANTE FÍSICO!! ', mtError,[mbOk],0);
      Exit;
   end;

// Inicio SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero
   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''ISF'' '
        + ' AND USUARIO=' + QuotedStr(sUsuAct)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   if DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat>0 then
   begin
      if MessageDlg('YA EXISTE REGISTRADO EL INGRESO POR SOBRANTE FISICO'+chr(13)
                   +'¿ Volver a registrar ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
      begin
         xSQL := 'delete from CAJ_REG_DEP_REM '
               + 'where TIP_TRAN=''ISF'' '
               + '  and USUARIO=' + QuotedStr(sUsuAct)
               + '  and FECHA='   + QuotedStr(dpkFecOpe.Text)
               + '  and OFDESID=' + QuotedStr(DBLkOfiDes.Text)
               + '  and NVL(ANULADO,''N'')<>''S''';
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         ActGrids;
      end
      else
      begin
         exit;
      end;
   end;
// Fin  SPP_201404_CAJ          : Al grabar Sobrante fisico de dinero, debe grabar el Usuario del Cajero

   try
      FIngxSobFisico:= TFIngxSobFisico.create(self);
      FIngxSobFisico.DtpFecAct.Date :=DM1.FechaSys;
      FIngxSobFisico.edtDocPag.Text :=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2)+Copy(DateToStr(DM1.FechaSys),1,2);
      FIngxSobFisico.edtImporte.Text:=floattostrf(DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text),ffNumber,12,2);
      FIngxSobFisico.Showmodal;
   finally
      FIngxSobFisico.Free;
      Z1bbtnRep01Click(Self);
   end;
end;

procedure TfConcDes.bbtnFaltanteFisClick(Sender: TObject);
var
   xSQL : String;
begin

   If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
   Begin
      MessageDlg('Opción sólo para Nivel 3', mtError,[mbOk],0);
      Exit;
   End
   Else
   Begin
      If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(dpkFecOpe.Text) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
      Begin
         MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
         Exit;
      End;
   End;


   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest('SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
   DM1.cdsConsulta.Open;
   IF DM1.cdsConsulta.RecordCount > 0 THEN
   BEGIN
      Exit;
   END;

   if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text)=0 then
   begin
      xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
           +'from CAJ_REG_DEP_REM '
           +'WHERE TIP_TRAN=''EFF'' '
           + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
           + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
           + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(xSQL);
      DM1.cdsQry6.Open;
      if DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat>0 then
      begin
         if MessageDlg('El Faltante Físico registrado no coincide con el Saldo'+char(13)
                      +'             ¿Borrar el Faltante Físico?              ', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
         begin
            xSQL := 'delete from CAJ_REG_DEP_REM '
                  + 'where TIP_TRAN=''EFF'' '
                  + '  and USUARIO=' + QuotedStr(DM1.wUsuario)
                  + '  and FECHA='   + QuotedStr(dpkFecOpe.Text)
                  + '  and OFDESID=' + QuotedStr(DBLkOfiDes.Text)
                  + '  and NVL(ANULADO,''N'')<>''S''';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            ActGrids;
            Screen.Cursor := crDefault;
            Exit;
         end
         else
            Exit;
      end
      else
      begin
         MessageDlg('NO EXISTE FALTANTE FISICO!! ', mtError,[mbOk],0);
         Exit;
      end;
   end;

   if DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue) - DM1.Valores(dbeDevBov.Text)>0 then
   begin
      begin
         MessageDlg('NO EXISTE FALTANTE FISICO, REGISTRE COMO SOBRANTE FISICO!! ', mtError,[mbOk],0);
         Exit;
      end;
   end;

   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''EFF'' '
        + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   if DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat>0 then
   begin
      MessageDlg('EXISTE INGRESO POR SOBRANTE FISICO!! ', mtError,[mbOk],0);
      Exit;
   end;

   Try
      FEgrxFaltFisico:= TFEgrxFaltFisico.create(self);
      FEgrxFaltFisico.DtpFecAct.Date :=DM1.FechaSys;
      FEgrxFaltFisico.edtDocPag.Text :=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2)+Copy(DateToStr(DM1.FechaSys),1,2);
      FEgrxFaltFisico.edtImporte.Text:=floattostrf( DM1.Valores(dbeDevBov.Text) - DM1.Valores(dtgValor.ColumnByName('cdsMonto').FooterValue), ffNumber,12,2) ;
      FEgrxFaltFisico.Showmodal;
   Finally
      FEgrxFaltFisico.Free;
      Z1bbtnRep01Click(Self);
   End;

end;

procedure TfConcDes.ActGrids;
VAR
   xImporte01, xImporte02: Currency;
   xSQL, xSQL2: STRING;

   PROCEDURE addIngresoEgreso(ICds: TClientDataSet; IId: STRING; IIdDes: STRING; IImporte: STRING);
   BEGIN
      ICds.Append;
      ICds.FieldByName('ID').AsString := IId;
      ICds.FieldByName('IDDES').AsString := IIdDes;
      ICds.FieldByName('IMPORTE').AsString := IImporte;
      ICds.Post;
   END;

   FUNCTION dateToStrNumber(ICad: STRING): STRING;
   BEGIN
      Result := MidStr(ICad, 7, 10) + MidStr(ICad, 4, 2) + MidStr(ICad, 1, 2);
   END;
BEGIN

// Control de Cierre
  If (DM1.NivelUsuario(xUser) >= 2) And (DM1.xOfiDes = '01') Then
      Begin
         If Length(Trim(DBLUsuarios.Text))=0 Then
            Begin
                MessageDlg('DEBE SELECCIONAR UN CAJERO !!!', mtError, [mbOk], 0);
                Exit;
            End;
      End;

   xPuedeActivarBotonGrabar := true;
   IF dateToStrNumber(dpkFecOpe.Text) > dateToStrNumber(DateToStr(DM1.FechaSys)) THEN
      BEGIN
         showmessage('La fecha máxima que puede procesar es : ' + DateToStr(DM1.FechaSys));
         xPuedeActivarBotonGrabar := false;
      END;

   IF (DM1.NivelUsuario(DM1.wUsuario) >= 2) AND (DM1.xOfiDes = '01') THEN
       BEGIN
          xUser := DM1.wUsuario;
          DM1.wUsuario := DBLUsuarios.Text;
       END
   ELSE
       DBLkOfiDes.Text := DM1.xOfiDes;


   Screen.Cursor := crHourglass;
   xSQL := 'SELECT USUARIO, FECTRANS, MONASIGN, FECANUL, ANULADO, OFDESID, HREG, NVL(TIP_ASIGN_ID,''BOV'') TIP_ASIGN_ID, USUANUL '
      + '  FROM CAJA900 '
      + ' WHERE USUARIO=' + QuotedStr(DM1.wUsuario)
      + '   AND FECTRANS=' + QuotedStr(dpkFecOpe.Text)
      + '   AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
   + ' ORDER BY HREG';
   crgGrid(xSQL);

   If dtgValor.DataSource.DataSet.RecordCount = 0 Then crgDenom;

   xSQL := 'SELECT USUARIO, FECTRANS, OFDESID, '
      + '       NVL(SUM(MONASIGN),0) MONASIGN, '
      + '       NVL(SUM(MONASIGN_BOV),0) MONASIGN_BOV, '
      + '       NVL(SUM(MONASIGN_REM),0) MONASIGN_REM,'
      + '       NVL(SUM(MONCUOT),0) MONCUOT, NVL(SUM(MONAPOR),0) MONAPOR, '
      + '       NVL(SUM(MONSER),0) MONSER, NVL(SUM(MONSERDOL),0) MONSERDOL, '
      + '       NVL(SUM(MONDEPCTA),0) MONDEPCTA, NVL(SUM(MONDESEM),0) MONDESEM, NVL(SUM(MONDEVOL),0) MONDEVOL, '
      + '       NVL(SUM(MONDEVAPO),0) MONDEVAPO, NVL(SUM(MONMOVI),0) MONMOVI, NVL(SUM(MONOTROS),0) MONOTROS, NVL(SUM(MONDEVFSC),0) MONDEVFSC,NVL(SUM(MONDEVEXCFSC),0) MONDEVEXCFSC '
      + '       ,NVL(SUM(MONDEPBNGF),0) MONDEPBNGF '
      + '       ,NVL(SUM(MONREDREC),0) MONREDREC '
      + ' FROM CAJA902 A '
      + 'WHERE USUARIO = ' + QuotedStr(DM1.wUsuario)
      + '  AND FECTRANS = ' + QuotedStr(dpkFecOpe.Text)
      + '  AND OFDESID = ' + QuotedStr(DBLkOfiDes.Text)
      + ' GROUP BY USUARIO, FECTRANS, OFDESID';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   IF DM1.cdsQry6.RecordCount > 0 THEN
   BEGIN
      BitCerrarCajas.Enabled := False;

      //INGRESOS
      xIMtoAsignado_BOV := DM1.cdsQry6.fieldbyname('MONASIGN_BOV').AsFloat+DM1.cdsQry6.fieldbyname('MONASIGN').AsFloat;

      if ((DM1.cdsQry6.fieldbyname('MONASIGN_BOV').AsFloat+DM1.cdsQry6.fieldbyname('MONASIGN_REM').AsFloat)>0) then
      begin
         xIMtoAsignado_BOV := DM1.cdsQry6.fieldbyname('MONASIGN_BOV').AsFloat;
         xIMtoAsignado_REM := DM1.cdsQry6.fieldbyname('MONASIGN_REM').AsFloat;
      end
      else
      begin
         xIMtoAsignado_BOV := DM1.cdsQry6.fieldbyname('MONASIGN').AsFloat;
         xIMtoAsignado_REM := 0.0;
      end;

      //VARIABLE DEL IMPORTE DEVUELTO AL FSC
      xIMtoCuo    := DM1.cdsQry6.fieldbyname('MONCUOT').AsFloat;
      xIMtoApo    := DM1.cdsQry6.fieldbyname('MONAPOR').AsFloat;
      xIMtoSer    := DM1.cdsQry6.fieldbyname('MONSER').AsFloat;
      xIMtoSerDol := DM1.cdsQry6.fieldbyname('MONSERDOL').AsFloat;
      xImpDevFSC  := DM1.cdsQry6.fieldbyname('MONDEVFSC').AsFloat;

      //EGRESOS
      xEMtoDepCta := DM1.cdsQry6.fieldbyname('MONDEPCTA').AsFloat;
      xEMtoDesem  := DM1.cdsQry6.fieldbyname('MONDESEM').AsFloat;
      xEMtoDev    := DM1.cdsQry6.fieldbyname('MONDEVOL').AsFloat;
      xEDevApo    := DM1.cdsQry6.fieldbyname('MONDEVAPO').AsFloat;
      //VARIABLE DE DEVOLUCION DE EXCESO DEL FSC
      xEDevExcFSC := DM1.cdsQry6.fieldbyname('MONDEVEXCFSC').AsFloat;

      // se suma el monmovi con el monotros, porque antes se guardaba en el monotros y ahora se guarda en monmovi, entonces
      // como es uno o es otro, se suman para siempre mostrar lo correcto
      xEMonMovi := DM1.cdsQry6.fieldbyname('MONMOVI').AsFloat + DM1.cdsQry6.fieldbyname('MONOTROS').AsFloat;

      //Inicio HPC_201703_CAJ: nuevo concepto de egreso
      xDeposiBNGesFon := DM1.cdsQry6.fieldbyname('MONDEPBNGF').AsFloat;
      //Fin HPC_201703_CAJ

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      xRedondeoCuotas := DM1.cdsQry6.fieldbyname('MONREDREC').AsFloat;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      bitGraCie.Enabled := False;
      BitPrint.SetFocus;
   END
   ELSE
   BEGIN
      BitCerrarCajas.Enabled := (DM1.NivelUsuario(xUser) = 3);

      // Inicio: HPC_202504_CAJ
      // IF DM1.Valores(dtgDetAsig.ColumnByName('MONASIGN').FooterValue) = 0 THEN
      // BEGIN
      //    IF (DM1.NivelUsuario(xUser) >= 2) AND (DM1.xOfiDes = '01') THEN DM1.wUsuario := xUser;
      //    Screen.Cursor := crDefault;
      //    MessageDlg('Falta Ingresar El Monto Asignado ..!', mtError, [mbOk], 0);
      //    Exit;
      // END;
      // Fin: HPC_202504_CAJ

      xSQL2 := 'SELECT FECPAGO, USUPAGO, NVL(SUM(IMPMOVSOL),0) IMPMOVSOL, NVL(SUM(IMPSERSOL),0) IMPSERSOL, NVL(SUM(IMPSERDOL),0) IMPSERDOL '
         + '  FROM ( '
         //Movilidades
         + '          SELECT A.CIAID, A.NUMERO, B.MONPAG IMPMOVSOL, 0 IMPSERSOL, 0 IMPSERDOL, '
         + '                 TRUNC(B.FECPAGO) FECPAGO, B.USUPAGO '
         + '            FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B '
         + '           WHERE A.CIAID = B.CIAID(+) '
         + '             AND A.NUMERO = B.NUMERO(+) '
         + '             AND B.MONPAG > 0 '
         + '             AND TRUNC(A.FECPAGO) = ' + QuotedStr(dpkFecOpe.Text) + ' '
         + '             AND A.USUPAGO = ' + QuotedStr(DM1.wUsuario) + ' '
         + '           UNION ALL '
         //Servicios
         + '          SELECT CIAID, CCNODOC, 0 IMPMOVSOL, '
         + '                 CASE WHEN A.TMONID=''N'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERSOL, '
         + '                 CASE WHEN A.TMONID=''D'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERDOL, '
         + '                 A.CCFEMIS, A.NCOUSER '
         + '            FROM CXC303 A '
         + '           WHERE A.CIAID=''02'' '
         + '             AND A.NCOESTADO in (''C'') '
         + '             AND CCFEMIS = ' + QuotedStr(dpkFecOpe.Text)
         + '             AND A.NCOUSER = ' + QuotedStr(DM1.wUsuario) + ' '
         + '        ) A, CAJA902 B '
         + '  WHERE TRUNC(FECPAGO) = B.FECTRANS(+) '
         + '    AND USUPAGO = USUARIO(+) '
         + '  GROUP BY FECPAGO, USUPAGO '
         + '  ORDER BY FECPAGO';

      xSQL2 := 'SELECT FECPAGO, USUPAGO, NVL(SUM(IMPMOVSOL),0) IMPMOVSOL, '
         + '           NVL(SUM(IMPSERSOL),0) IMPSERSOL, NVL(SUM(IMPSERDOL),0) IMPSERDOL '
         + '  FROM ( '
         //Movilidades
         + '          SELECT A.CIAID, A.NUMERO, B.MONPAG IMPMOVSOL, 0 IMPSERSOL, 0 IMPSERDOL, '
         + '                 TRUNC(B.FECPAGO) FECPAGO, B.USUPAGO '
         + '            FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B '
         + '           WHERE A.CIAID = B.CIAID(+) '
         + '             AND A.NUMERO = B.NUMERO(+) '
         + '             AND B.MONPAG > 0 '
         + '             AND TRUNC(A.FECPAGO) = ' + QuotedStr(dpkFecOpe.Text) + ' '
         + '             AND A.USUPAGO = ' + QuotedStr(DM1.wUsuario) + ' '
         + '           UNION ALL '
         //Servicios
         + '          SELECT CIAID, CCNODOC, 0 IMPMOVSOL, '
         + '                 CASE WHEN A.TMONID=''N'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERSOL, '
         + '                 CASE WHEN A.TMONID=''D'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERDOL, '
         + '                 A.CCFEMIS, A.NCOUSER '
         + '            FROM CXC303 A '
         + '           WHERE A.CIAID=''02'' '
         + '             AND A.NCOESTADO in (''C'') '
         + '             AND CCFEMIS = ' + QuotedStr(dpkFecOpe.Text)
         + '             AND A.NCOUSER = ' + QuotedStr(DM1.wUsuario) + ' '
         + '        )'
         + '  GROUP BY FECPAGO, USUPAGO '
         + '  ORDER BY FECPAGO';

      DM1.cdsNieto.Close;
      DM1.cdsNieto.DataRequest(xSQL2);
      DM1.cdsNieto.Open;

      //ingresos
      xIMtoAsignado_BOV := crgValor('MONASIGN', 'CAJA900', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND ANULADO IS NULL  AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+ ' AND NVL(TIP_ASIGN_ID,''BOV'')=''BOV''');
      xIMtoAsignado_REM := crgValor('MONASIGN', 'CAJA900', 'FECTRANS=' + QuotedStr(dpkFecOpe.Text) + ' AND ANULADO IS NULL  AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+ ' AND NVL(TIP_ASIGN_ID,''BOV'')=''REM''');

      xIMtoCuo := crgValor('CREMTOCOB', 'CRE310', 'CREFPAG=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGID=''02'' AND CREESTID<>''13'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
      xIMtoApo := crgValor('TRANSMTO', 'APO301', 'TRANSFOPE=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGOID=''02'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text));
      xIMtoSer := DM1.cdsNieto.FieldByName('IMPSERSOL').AsFloat;
      xIMtoSerDol := DM1.cdsNieto.FieldByName('IMPSERDOL').AsFloat;
      //VARIABLE DE PAGO DEVUELTO AL FSC
      xImpDevFSC:=crgValor('IMP_COB_DEU', 'COB_FSC_PAGOS_AL_FSC','FEC_CRE_COB_FSC='+QuotedStr(dpkFecOpe.Text)+' AND FORPAGID=''02'' AND EST_COB_COD NOT IN (''13'',''04'') AND USU_COB_DEU='+QuotedStr(DM1.wUsuario));

      //EGRESOS
      xEMtoDepCta := MonDeposito(dpkFecOpe.Text, DM1.wUsuario);
      xEMtoDesem := crgValor('MONTOSOL', 'DESEFE', 'FECPAGO=' + QuotedStr(dpkFecOpe.Text) + ' AND ANULADO<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text));
      xEMtoDev := crgValor('MONTOSOL', 'DES_DEV_EFE', 'FECDES=' + QuotedStr(dpkFecOpe.Text) + ' AND ANULADO<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text));
      xEDevApo := crgValor('MONTOSOL', 'DES_DEV_APO_EFE', 'FECDES=' + QuotedStr(dpkFecOpe.Text) + ' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text));
      //VARIABLE DE DEVOLUCIONDE EXCESOS DEL FSC
      xEDevExcFSC:= crgValor('MONTOSOL', 'COB_DEV_EXC_FSC', 'FECDES=' + QuotedStr(dpkFecOpe.Text) + ' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text));
      xEMonMovi := DM1.cdsNieto.FieldByName('IMPMOVSOL').AsFloat;

      //Inicio HPC_201703_CAJ: nuevo concepto de egreso
      xDeposiBNGesFon := crgValor('MONPAG', 'CAJA_SOL_DES_CAB', 'CIAID = ''02'' AND FPAGOID=''16'' AND ESTADO=''SD-PAG'' AND USUCONTA=' + QuotedStr(DM1.wUsuario) + ' AND TRUNC(FECRECBAN,''DD'') =' + QuotedStr(dpkFecOpe.Text));
      //Fin HPC_201703_CAJ


// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      xSQL2:='SELECT NVL(SUM(REDONDEO),0) REDONDEO FROM ( '
            +  'SELECT USUARIO, NROOPE, FOPERAC, SUM(CREMTOCOB), '
            +         'TRUNC(SUM(CREMTOCOB),1), SUM(CREMTOCOB)-TRUNC(SUM(CREMTOCOB),1) REDONDEO '
            +   ' FROM CRE310 A '
            +  ' WHERE CREFPAG='+QuotedStr(dpkFecOpe.Text)+' AND USUARIO='+QuotedStr(DM1.wUsuario)
            +    ' AND FORPAGID=''02'' AND CREESTID<>''13'' AND OFDESID='+QuotedStr(DBLkOfiDes.Text)
            +  ' GROUP BY USUARIO, NROOPE, FOPERAC '
            +' union all '
            +  'SELECT USUARIO, TRANSNOPE, TRANSFOPE FECPAGO, sum(TRANSMTO), '
            +         'TRUNC(SUM(TRANSMTO),1) REC_REDONDEO, '
            +         'SUM(TRANSMTO) - TRUNC(SUM(TRANSMTO),1) REC_DESCUENTO '
            +   ' FROM APO301 '
            +  ' WHERE TRANSFOPE=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGOID=''02'' '
            +    ' AND USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
            +  ' GROUP BY USUARIO, TRANSNOPE, TRANSFOPE '

            +' UNION ALL  '
            +  'SELECT USU_COB_DEU, NROOPE, FEC_CRE_COB_FSC FECPAGO, IMP_COB_DEU TRANSMTO, '
            +   'TRUNC(IMP_COB_DEU,1) REC_REDONDEO, '
            +   'IMP_COB_DEU -  TRUNC(IMP_COB_DEU,1) REC_DESCUENTO '
            + ' FROM COB_FSC_PAGOS_AL_FSC '
            +' WHERE FEC_CRE_COB_FSC=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGID=''02'' '
            +  ' AND EST_COB_COD NOT IN (''13'',''04'') '
            +  ' AND USU_COB_DEU=' + QuotedStr(DM1.wUsuario)
            +  ' AND IMP_COB_DEU-TRUNC(IMP_COB_DEU,1)> 0 '

            +' union all '
            +  'SELECT USUARIO, CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DESEFE '
            +' WHERE FECPAGO=' + QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
            +  ' AND CODOFI =' + QuotedStr(DBLkOfiDes.Text)
            +  ' AND (CEIL(MONTOSOL * 10) / 10) -  MONTOSOL>0 '
            +' union all '
            +  'SELECT USUARIO, CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DES_DEV_EFE '
            +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DM1.wUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
            +' union all '
            +  'SELECT USUARIO, ASONUMDEV CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DES_DEV_APO_EFE '
            +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DM1.wUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
            +' union all '
            +  'SELECT USUARIO, ASONUMDEV CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM COB_DEV_EXC_FSC '
            +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DM1.wUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)

            +' ) ';
      DM1.cdsRound.Close;
      DM1.cdsRound.DataRequest( xSQL2 );
      DM1.cdsRound.Open;
      xRedondeoCuotas:=DM1.cdsRound.FIELDBYNAME('REDONDEO').AsFloat;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

      If (DM1.NivelUsuario(xUser) >= 2) And (DM1.xOfiDes = '01') Then
         bitGraCie.Visible := False
      Else
          Begin
             If dateToStrNumber(dpkFecOpe.Text) <> dateToStrNumber(DateToStr(DM1.FechaSys)) Then
                showmessage('La fecha seleccionada necesita un Cierre Extraordinario ! ')
             Else
               Begin
                  bitGraCie.Enabled := xPuedeActivarBotonGrabar;
                  If bitGraCie.Enabled Then bitGraCie.SetFocus;
               End;
          End;
   END;


   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''DEP'' '
        + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xDepositos:=DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat;

   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''REM'' '
        + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xDeposiRem:=DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat;

// Devoluciones a Boveda
   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''BOV'' '
        + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xDevBoveda:=DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat;

// Ingreso Sobrante Fisico
   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''ISF'' '
        + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xISF:=DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat;

// Egreso Faltante Físico
   xSQL:='select NVL(sum(IMPORTE),0) IMPORTE '
        +'from CAJ_REG_DEP_REM '
        +'WHERE TIP_TRAN=''EFF'' '
        + ' AND USUARIO=' + QuotedStr(DM1.wUsuario)
        + ' AND FECHA='   + QuotedStr(dpkFecOpe.Text)
        + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)+' and NVL(ANULADO,''N'')<>''S''';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xEFF:=DM1.cdsQry6.fieldbyname('IMPORTE').AsFloat;

   //INGRESOS
   cdsIngresos.EmptyDataSet;
   dtgIng.RefreshDisplay;

   addIngresoEgreso(cdsIngresos, '01', 'ASIGNADO - BOVEDA', floattostr(xIMtoAsignado_BOV));
   addIngresoEgreso(cdsIngresos, '02', 'ASIGNADO - REMESA', floattostr(xIMtoAsignado_REM));
   addIngresoEgreso(cdsIngresos, '03', 'CUOTAS PAGADAS', floattostr(xIMtoCuo));
   addIngresoEgreso(cdsIngresos, '04', 'APORTES PAGADOS', floattostr(xIMtoApo));
   addIngresoEgreso(cdsIngresos, '05', 'COBRANZA X SERVICIOS', floattostr(xIMtoSer));
   //ADICIONA AL CDS INGRESOS EL CONCEPTO DE DEVOLUCION AL FSC
   addIngresoEgreso(cdsIngresos,'06','DEVOLUCION AL FSC', floattostr(xImpDevFSC));

   addIngresoEgreso(cdsIngresos,'07','SOBRANTE FISICO', floattostr(xISF));

   xImporte01 := 0;
   cdsIngresos.First;
   WHILE NOT cdsIngresos.Eof DO
   BEGIN
      xImporte01 := xImporte01 + cdsIngresos.FieldByName('IMPORTE').AsCurrency;
      cdsIngresos.Next;
   END;
   TNumericField(cdsIngresos.FieldByName('IMPORTE')).DisplayFormat := '###,###,##0.#0';
   dtgIng.ColumnByName('IDDES').FooterValue := 'Total';
   dtgIng.ColumnByName('IMPORTE').FooterValue := FloatToStrF(xImporte01, ffNumber, 20, 2);

   //EGRESOS
   cdsEgresos.EmptyDataSet;
   addIngresoEgreso(cdsEgresos, '01', 'DEPOSITOS CUENTA AHORROS', floattostr(xEMtoDepCta));
   addIngresoEgreso(cdsEgresos, '02', 'DESEMBOLSO DE CREDITOS', floattostr(xEMtoDesem));
   addIngresoEgreso(cdsEgresos, '03', 'DEVOLUCIONES(CUOTAS)', floattostr(xEMtoDev));
   addIngresoEgreso(cdsEgresos, '04', 'DEVOLUCIONES(APORTES)', floattostr(xEDevApo));
   addIngresoEgreso(cdsEgresos, '05', 'MOVILIDAD/REPRESENTANTES', floattostr(xEMonMovi));
   //ADICIONA AL CDS LAS DEVOLUCIONES POR EXCESOS DEL FSC
   addIngresoEgreso(cdsEgresos, '06', 'DEVOLUCIONES(EXCESOS FSC)', floattostr(xEDevExcFsc));
   addIngresoEgreso(cdsEgresos, '07', 'DEPOSITOS BANCOS/REMESAS', floattostr(xDepositos+xDeposiRem));

   addIngresoEgreso(cdsEgresos, '08', 'DEVOLUCION BOVEDA', floattostr(xDevBoveda));
   addIngresoEgreso(cdsEgresos, '09', 'FALTANTE FISICO', floattostr(xEFF));

   //Inicio HPC_201703_CAJ: nuevo concepto de egreso
   addIngresoEgreso(cdsEgresos, '10', 'DEPOSITOS BN GESFON', floattostr(xDeposiBNGesFon));
   //Fin HPC_201703_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   addIngresoEgreso(cdsEgresos, '11', 'REDONDEO DINERARIO', floattostr(xRedondeoCuotas));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

//Inicio CAJ_202301_HPC
   {xSQL := 'SELECT SUM(NVL(REDONDEO,0)) REDONDEO, SUM(NVL(COMISION,0)) COMISION FROM CAJ_TRA_DET'
   +' WHERE FECDEPCTA = '+QuotedStr(dpkFecOpe.Text)+' AND USURES = '+QuotedStr(DM1.wUsuario);}
//MMUCHA 16.04.2025 CORREGIDO
   xSQL := ' SELECT SUM(NVL(COMISION,0)) COMISION, '
        +  ' SUM( '
        +  ' CASE '
        +  ' WHEN ROUND(B.MONTO,1)-B.MONTO > 0 THEN ROUND(B.MONTO,1)-B.MONTO '
        +  ' WHEN ROUND(B.MONTO,1)-B.MONTO = 0 THEN 0 '
        +  ' WHEN ROUND(B.MONTO,1)-B.MONTO < 0 THEN TRUNC(B.MONTO,1)+.1-B.MONTO '
        +  ' END) REDONDEO '
        +  ' FROM CAJ_TRA_DET B WHERE B.FECDEPCTA = '+QuotedStr(dpkFecOpe.Text)+' AND B.USURES = '+QuotedStr(DM1.wUsuario);
    
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xRedondeoDeposito := DM1.cdsQry.FieldByName('REDONDEO').AsFloat;
   xComisionDeposito := DM1.cdsQry.FieldByName('COMISION').AsFloat;
   addIngresoEgreso(cdsEgresos, '12', 'REDONDEO POR DEPOSITO EN CUENTA DE AHORROS',floattostr(xRedondeoDeposito));
   addIngresoEgreso(cdsEgresos, '13', 'COMISIÓN POR DEPOSITO EN CUENTA DE AHORROS', floattostr(xComisionDeposito));
//Fin CAJ_202301_HPC

   xImporte02 := 0;
   cdsEgresos.First;
   WHILE NOT cdsEgresos.Eof DO
   BEGIN
      xImporte02 := xImporte02 + cdsEgresos.FieldByName('IMPORTE').AsCurrency;
      cdsEgresos.Next;
   END;
   TNumericField(cdsEgresos.FieldByName('IMPORTE')).DisplayFormat := '###,###,##0.#0';
   dtgEgr.ColumnByName('IDDES').FooterValue := 'Total';
   dtgEgr.ColumnByName('IMPORTE').FooterValue := FloatToStrF(xImporte02, ffNumber, 20, 2);

   //TOTAL
   dbeDevBov.Text := FormatFloat('###,###,##0.#0', xImporte01 - xImporte02);

   IF (DM1.NivelUsuario(xUser) >= 2) AND (DM1.xOfiDes = '01') THEN DM1.wUsuario := xUser;

   CdsValor.First;
   CdsIngresos.First;
   CdsEgresos.First;
end;

procedure TfConcDes.bbtnSaleMonedeoClick(Sender: TObject);
begin
   mstDenom;
   pIngMonto.Visible := False;
end;

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
procedure TfConcDes.Detalle_inserta01(sLinea : String );
begin
  nOrden01:=nOrden01 + 1;
  DM1.cdsReporteDet01.Append;
  DM1.cdsReporteDet01.FieldByName('ORDEN').Value:=nOrden01;
  DM1.cdsReporteDet01.FieldByName('DETALLE').Value:=sLinea;
  DM1.cdsReporteDet01.Post;
end;
// Fin HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
procedure TfConcDes.Detalle_inserta02(sLinea : String );
begin
  nOrden02:=nOrden02 + 1;
  DM1.cdsReporteDet02.Append;
  DM1.cdsReporteDet02.FieldByName('ORDEN').Value:=nOrden02;
  DM1.cdsReporteDet02.FieldByName('DETALLE').Value:=sLinea;
  DM1.cdsReporteDet02.Post;
end;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
procedure TfConcDes.dtgEgrDblClick(Sender: TObject);
var
  xSQL : String;
  xUsuario : String;
begin
  if cdsEgresos.FieldByName('Id').AsString='11' then
  begin
     If DBLUsuarios.Text<>'' then
        xUsuario:=DBLUsuarios.Text
     else
        xUsuario:=DM1.wUsuario;

      xSQL:='SELECT ''ING'' TIPO,  ''CUOTAS'' ORIGEN, USUARIO, NROOPE, FOPERAC, '
           +  ' SUM(CREMTOCOB) REC_TOTAL, TRUNC(SUM(CREMTOCOB),1) REC_REDONDEO, '
           +  ' SUM(CREMTOCOB)-TRUNC(SUM(CREMTOCOB),1) REC_DESCUENTO '
           + ' FROM CRE310 A '
           +' WHERE CREFPAG='+QuotedStr(dpkFecOpe.Text)+' AND USUARIO='+QuotedStr(xUsuario)
           +  ' AND FORPAGID=''02'' AND CREESTID<>''13'' AND OFDESID='+QuotedStr(DBLkOfiDes.Text)
           +' GROUP BY USUARIO, NROOPE, FOPERAC '
           +' HAVING SUM(CREMTOCOB)-TRUNC(SUM(CREMTOCOB),1)>0 '
           +' UNION ALL  '
           +  'SELECT ''ING'' TIPO, ''APORTES'' ORIGEN, USUARIO, TRANSNOPE, TRANSFOPE FECPAGO, SUM(TRANSMTO) TRANSMTO, '
           +   'TRUNC(SUM(TRANSMTO),1) REC_REDONDEO, '
           +   'SUM(TRANSMTO) -  TRUNC(SUM(TRANSMTO),1) REC_DESCUENTO '
           + ' FROM APO301 '
           +' WHERE TRANSFOPE=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGOID=''02'' '
           +  ' AND USUARIO=' + QuotedStr(xUsuario) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
           +' GROUP BY USUARIO, TRANSNOPE, TRANSFOPE '
           +' HAVING SUM(TRANSMTO)-TRUNC(SUM(TRANSMTO),1)>0 '
           +' UNION ALL  '
           +  'SELECT ''ING'' TIPO, ''F.S.C.'' ORIGEN, USU_COB_DEU, NROOPE, FEC_CRE_COB_FSC FECPAGO, IMP_COB_DEU TRANSMTO, '
           +   'TRUNC(IMP_COB_DEU,1) REC_REDONDEO, '
           +   'IMP_COB_DEU -  TRUNC(IMP_COB_DEU,1) REC_DESCUENTO '
           + ' FROM COB_FSC_PAGOS_AL_FSC '
           +' WHERE FEC_CRE_COB_FSC=' + QuotedStr(dpkFecOpe.Text) + ' AND FORPAGID=''02'' '
           +  ' AND EST_COB_COD NOT IN (''13'',''04'') '
           +  ' AND USU_COB_DEU=' + QuotedStr(xUsuario)
           +  ' AND IMP_COB_DEU-TRUNC(IMP_COB_DEU,1)> 0 '

           +' UNION ALL  '

           +'SELECT ''EGR'' TIPO, ''DESEMBOLSO'' ORIGEN, USUARIO, DOCUMENTO, FECPAGO, MONTOSOL, '
           +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
           +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
           + ' FROM DESEFE '
           +' WHERE FECPAGO='+QuotedStr(dpkFecOpe.Text)+' AND ANULADO<>''S'' AND FLGDES=''S'' '
           +  ' AND USUARIO=' + QuotedStr(xUsuario)
// Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
           +  ' AND CODOFI='+ QuotedStr(DBLkOfiDes.Text) 
// fin    HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
           +  ' AND (CEIL(MONTOSOL * 10) / 10) -  MONTOSOL>0'
           +' UNION ALL  '
           +  'SELECT ''EGR'' TIPO, ''DEV.CUOTAS'' ORIGEN, USUARIO, DOCUMENTO, FECPAGO, MONTOSOL, '
           +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
           +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
           + ' FROM DES_DEV_EFE '
           +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
           +  ' AND USUARIO = '+ QuotedStr(xUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
           +' UNION ALL  '
           +  'SELECT ''EGR'' TIPO, ''DEV.APORTES'' ORIGEN, USUARIO, DOCUMENTO, FECPAGO, MONTOSOL, '
           +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
           +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
           + ' FROM DES_DEV_APO_EFE '
           +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
           +  ' AND USUARIO = '+ QuotedStr(xUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
           +' UNION ALL  '
           +  'SELECT ''EGR'' TIPO, ''DEV.FSC'' ORIGEN, USUARIO, DOCUMENTO, FECPAGO, MONTOSOL, '
           +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
           +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
           + ' FROM COB_DEV_EXC_FSC '
           +' WHERE FECDES  = '+QuotedStr(dpkFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
           +  ' AND USUARIO = '+ QuotedStr(xUsuario) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
           +' ORDER BY TIPO DESC, ORIGEN, 3 ';

      DM1.cdsRound.Close;
      DM1.cdsRound.DataRequest( xSQL );
      DM1.cdsRound.Open;

      Try
        FRedondeo:= TFRedondeo.Create(self);
        FRedondeo.ShowModal;
      Finally
        FRedondeo.Free;
      End;
  end;
end;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
//INICIO CAJ_202201_HPC
procedure TfConcDes.btnapecajextClick(Sender: TObject);
begin
//Inicio CAJ_202301_HPC
   If DM1.NivelUsuario(DM1.wUsuario) < 3 Then
   Begin
      MessageDlg('No cuenta con autorización para realizar una apertura extraordinaria de caja.', mtError, [mbOk], 0);
      Exit;
   End;
//Fin CAJ_202301_HPC
   Try
      Fapeextcaj := TFapeextcaj.create(self);
      Fapeextcaj.Showmodal;
   Finally
      Fapeextcaj.Free;
   End;
end;
//FIN CAJ_202201_HPC
//Inicio CAJ_202301_HPC
procedure TfConcDes.dpkFecOpeExit(Sender: TObject);
begin
   CargarCajeros();
end;
//Fin CAJ_202301_HPC

END.


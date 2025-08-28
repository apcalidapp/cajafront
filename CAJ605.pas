////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ605.pas
// Formulario              : FDepCuenta
// Fecha de Creación       : 01/01/2010
// Autor                   : Eduardo Alva
// Objetivo                : Depositos en Cuentas de Ahorro
/////////////////////////////////////////////////////////////////////////////////////////////////////
// Actualizaciones      :                                                                          //
// HPP_200903_CAJ       : los cambios indicados como HPP_200903_CAJ (HPP_200901_CAJ)               //
//                        es para reestablecer los cambios asignados en HPP_200901_CAJ             //
//                        se omitió por error en HPP_200902_CAJ                                    //
// HPP_200910_CAJ -     : CONTROL DE FORMA DE DESEMBOLSO                                           //
// HPP_201108_CAJ -     : Se Adiciona el flag para indicar que es una devolucion de exceso de FSC  //
// HPC_201303_CAJ -     : Añadir depositos en cuenta por beneficios                                //
// SPP_201303_CAJ       : Se realiza el pase a producción a partir del HPC_201303_CAJ              //
/////////////////////////////////////////////////////////////////////////////////////////////////////

Unit CAJ605;

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, fcButton, fcImgBtn, fcShapeBtn, Grids, Wwdbigrd, Wwdbgrid,
   StdCtrls, Buttons, Db, ppStrtch, ppMemo, ppCtrls, ppBands, ppVar,
   ppPrnabl, ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDB,
   ppDBPipe, Mask, wwdbedit, Wwdbspin;

Type
   TfDepCuenta = Class(TForm)
      z2bbtnSalir: TfcShapeBtn;
      dtgCabOfi: TwwDBGrid;
      dtgDetOfi: TwwDBGrid;
      BitOrdPago: TBitBtn;
      dtgDetAso: TwwDBGrid;
      BitPrint: TBitBtn;
      DbDetRP: TppDBPipeline;
      RpDetRP: TppReport;
      ppHeaderBand9: TppHeaderBand;
      ppLabel134: TppLabel;
      ppLabel135: TppLabel;
      ppLabel146: TppLabel;
      ppLine29: TppLine;
      ppLine30: TppLine;
      ppLabel147: TppLabel;
      ppLabel148: TppLabel;
      ppSystemVariable5: TppSystemVariable;
      xwppLblFecha: TppLabel;
      lblNroOfiRP: TppLabel;
      ppLabel151: TppLabel;
      ppLabel152: TppLabel;
      ppLabel153: TppLabel;
      ppLabel149: TppLabel;
      ppDetailBand9: TppDetailBand;
      ppDBText18: TppDBText;
      ppDBText19: TppDBText;
      ppDBText20: TppDBText;
      ppDBText21: TppDBText;
      ppFooterBand9: TppFooterBand;
      ppSummaryBand6: TppSummaryBand;
      ppDBCalc11: TppDBCalc;
      ppDBCalc12: TppDBCalc;
      ppLabel154: TppLabel;
      ppLabel155: TppLabel;
      ppLine31: TppLine;
      ppLine32: TppLine;
      ppLabel156: TppLabel;
      ppLabel157: TppLabel;
      ppLabel158: TppLabel;
      mTextSoles: TppMemo;
      lblOrdPago: TppLabel;
      BitMostrar: TBitBtn;
      lblOficio: TLabel;
      lblOrdPag: TLabel;
      BitAsigna: TBitBtn;
      ppLblCajero: TppLabel;
      ppLblUsuario: TppLabel;
      ppLine1: TppLine;
      Label1: TLabel;
      dbsAno: TwwDBSpinEdit;
    ppDBText1: TppDBText;

      Procedure z2bbtnSalirClick(Sender: TObject);
      Procedure BitOrdPagoClick(Sender: TObject);
      Procedure dtgCabOfiRowChanged(Sender: TObject);
      Procedure dtgDetOfiRowChanged(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure BitPrintClick(Sender: TObject);
      Procedure BitMostrarClick(Sender: TObject);
      Procedure BitAsignaClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure dbsAnoChange(Sender: TObject);
   Private
    { Private declarations }
      Function GnrOrdPag: String;
      Procedure MstDetOrd(xNrOficio: String);
      Procedure MstDetAso(xNrOficio, xOrdenPag: String);
      Procedure SumaGrid(xGrid: Integer);
      Procedure LimpiaGrid;
   Public
    { Public declarations }
   End;

Var
   fDepCuenta: TfDepCuenta;

Implementation


Uses CAJDM1, CAJ606;

{$R *.dfm}

Procedure TfDepCuenta.z2bbtnSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfDepCuenta.BitOrdPagoClick(Sender: TObject);
Var
   xSQL, xNroOfi, xNroOrd, xAsoId, xCredid, xTipDes, xModuloId: String;
   xCantOrd: Real;
   xCount, Boton: Integer;
Begin
   If dtgCabOfi.DataSource.DataSet.RecordCount = 0 Then Exit;

   xNroOfi := DM1.cdsOfDes.FieldByName('NOFID').AsString;
   xTipDes := DM1.cdsOfDes.FieldByName('TIPDESEID').AsString;
   xModuloId := DM1.cdsOfDes.FieldByName('MODULOID').AsString;

   xSQL := 'SELECT ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,ASONCTA,ASODNI,'
         + '       NROFICIO,TIPDESEID,USUARIO,HREG '
         + '  FROM CAJ_TRA_DET '
         + ' WHERE NROFICIO =' + QuotedStr(xNroOfi)
         + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text);

   If DM1.CountReg(xSQL) > 0 Then
   Begin
      MessageDlg('ORDEN DE PAGO YA FUE GENERADA PARA ESTE OFICIO!!! ', mtError, [mbOk], 0);
      Exit;
   End;

   Boton := Application.MessageBox('¿Está Seguro De Generar Las ORDENES DE PAGO?', 'Sistema De Caja', MB_YESNO + MB_ICONQUESTION);
   If Boton = ID_YES Then
   Begin

      If ((xTipDes = '17') OR (xTipDes = '19')) And (xModuloId = 'CRE') Then
      Begin
         xSQL := 'INSERT INTO CAJ_TRA_DET(ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,ASONCTA,ASODNI, '
               + '                        NROFICIO,TIPDESEID,USUARIO,HREG) '
               + 'SELECT ASOID,CREDID,SUBSTR(ASOAPENOM,1,60),CREFOTORG,CREMTOGIR,CRENUMCTA,ASODNI,'
               + '       NROFICIO,TIPDESEID,' + QuotedStr(DM1.wUsuario) + ',SYSDATE  '
               + '  FROM CRE301 '
               + ' WHERE NROFICIO=' + QuotedStr(xNroOfi) + ' AND CREESTID<>''13'' '
               + '   AND TIPDESEID = '+QuotedStr(xTipDes)
               + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text);
      End
      Else
         If (xTipDes = '06') And (xModuloId = 'COB') Then
         Begin
            xSQL := 'INSERT INTO CAJ_TRA_DET(ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,ASONCTA,ASODNI, '
                  + '                        NROFICIO,TIPDESEID,USUARIO,HREG,FLGFSC) '
                  + 'SELECT ASOID,ASONUMDEV,SUBSTR(ASOAPENOM,1,60),ASOFECDEV,ASOMONDEV,ASOCTAAHO,ASODNI,'
                  + QuotedStr(xNroOfi) + ',TIPDESEID,' + QuotedStr(DM1.wUsuario) + ',SYSDATE,FLGFSC  FROM MDEVCAB ' +
                     'WHERE DOCOFI=' + QuotedStr('0' + Copy(xNroOfi, 1, 5)) + ' AND ASOANODEV=' + QuotedStr(Copy(xNroOfi, 6, 4)) + ' AND  TIPDESEID IN (''06'') ';

         End
         Else
            If (xTipDes = '06') And (xModuloId = 'APO') Then
            Begin
               xSQL := 'INSERT INTO CAJ_TRA_DET   ' +
                  '(ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,ASONCTA,ASODNI, ' +
                  'NROFICIO,TIPDESEID,USUARIO,HREG) ' +
                  'SELECT A.ASOID,DEVID,B.ASOAPENOM,TO_DATE(TRANSFOPE),TRANSMTO, B.ASONCTA,B.ASODNI,NROFICIO,TIPDESEID,A.USUARIO,SYSDATE FROM APO311 A,APO201 B WHERE NROFICIO=' + QuotedStr(xNroOfi) + ' AND A.ASOID=B.ASOID  ';
            // Inicio: SPP_201303_CAJ            
            End
            Else
                // Añadir depositos en cuenta por beneficios
                If (xTipDes = '19') And (xModuloId = 'PRE') Then
                Begin
                    xSQL:='INSERT INTO CAJ_TRA_DET(ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,  '+
                          'ASONCTA,ASODNI,NROFICIO,TIPDESEID,USUARIO,HREG,FLGFSC)    '+
                          'SELECT A.ASOID, A.PVSLBENNR, B.PVSNOMBRE, A.PVSLFECBE, B.PVSLSALDO, B.PVSLNCTA, B.PVSLDNIBEN,  '+
                          'B.PVSLNOFC, B.FORPAGOID, '+QuotedStr(DM1.wUsuario)+', SYSDATE, NULL FROM PVS306 A, PVS307 B   '+
                          'WHERE B.PVSLNOFC = '+ QuotedStr(xNroOfi)+'  '+
                          'AND A.PVSESTLIQ NOT IN (''04'',''13'') AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''FPG''  '+
                          'AND B.FLGVOUCHER = ''N'' AND B.FORPAGOID = ''19'' AND B.BANCOID = ''15'' ' ;

                End;
            // Fin: SPP_201303_CAJ

      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      xSQL := 'SELECT ASOID,CREDID,ASOAPENOM,CREFOTORG,MONTO,ASONCTA,ASODNI,NROFICIO,'
            + '       TIPDESEID,USUARIO,HREG '
            + '  FROM CAJ_TRA_DET '
            + ' WHERE NROFICIO=' + QuotedStr(xNroOfi)
            + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         xCount := 0;
         xNroOrd := GnrOrdPag;
         DM1.cdsQry.First;
         While Not DM1.cdsQry.Eof Do
         Begin
            xCount := xCount + 1;
            xAsoId := DM1.cdsQry.FieldByName('ASOID').AsString;
            xCredid := DM1.cdsQry.FieldByName('CREDID').AsString;
            xSQL := 'UPDATE CAJ_TRA_DET '
                  + '   SET NUMORDPAG=' + QuotedStr(xNroOrd) + ','
                  + '       FECORDPAG=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' '
                  + ' WHERE ASOID    =' + QuotedStr(xAsoId)
                  + '   AND CREDID   =' + QuotedStr(xCredid)
                  + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text);
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            DM1.cdsQry.Next;
         End;

         If ((xTipDes = '17') OR (xTipDes = '19')) And (xModuloId = 'CRE') Then
            xSQL := 'UPDATE CRE203 '
                  + '   SET OFIESTADO=''PROCESADO'' '
                  + ' WHERE NOFID=' + QuotedStr(xNroOfi)
                  + '   AND CREANO=' + QuotedStr(DM1.cdsOfDes.FieldByName('CREANO').AsString)
         Else
            If (xTipDes = '06') And (xModuloId = 'COB') Then
               xSQL := 'UPDATE MDEVOFI '
                     + '   SET OFIESTADO=''PROCESADO'' '
                     + ' WHERE NUMOFI=' + QuotedStr('0' + Copy(xNroOfi, 1, 5))
                     + '   AND ANOOFI=' + QuotedStr(Copy(xNroOfi, 6, 4))
            Else
               If (xTipDes = '06') And (xModuloId = 'APO') Then
                  xSQL := 'UPDATE APO209 '
                        + '   SET ESTADO=''PROCESADO'' '
                        + ' WHERE NOFID=' + QuotedStr(xNroOfi)
               // Inicio: SPP_201303_CAJ
                        + '   AND FECANO=' + QuotedStr(DM1.cdsOfDes.FieldByName('CREANO').AsString)
               Else
                     // Añadir depositos en cuenta por beneficios
                     If (xTipDes = '19') And (xModuloId = 'PRE') Then
                         xSQL:='UPDATE PVS203 SET OFIESTADO = ''PROCESADO'' WHERE '
                               +'NOFID = '+QuotedStr(xNroOfi)+' AND '
                               +'CREANO = '+QuotedStr(DM1.cdsOfDes.FieldByName('CREANO').AsString);

               // Fin: SPP_201303_CAJ
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      End;
      DM1.cdsQry.Close;
      MstDetOrd(xNroOfi);
   End;
End;

Function TfDepCuenta.GnrOrdPag: String;
Var
   xSQL: String;
Begin
   xSQL := 'SELECT NVL(MAX(NUMORDPAG),0) ORDPAG '
         + '  FROM CAJ_TRA_DET '
         + ' WHERE TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text);
   DM1.cdsQry3.Close;
   DM1.cdsQry3.DataRequest(xSQL);
   DM1.cdsQry3.Open;
   Result := Format('%.5d', [DM1.cdsQry3.FieldByName('ORDPAG').asInteger + 1]);
End;

Procedure TfDepCuenta.MstDetOrd(xNrOficio: String);
Var
   xSQL: String;
Begin
   xSQL := 'SELECT NUMORDPAG,FECORDPAG,COUNT(*) CANTIDAD,SUM(NVL(MONTO,0)) MONTO '
         + '  FROM CAJ_TRA_DET '
         + ' WHERE NROFICIO=' + QuotedStr(xNrOficio)
         + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text)
         + ' GROUP BY NUMORDPAG,FECORDPAG ';
   DM1.cdsPadre.Close;
   DM1.cdsPadre.DataRequest(xSQL);
   DM1.cdsPadre.Open;
   TNumericField(DM1.cdsPadre.fieldbyname('MONTO')).DisplayFormat := '###,##0.#0';
   TNumericField(DM1.cdsPadre.fieldbyname('CANTIDAD')).DisplayFormat := '###,##0';
   lblOficio.Caption := 'Según OFICIO N° : ' + Copy(xNrOficio, 5, 5);
   SumaGrid(0);

End;

Procedure TfDepCuenta.dtgCabOfiRowChanged(Sender: TObject);
Begin
   MstDetOrd(DM1.cdsOfDes.FieldByName('NOFID').AsString);
End;

Procedure TfDepCuenta.MstDetAso(xNrOficio, xOrdenPag: String);
Var
   xSQL: String;
Begin
   xSQL := 'SELECT ASOID,ASOAPENOM,MONTO,ASONCTA,ASODNI '
         + '  FROM CAJ_TRA_DET '
         + ' WHERE NROFICIO=' + QuotedStr(xNrOficio) + ' AND NUMORDPAG=' + QuotedStr(xOrdenPag)
         + '   AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text) + ' '
         + ' ORDER BY ASOAPENOM ';
   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;
   TNumericField(DM1.cdsHijo.fieldbyname('MONTO')).DisplayFormat := '###,##0.#0';
End;

Procedure TfDepCuenta.dtgDetOfiRowChanged(Sender: TObject);
Begin
   MstDetAso(DM1.cdsOfDes.FieldByName('NOFID').AsString, DM1.cdsPadre.FieldByName('NUMORDPAG').AsString);
   SumaGrid(1);
   lblOrdPag.Caption := 'Orden de Pago : ' + DM1.cdsPadre.fieldbyname('NUMORDPAG').AsString + ' - ' + DM1.cdsPadre.fieldbyname('FECORDPAG').AsString;
End;

Procedure TfDepCuenta.SumaGrid(xGrid: Integer);
Var
   xSQL: String;
   xCantidad: Integer;
   xMonto: Currency;
Begin
   Case xGrid Of
      0:
         Begin
            xCantidad := 0;
            xMonto := 0;
            DM1.cdsPadre.First;
            While Not DM1.cdsPadre.Eof Do
            Begin
               xMonto := xMonto + DM1.cdsPadre.fieldbyname('MONTO').AsCurrency;
               xCantidad := xCantidad + DM1.cdsPadre.fieldbyname('CANTIDAD').AsInteger;
               DM1.cdsPadre.Next;
            End;
            dtgDetOfi.ColumnByName('NUMORDPAG').FooterValue := 'Total ';
            dtgDetOfi.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', xMonto);
            dtgDetOfi.ColumnByName('CANTIDAD').FooterValue := FormatFloat('###,##0', xCantidad);
         End;
      1:
         Begin
            xCantidad := 0;
            xMonto := 0;
            DM1.cdsHijo.First;
            While Not DM1.cdsHijo.Eof Do
            Begin
               xMonto := xMonto + DM1.cdsHijo.fieldbyname('MONTO').AsCurrency;
               DM1.cdsHijo.Next;
            End;
            dtgDetAso.ColumnByName('ASOAPENOM').FooterValue := 'Total ';
            dtgDetAso.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', xMonto);
         End;
   End;
End;

Procedure TfDepCuenta.FormActivate(Sender: TObject);
Begin
   SumaGrid(0);
   SumaGrid(1);                
   dbsAno.Value := StrToInt(Copy(DateToStr(DM1.FechaSys), 7, 4));
   BitMostrarClick(BitMostrar);
End;

Procedure TfDepCuenta.BitPrintClick(Sender: TObject);
Var
   xSQL, xCodDes, xDocOfi, xAnoOfi, xNroOfi, xOrdenPag: String;
   xInt, xMonto: Real;
Begin
   If dtgDetAso.DataSource.DataSet.RecordCount = 0 Then Exit;
   xNroOfi := DM1.cdsOfDes.FieldByName('NOFID').AsString;
   xOrdenPag := DM1.cdsPadre.FieldByName('NUMORDPAG').AsString;
   xAnoOfi := DM1.cdsOfDes.FieldByName('CREANO').AsString;
   lblNroOfiRP.Caption := 'OFICIO N° : ' + DM1.cdsOfdes.FieldByName('NOFICIO').AsString + '-' + xAnoOfi + '-DM-BOV-' + DM1.cdsOfDes.fieldbyname('TIPDESEABR').AsString;
   lblOrdPago.Caption := 'Orden de Pago N° : ' + xOrdenPag + '-' + xAnoOfi;
   xwppLblFecha.Caption := 'Jesùs Marìa, ' + FormatDateTime('d "de" mmmm "del" yyyy', DM1.cdsOfdes.FieldByName('FECFIN').AsDateTime);
   xInt := Int(DM1.cdsPadre.fieldbyname('MONTO').AsCurrency);
   mTextSoles.Text := 'En Letras : (' + Trim(DM1.xIntToLletras(StrToInt(FloatToStr(xInt)), DM1.Valores(FloatToStr(DM1.cdsPadre.fieldbyname('MONTO').AsCurrency)))) + ')';
   xSQL := 'SELECT ASOID,ASOAPENOM,NVL(MONTO,0) MONTO,ASONCTA,ASODNI,CASE WHEN FLGFSC=''S'' THEN ''FSC'' ELSE '' '' END FLGFSC '
         + '  FROM CAJ_TRA_DET '
         + ' WHERE NROFICIO=' + QuotedStr(xNroOfi)
         + '  AND NUMORDPAG=' + QuotedStr(xOrdenPag)
         + '  AND TO_CHAR(CREFOTORG,''YYYY'')=' + QuotedStr(dbsAno.Text) + ' '
         + 'ORDER BY ASOAPENOM';
   DM1.cdsCredito.Close;
   DM1.cdsCredito.DataRequest(xSQL);
   DM1.cdsCredito.Open;

   xSQL := 'SELECT UPPER(USERNOM) USERNOM FROM USERTABLE WHERE USERID =' + QuotedStr(DM1.wUsuario);
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;

   ppLblUsuario.Text := 'ASIGNADO POR : ' + DM1.cdsQry6.fieldbyname('USERNOM').AsString;

   xSQL := 'SELECT USERID FROM CAJ_ASI_DEP_USU WHERE NROFICIO= ' + QuotedStr(xNroOfi) + 'AND  ORDPAGO= ' + QuotedStr(xOrdenPag);
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;

   ppLblCajero.Text := 'CAJERO ASIGNADO : ' + DM1.cdsQry6.fieldbyname('USERID').AsString;

   DM1.cdsQry6.Close;
   RpDetRP.Print;
   RpDetRP.Cancel;
End;

Procedure TfDepCuenta.BitMostrarClick(Sender: TObject);
Var
   xSQL: String;
Begin
   xSQL := 'SELECT A.NOFID,SUBSTR(A.NOFID,5,5) NOFICIO, A.FECINIC, A.FECFIN, A.MOVTOT,A.MONTO,A.MONDES,'
         + '       A.USUTRANS,A.FECTRANS,A.TIPDESEID,A.OFIESTADO,A.CREANO,A.CREMES,A.CREFDES,A.MODULOID, '
         + '       B.TIPDESEABR '
         + '  FROM CAJ_TRA_DEP A, CRE104 B  '
         + ' WHERE A.CREANO=' + QuotedStr(dbsAno.Text)
         + '   AND A.TIPDESEID = B.TIPDESEID '
         + ' ORDER BY A.FECTRANS DESC';

   DM1.cdsOfDes.Close;
   DM1.cdsOfDes.DataRequest(xSQL);
   DM1.cdsOfDes.Open;
   TNumericField(DM1.cdsOfDes.fieldbyname('MONTO')).DisplayFormat := '###,##0.#0';
   TNumericField(DM1.cdsOfDes.fieldbyname('MOVTOT')).DisplayFormat := '###,##0';
End;

Procedure TfDepCuenta.BitAsignaClick(Sender: TObject);
Var
   xSQL: String;
Begin
   If dtgDetOfi.DataSource.DataSet.RecordCount = 0 Then Exit;
   xSQL := 'SELECT USUARIO,USERNOM '
         + '  FROM CAJ_CON_APE_CIE A,TGE006 B '
         + ' WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys))
         + '   AND A.OFDESID=''01'' AND A.USUARIO=B.USERID AND CTLFAC=''D'' ';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQL);
   DM1.cdsQry2.Open;
   If DM1.cdsQry2.RecordCount = 0 Then
   Begin
      MessageDlg('NO EXISTE NINGUN CAJERO DISPONIBLE EL DIA DE HOY!!', mtError, [mbOk], 0);
      Exit;
   End;

   Try
      fAsigDep := TfAsigDep.create(self);
      fAsigDep.Showmodal;
   Finally
      fAsigDep.Free;
   End;
End;

Procedure TfDepCuenta.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
   DM1.cdsOfdes.Close;
End;

Procedure TfDepCuenta.LimpiaGrid;
Var
   xSQL: String;
Begin
   xSQL := 'SELECT NOFID,SUBSTR(NOFID,5,5) NOFICIO,FECINIC,FECFIN,MOVTOT,MONTO,MONDES,USUTRANS,'
         + '       FECTRANS,TIPDESEID,OFIESTADO,CREANO,CREMES,CREFDES,MODULOID '
         + '  FROM CAJ_TRA_DEP '
         + ' WHERE CREANO=' + QuotedStr('ABCD') + ' '
         + ' ORDER BY FECTRANS DESC';
   DM1.cdsOfDes.Close;
   DM1.cdsOfDes.DataRequest(xSQL);
   DM1.cdsOfDes.Open;
   TNumericField(DM1.cdsOfDes.fieldbyname('MONTO')).DisplayFormat := '###,##0.#0';
   TNumericField(DM1.cdsOfDes.fieldbyname('MOVTOT')).DisplayFormat := '###,##0';
End;

Procedure TfDepCuenta.dbsAnoChange(Sender: TObject);
Begin
   LimpiaGrid;
End;

End.


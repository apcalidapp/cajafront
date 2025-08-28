Unit CAJ201d;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ201d
// Formulario           :   fDetPagos
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Ver el Detalle de Pagos de Cuotas

// Actualizaciones      :
// HPP_200906_CAJ  15/06/2009 Se restringió la anulación de desembolso y anulación de cuotas sólo
//                            para Nivel 3
// HPP_201101_CAJ  Control de impresión
// HPC_201104_CAJA se cambia impresión de recibo para que realice salto de página y mantenga
//                 el mismo número de recibo.
// HPP_201109_CAJ  se modifica invocacion del datarequest con variable xSQLr
//                 se añade como filtro la fecha de pago
// HPP_201110_CAJ  Se modifica la condición de la fecha de pago, dentro de la consulta principal
// HPC_201114_CAJ  23/09/2011  -  Al Imprimir copia de Recibo debe mostrar la fecha de pago
// HPP_201116_CAJ  : Se realiza el pase a producción a partir del pase HPC_201114_CAJ
// HPC_201202_CAJ  : se deshabilita la impresiòn del recibo de pago de cuotas actual y se adiciona otra forma de imprimir el recibo para el nuevo metodo de pago.
// DPP_201204_CAJ  : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201208_CAJ  : Se actualiza Fondo de Desgravamen en la cobranza
// DPP_201208_CAJ  : Pase a producción a partir del pase HPC_201208_CAJ

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Buttons, Wwdbigrd, Grids, Wwdbgrid, StdCtrls, Db, ppStrtch,
   ppMemo, ppBands, ppCtrls, ppPrnabl, ppClass, ppCache, ppProd, ppReport,
   ppComm, ppRelatv, ppDB, ppDBPipe, ppVar, ppParameter;

Type
   TfDetPagos = Class(TForm)
      GroupBox1: TGroupBox;
      BitSalir: TBitBtn;
      dtgDetPag: TwwDBGrid;
      dtgDetPagIButton: TwwIButton;
      BitPrint: TBitBtn;
      BitAnular: TBitBtn;
      RpRecCuo: TppReport;
      ppHeaderBand2: TppHeaderBand;
      ppLabel10: TppLabel;
      ppLabel13: TppLabel;
      ppLabel14: TppLabel;
      ppLabel15: TppLabel;
      ppLabel19: TppLabel;
      DBMonto01: TppLabel;
      DBMonto02: TppLabel;
      ppDetailBand2: TppDetailBand;
      ppLabel18: TppLabel;
      Documento01: TppLabel;
      pplMontosol: TppLabel;
      Asoapenom01: TppLabel;
      Usuario01: TppLabel;
      NumLet01: TppLabel;
      ppLabel16: TppLabel;
      Documento02: TppLabel;
      pplMontosol2: TppLabel;
      pplCredid2: TppLabel;
      Asoapenom02: TppLabel;
      Usuario02: TppLabel;
      NumLet02: TppLabel;
      lblCopia01: TppLabel;
      lblCopia02: TppLabel;
      ppLine3: TppLine;
      ppLine4: TppLine;
      ppLabel17: TppLabel;
      mTexto01: TppMemo;
      mTexto02: TppMemo;
      ppLabel20: TppLabel;
      ppLabel21: TppLabel;
      ppFooterBand2: TppFooterBand;
      Fecha01: TppLabel;
      Fecha02: TppLabel;
      ppdbCuotas: TppDBPipeline;
      ppDBMemo1: TppDBMemo;
      ppDBMemo2: TppDBMemo;
      ppSystemVariable1: TppSystemVariable;
      ppSystemVariable2: TppSystemVariable;
      mCopia: TppMemo;
      mCopia1: TppMemo;
      pplFecPag: TppLabel;
      pplFecPag1: TppLabel;
// Inicio: DPP_201204_CAJ
      ppParameterList1: TppParameterList;
// Fin: DPP_201204_CAJ
//
      Procedure BitSalirClick(Sender: TObject);
      Procedure dtgDetPagDblClick(Sender: TObject);
      Procedure dtgDetPagIButtonClick(Sender: TObject);
      Procedure BitPrintClick(Sender: TObject);
      Procedure BitAnularClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
// Inicio: DPP_201204_CAJ
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
// Fin: DPP_201204_CAJ
//
   Private
      { Private declarations }
      Procedure AnulCuota(tAsoid, tCreDid, tCreCuota, tEstado: String; tCremtoCob: Currency);
      Function DetAplicacion(xAsoId, xCredId, xCreCuota: String): String;
      Procedure DistCrono(xAsoId, xCredId, xCreCuota, xCreEstid, xCreEstado, xCrefPag: String; xCremtoCob, xCremToInt, xCremtoExc: Currency);
      Function SumaExceso(xAsoId, xCredId, xCreCuota: String): Currency;

   Public
      { Public declarations }
      //Inicio: DPP_201204_CAJ
      //Procedure ImpReciboEfe(xAsoId, xCreDid, xCreDocPag, xForpagId, xNuevo: String);
      //Final: DPP_201204_CAJ
      Procedure AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xFecPag: String);

   End;

Var
   fDetPagos: TfDetPagos;

Implementation

Uses CAJDM1, CAJ201c, CAJ201e, 
     COBD001; // DPP_201204_CAJ

{$R *.dfm}

Procedure TfDetPagos.AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xFecPag: String);
Var
   tAsoid, tCreDid, tCreCuota, tEstado, xSQL, rSQL: String;
   tCremtoCob: Currency;
Begin
// Inicio: DPP_201204_CAJ
   XSQL:='SELECT ASOID,CREDID '
       + 'FROM CRE310 '
       + 'WHERE ASOID=' + QuotedStr(Trim(xAsoId))
       + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag))
       + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag))
       + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') '
       + ' AND CREESTID NOT IN (''04'',''13'') '
       + ' GROUP By ASOID,CREDID';
   DM1.cdsPais.Close;
   DM1.cdsPais.DataRequest(XSQL);
   DM1.cdsPais.Open;
// Fin: DPP_201204_CAJ


// Inicio:  DPP_201208_CAJ
   XSQL:='SELECT ASOID,CREDID,CRECUOTA '
       + 'FROM CRE310 '
       + 'WHERE ASOID=' + QuotedStr(Trim(xAsoId))
       + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag))
       + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag))
       + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') '
       + ' AND CREESTID NOT IN (''04'',''13'') '
       + ' GROUP By ASOID,CREDID,CRECUOTA';
   DM1.cdsDFam.Close;
   DM1.cdsDFam.DataRequest(XSQL);
   DM1.cdsDFam.Open;
// Fin:  DPP_201208_CAJ


   xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,CREFPAG, '
// Inicio: DPP_201208_CAJ
    //+ 'NVL(CREAMORT,0) CREAMORT, NVL(CREINTERES,0) CREINTERES, NVL(CREFLAT,0) CREFLAT, '
      + 'NVL(CREAMORT,0) CREAMORT, NVL(CREINTERES,0) CREINTERES, NVL(CREFLAT,0) CREFLAT, NVL(MONCOBDESGRAV,0) MONCOBDESGRAV, '
// Fin: DPP_201208_CAJ
      + 'NVL(CREMTOCOB,0) CREMTOCOB,TMONID,TCAMBIO,USUARIO,FREG,HREG,UPROID, '
      + 'DPTOID,UPAGOID,BANCOID,CCBCOID,ASOAPENOM,ARCHIVOFTP,CREOBS,CREANO,NROOPE,NRONABO, '
      + 'AREAID,CREMES,CREMTODEV,FORPAGOABR,TRANSINTID,CREESTID,CREESTADO,CREMTOCUO, '
      + 'CREDOCPAG,AGENBCOID,FORPAGID,FORPAGABR,NROREFINAN,CREFLAGDEV,CREESTANT,CREESTANTDES, '
      + 'NROOPETMP,FOPERACTMP,ASOSITID,CNTANOMM,TIPOCONT,NVL(CREMTOEXC,0) CREMTOEXC, '
      + 'NVL(CREAPLEXC,0) CREAPLEXC,PERCONTA,TIPNABO,CNTFLAG '
      + 'FROM CRE310 '
// Inicio: DPP_201204_CAJ
    //+ 'WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid))  rmz
      + 'WHERE ASOID=' + QuotedStr(Trim(xAsoId))
// Fin: DPP_201204_CAJ
      + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag)) + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag))
      + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') '
      + ' AND CREESTID NOT IN (''04'',''13'') '
      + 'Order By ASOID,CREDID,CRECUOTA ';
   DM1.cdsTMoneda.Close;
   DM1.cdsTMoneda.DataRequest(xSQL);
   DM1.cdsTMoneda.Open;
   If DM1.cdsTMoneda.RecordCount > 0 Then
   Begin
      rSQL := 'UPDATE CRE310 SET CREESTID=''13'', CREESTADO=''ANULADO'' '
   // Inicio: DPP_201204_CAJ
       //+ 'WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid))  rmz
         + 'WHERE ASOID=' + QuotedStr(Trim(xAsoId))
   // Fin: DPP_201204_CAJ
         + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag)) + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag))
         + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') ';
      DM1.DCOM1.AppServer.EjecutaSql(rSQL);
      DM1.cdsTMoneda.First;
      While Not DM1.cdsTMoneda.Eof Do
      Begin
         tAsoid := DM1.cdsTMoneda.FieldByName('ASOID').AsString;
         tCreDid := DM1.cdsTMoneda.FieldByName('CREDID').AsString;
         tCreCuota := DM1.cdsTMoneda.FieldByName('CRECUOTA').AsString;
         tCremtoCob := DM1.cdsTMoneda.FieldByName('CREMTOCOB').AsFloat;
         tEstado := Trim(DM1.cdsTMoneda.FieldByName('CREESTANT').AsString) + Trim(DM1.cdsTMoneda.FieldByName('CREESTANTDES').AsString);
         // Inicio: DPP_201208_CAJ
         //AnulCuota(tAsoid, tCreDid, tCreCuota, tEstado, tCremtoCob);
         // Fin: DPP_201208_CAJ
         DM1.cdsTMoneda.Next;
      End;
      DM1.cdsTMoneda.First;
      While Not DM1.cdsTMoneda.Eof Do
      Begin
         rSQL := 'INSERT INTO COB901(ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,CREFPAG ' +
         // Inicio: DPP_201208_CAJ
            //',CREAMORT,CREINTERES,CREFLAT,CREMTOCOB,TMONID, ' +   }
            ',CREAMORT,CREINTERES,CREFLAT,MONCOBDESGRAV,CREMTOCOB,TMONID, ' +
            'TCAMBIO,USUARIO,FREG,HREG,UPROID,DPTOID,UPAGOID,BANCOID,CCBCOID,ASOAPENOM,ARCHIVOFTP,CREOBS,CREANO,NROOPE,NRONABO,AREAID, ' +
            'CREMES,CREMTODEV,FORPAGOABR,TRANSINTID,CREESTID,CREESTADO,CREMTOCUO ' +
            ',CREDOCPAG,AGENBCOID,FORPAGID,FORPAGABR,NROREFINAN,CREFLAGDEV,CREESTANT,CREESTANTDES,NROOPETMP,FOPERACTMP,ASOSITID,CNTANOMM,TIPOCONT,CREMTOEXC,CREAPLEXC,PERCONTA,TIPNABO,CNTFLAG,CREMENANU,USRANULA,FECANULA )' +
            'VALUES (' + QuotedStr(DM1.cdsTMoneda.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('ASOCODMOD').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('ASOCODAUX').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('USEID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TIPCREID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREDID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CRECUOTA').AsString) + ' ' +
            //' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREFPAG').AsString) + ',' + DM1.cdsTMoneda.FieldByName('CREAMORT').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREINTERES').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREFLAT').AsString +',' + DM1.cdsTMoneda.FieldByName('CREMTOCOB').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TMONID').AsString) + ',' + DM1.cdsTMoneda.FieldByName('TCAMBIO').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('USUARIO').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREFPAG').AsString) + ',' + DM1.cdsTMoneda.FieldByName('CREAMORT').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREINTERES').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREFLAT').AsString +','+DM1.cdsTMoneda.FieldByName('MONCOBDESGRAV').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREMTOCOB').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TMONID').AsString) + ',' + DM1.cdsTMoneda.FieldByName('TCAMBIO').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('USUARIO').AsString) + ' ' +
            ',' + QuotedStr(DateToStr(DM1.cdsTMoneda.FieldByName('FREG').AsDateTime)) + ',' + QuotedStr(DateToStr(DM1.cdsTMoneda.FieldByName('HREG').AsDateTime)) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('UPROID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('DPTOID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('UPAGOID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('BANCOID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CCBCOID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('ASOAPENOM').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('ARCHIVOFTP').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREOBS').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREANO').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('NROOPE').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('NRONABO').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('AREAID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREMES').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREMTODEV').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('FORPAGOABR').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TRANSINTID').AsString) + ',' + QuotedStr('13') + ',' + QuotedStr('ANULADO') + ',' + DM1.cdsTMoneda.FieldByName('CREMTOCUO').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREDOCPAG').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('AGENBCOID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('FORPAGID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('FORPAGABR').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('NROREFINAN').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREFLAGDEV').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREESTANT').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CREESTANTDES').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('NROOPETMP').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('FOPERACTMP').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('ASOSITID').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CNTANOMM').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TIPOCONT').AsString) + ',' + DM1.cdsTMoneda.FieldByName('CREMTOEXC').AsString + ',' + DM1.cdsTMoneda.FieldByName('CREAPLEXC').AsString + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('PERCONTA').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('TIPNABO').AsString) + ',' + QuotedStr(DM1.cdsTMoneda.FieldByName('CNTFLAG').AsString) + ',' + QuotedStr(Trim(fMenObs.mObsDat.Lines.Text)) + ' ' +
            ',' + QuotedStr(DM1.wUsuario) + ',SYSDATE' + ')';
         // Fin: DPP_201208_CAJ
         DM1.DCOM1.AppServer.EjecutaSql(rSQL);
         DM1.cdsTMoneda.Next;
      End;

   End;

// Inicio: DPP_201204_CAJ
   //DM1.AplicaSaldoPre(tAsoId, tCreDid);
   Dm1.cdsPais.First;
   While not Dm1.cdsPais.Eof Do
   Begin
     Dm1.AplicaSaldoPre(tAsoId,Dm1.cdsPais.FieldByname('Credid').AsString);
     Dm1.cdsPais.Next;
   End;
// Fin: DPP_201204_CAJ

   DM1.cdsTMoneda.Close;
End;

Procedure TfDetPagos.AnulCuota(tAsoid, tCreDid, tCreCuota, tEstado: String; tCremtoCob: Currency);
Var
   xCreEstid, xCreEstado, xSQL: String;
   xCrefPag, xCrefVen: String;
   xCremtoCob, xCremtoExc: Currency;
// Inicio: DPP_201208_CAJ
   //xCreAmort, xCreInteres, xCreFlat, xCremtoInt: Currency;
     xCreAmort, xCreInteres, xCreFlat,xCreDesgrav, xCremtoInt: Currency;
// Fin: DPP_201208_CAJ
Begin
   // Inicio: DPP_201208_CAJ
   //xSQL := 'SELECT ASOID,CREDID,CRECUOTA,CREFVEN,CREMTOCOB,CREMONLOC,CREMONEXT,CRECAPITAL,CREMTOINT,CREMTOFLAT, '
     xSQL := 'SELECT ASOID,CREDID,CRECUOTA,CREFVEN,CREMTOCOB,CREMONLOC,CREMONEXT,CRECAPITAL,CREMTOINT,CREMTOFLAT,MONCOBDESGRAV, '
      + 'FORPAGOABR,CREESTID,CREESTADO,FLGINT,FLGPAG,CREDOCPAG,CRESALDO,NVL(TCAMBIO,0) TCAMBIO,CREMTO,  '
   // + 'CREAMORT,CREINTERES,CREFLAT FROM CRE302 '
      + 'CREAMORT,CREINTERES,CREFLAT,MONPACDESGRAV FROM CRE302 '
   // Fin: DPP_201208_CAJ
      + 'WHERE ASOID=' + QuotedStr(Trim(tAsoId)) + ' AND CREDID=' + QuotedStr(Trim(tCreDid))
      + ' AND CRECUOTA=' + QuotedStr(Trim(tCreCuota));
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;
   If DM1.cdsQry1.RecordCount > 0 Then
   Begin
      DM1.cdsQry1.Edit;
      DM1.cdsQry1.FieldByName('CREMTOCOB').AsFloat := 0;
      If DM1.cdsQry1.FieldByName('CREMTOCOB').AsFloat > 0 Then
      Begin
         DM1.cdsQry1.FieldByName('CREMONLOC').AsFloat := 0;
      End
      Else
      Begin
         DM1.cdsQry1.FieldByName('CREMONLOC').AsFloat := 0;
         DM1.cdsQry1.FieldByName('CREMONEXT').AsFloat := 0;
         DM1.cdsQry1.FieldByName('TCAMBIO').AsFloat := 0;
      End;
      xCrefVen := DM1.cdsQry1.FieldByName('CREFVEN').AsString;
      xCreAmort := DM1.cdsQry1.FieldByName('CREAMORT').AsFloat;
      xCreInteres := DM1.cdsQry1.FieldByName('CREINTERES').AsFloat;
      xCreFlat := DM1.cdsQry1.FieldByName('CREFLAT').AsFloat;
   // Inicio: DPP_201208_CAJ
      xCreDesgrav:= DM1.cdsQry1.FieldByName('MONPACDESGRAV').AsFloat;
      xCremtoInt := DM1.cdsQry1.FieldByName('CREMTOINT').AsFloat;
      DM1.cdsQry1.FieldByName('CRECAPITAL').AsFloat := 0;
      DM1.cdsQry1.FieldByName('CREMTOINT').AsFloat := 0;
      DM1.cdsQry1.FieldByName('CREMTOFLAT').AsFloat := 0;
      DM1.cdsQry1.FieldByName('MONCOBDESGRAV').AsFloat := 0;
   // Fin: DPP_201208_CAJ
      DM1.cdsQry1.FieldByName('CREESTID').AsString := Copy(tEstado, 1, 2);
      DM1.cdsQry1.FieldByName('CREESTADO').AsString := Copy(tEstado, 3, 25);
      DM1.cdsQry1.FieldByName('FLGINT').AsString := '';
      DM1.cdsQry1.FieldByName('FLGPAG').AsString := '';
      DM1.cdsQry1.ApplyUpdates(0);
   End;
   DM1.cdsQry1.Close;
   //Recupera el Saldo Actual Regraba Pagos
   xSQL := 'SELECT MAX(CREFPAG) CREFPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB ' +
      'FROM CRE310 WHERE ASOID=' + QuotedStr(Trim(tAsoId)) + ' AND CREDID=' + QuotedStr(Trim(tCreDid)) +
      ' AND CRECUOTA=' + QuotedStr(Trim(tCreCuota)) + ' AND CREESTID NOT IN (''04'',''13'')    ';

   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;
   If DM1.cdsQry1.RecordCount > 0 Then
   Begin
      xCremtoCob := DM1.cdsQry1.FieldByName('CREMTOCOB').AsCurrency;
      xCrefPag := DM1.cdsQry1.FieldByName('CREFPAG').AsString;
      If xCremtoCob > 0 Then
      Begin
         If (Copy(xCrefVen, 7, 4) + Copy(xCrefVen, 4, 2) > Copy(xCrefPag, 7, 4) + Copy(xCrefPag, 4, 2)) And (xCremToInt = 0) Then
         Begin
         // Inicio: DPP_201208_CAJ
           // If xCremtoCob > (xCreAmort + xCreFlat) Then
            If xCremtoCob > (xCreAmort + xCreFlat + xCreDesgrav) Then
           //  xCremtoExc := xCremtoCob - (xCreAmort + xCreFlat)
               xCremtoExc := xCremtoCob - (xCreAmort + xCreFlat + xCreDesgrav)
         // Fin: DPP_201208_CAJ
            Else
               xCremtoExc := 0;

         // Inicio: DPP_201208_CAJ
            //If xCremtoCob >= (xCreAmort + xCreFlat) Then
            If xCremtoCob >= (xCreAmort + xCreFlat + xCreDesgrav ) Then
         // Fin: DPP_201208_CAJ
            Begin
               xCreEstid := '23';
               xCreEstado := 'CANCELADO A';
            End
            Else
            Begin
               xCreEstid := '27';
               xCreEstado := 'PARCIAL';
            End;

            DistCrono(tAsoId, tCredId, tCreCuota, xCreEstid, xCreEstado, xCrefPag, xCremtoCob, xCremtoInt, xCremtoExc);

         End
         Else
         Begin
         // Inicio: DPP_201208_CAJ
          //If xCremtoCob > (xCreAmort + xCreInteres + xCreFlat) Then
            If xCremtoCob > (xCreAmort + xCreInteres + xCreFlat + xCreDesgrav) Then
            // xCremtoExc := xCremtoCob - (xCreAmort + xCreInteres + xCreFlat )
               xCremtoExc := xCremtoCob - (xCreAmort + xCreInteres + xCreFlat + xCreDesgrav )
            Else
               xCremtoExc := 0;

          //If xCremtoCob >= (xCreAmort + xCreInteres + xCreFlat) Then
            If xCremtoCob >= (xCreAmort + xCreInteres + xCreFlat + xCreDesgrav) Then
         // Fin: DPP_201208_CAJ
            Begin
               xCreEstid := '21';
               xCreEstado := 'CANCELADO';
            End
            Else
            Begin
               xCreEstid := '27';
               xCreEstado := 'PARCIAL';
            End;

            DistCrono(tAsoId, tCredId, tCreCuota, xCreEstid, xCreEstado, xCrefPag, xCremtoCob, xCremtoInt, xCremtoExc);
         End
      End
      Else
      Begin
         xCreEstid := '02';
         xCreEstado := 'POR COBRAR';
         DistCrono(tAsoId, tCredId, tCreCuota, xCreEstid, xCreEstado, xCrefPag, xCremtoCob, xCremtoInt, xCremtoExc);
      End;
   End;
   DM1.cdsQry1.Close;

End;

Procedure TfDetPagos.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Function TfDetPagos.DetAplicacion(xAsoId, xCredId, xCreCuota: String): String;
Var
   xSQL: String;
Begin
   xSQL := 'SELECT SUM(NVL(CREAPLEXC,0)) CREAPLEXC FROM CRE310 '
      + 'WHERE ASOID=' + QuotedStr(xAsoId) + ' AND CREDID=' + QuotedStr(xCredId)
      + ' AND CRECUOTA=' + QuotedStr(xCreCuota) + ' AND CREESTID NOT IN (''04'',''13'') ';
   DM1.cdsTDoc.Close;
   DM1.cdsTDoc.DataRequest(xSQL);
   DM1.cdsTDoc.Open;
   If DM1.cdsTDoc.RecordCount > 0 Then
      If DM1.cdsTDoc.Fieldbyname('CREAPLEXC').AsCurrency > 0 Then
         Result := 'S'
      Else
         Result := 'N'
   Else
      Result := 'N';

   DM1.cdsTDoc.Close;
End;

Procedure TfDetPagos.DistCrono(xAsoId, xCredId, xCreCuota, xCreEstid, xCreEstado, xCrefPag: String; xCremtoCob, xCremToInt, xCremtoExc: Currency);
Var
   xSQL: String;
// Inicio: DPP_201208_CAJ
   sUno, sDos, sTres: Currency;
// Fin: DPP_201208_CAJ
   xEstado: Integer;
Begin
// Inicio: DPP_201208_CAJ
  //xSQL := 'SELECT ASOID,CREDID,CRECUOTA,CRESALDO,CREFPAG,CREFVEN,CREMTO,CREAMORT,CREINTERES,CREFLAT,CREMTOCOB, '
  //      + 'CRECAPITAL,CREMTOINT,CREMTOFLAT,CREMTOEXC,CREESTID,CREESTADO FROM CRE302 '
    xSQL := 'SELECT ASOID,CREDID,CRECUOTA,CRESALDO,CREFPAG,CREFVEN,CREMTO,CREAMORT,CREINTERES,CREFLAT,MONPACDESGRAV,CREMTOCOB, '
      + 'CRECAPITAL,CREMTOINT,CREMTOFLAT,MONCOBDESGRAV,CREMTOEXC,CREESTID,CREESTADO FROM CRE302 '
      + 'WHERE ASOID=' + QuotedStr(xAsoId) + ' AND CREDID=' + QuotedStr(xCredId) + ' AND CRECUOTA=' + xCreCuota;
// Fin: DPP_201208_CAJ
   DM1.cdsTAso.Close;
   DM1.cdsTAso.DataRequest(xSQL);
   DM1.cdsTAso.Open;
   If DM1.cdsTAso.RecordCount > 0 Then
   Begin
      If (Copy(DM1.cdsTAso.fieldbyname('CREFVEN').AsString, 7, 4) + Copy(DM1.cdsTAso.fieldbyname('CREFVEN').AsString, 4, 2) > Copy(xCrefPag, 7, 4) + Copy(xCrefPag, 4, 2)) And (xCremToInt = 0) Then
         xEstado := 0
      Else
         xEstado := 1;

      DM1.cdsTAso.Edit;
      sUno := 0.00;
      sDos := 0.00;
// Inicio: DPP_201208_CAJ
      sTres:= 0.00;
// Fin: DPP_201208_CAJ
      If xEstado > 0 Then
      Begin
         If xCremtoCob > DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency Then
         Begin
            DM1.cdsTAso.fieldbyname('CREMTOFLAT').AsCurrency := DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency;
            sUno := xCremtoCob - DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency;

         // Inicio: DPP_201208_CAJ
            If sUno > DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency Then
            Begin
               DM1.cdsTAso.fieldbyname('MONCOBDESGRAV').AsCurrency := DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency;
               sdos:= sUno - DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency;
               If sdos > DM1.cdsTAso.fieldbyname('CREINTERES').AsCurrency Then
               Begin
                 DM1.cdsTAso.fieldbyname('CREMTOINT').AsCurrency := DM1.cdsTAso.fieldbyname('CREINTERES').AsCurrency;
                 stres := sdos - DM1.cdsTAso.fieldbyname('CREINTERES').AsCurrency;
                 If stres > DM1.cdsTAso.fieldbyname('CREAMORT').AsCurrency Then
                 Begin
                    DM1.cdsTAso.fieldbyname('CRECAPITAL').AsCurrency := DM1.cdsTAso.fieldbyname('CREAMORT').AsCurrency;
                 End
                 Else
                 Begin
                  DM1.cdsTAso.fieldbyname('CRECAPITAL').AsCurrency := stres;
                 End;
              End
              Else
              Begin
               DM1.cdsTAso.fieldbyname('CREMTOINT').AsCurrency := sdos;
              End;
            End
         // Fin: DPP_201208_CAJ
            Else
            Begin
         // Inicio: DPP_201208_CAJ
              DM1.cdsTAso.fieldbyname('MONCOBDESGRAV').AsCurrency := sUno;
         // Fin: DPP_201208_CAJ
            End;
         End
         Else
         Begin
            DM1.cdsTAso.fieldbyname('CREMTOFLAT').AsCurrency := xCremtoCob;
         End;
      End
      Else
      Begin
         Begin
            DM1.cdsTAso.fieldbyname('CREMTOINT').AsCurrency := 0.00;
            If xCremtoCob > DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency Then
            Begin
               DM1.cdsTAso.fieldbyname('CREMTOFLAT').AsCurrency := DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency;
               sUno := xCremtoCob - DM1.cdsTAso.fieldbyname('CREFLAT').AsCurrency;
            // Inicio: DPP_201208_CAJ
               If sUno > DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency Then
               Begin
                 DM1.cdsTAso.fieldbyname('MONCOBDESGRAV').AsCurrency := DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency;
                 sdos:= sUno - DM1.cdsTAso.fieldbyname('MONPACDESGRAV').AsCurrency;
                 If sdos > DM1.cdsTAso.fieldbyname('CREAMORT').AsCurrency Then
                 Begin
                  DM1.cdsTAso.fieldbyname('CRECAPITAL').AsCurrency := DM1.cdsTAso.fieldbyname('CREAMORT').AsCurrency;
                 End
                 Else
                 Begin
                  DM1.cdsTAso.fieldbyname('CRECAPITAL').AsCurrency := sUno;
                 End;
               End
               Else
               Begin
                 DM1.cdsTAso.fieldbyname('MONCOBDESGRAV').AsCurrency := sUno;
               End;
            // Fin: DPP_201208_CAJ
            End
            Else
            Begin
               DM1.cdsTAso.fieldbyname('CREMTOFLAT').AsCurrency := xCremtoCob;
            End;
         End;
      End;
      DM1.cdsTAso.fieldbyname('CREESTID').AsString := xCreEstid;
      DM1.cdsTAso.fieldbyname('CREESTADO').AsString := xCreEstado;
      DM1.cdsTAso.fieldbyname('CREFPAG').AsString := xCrefPag;
      DM1.cdsTAso.fieldbyname('CREMTOCOB').AsCurrency := xCremtoCob;
      DM1.cdsTAso.fieldbyname('CREMTOEXC').AsCurrency := SumaExceso(xAsoId, xCredId, xCreCuota);
      DM1.cdsTAso.ApplyUpdates(0);
   End;

   DM1.cdsTAso.Close;

End;

Procedure TfDetPagos.dtgDetPagDblClick(Sender: TObject);
Begin
   ShowMessage('Usuario :  ' + DM1.cdsDLabo.FieldByName('USUARIO').AsString + #13 + #13 + 'Fecha De Registro :  ' + DM1.cdsDLabo.FieldByName('HREG').AsString);
End;

Procedure TfDetPagos.dtgDetPagIButtonClick(Sender: TObject);
Var
   xAsoId, xCredId, xCreCuota, xCreCuoFin, xfCalc: String;
   xSaldoP: Currency;
Begin
   If DM1.UsrConsulta(Trim(DM1.wUsuario)) Then
   Begin
      MessageDlg('Usuario No Autorizado A Esta Opción / Solo CONSULTA !!!', mtError, [mbOk], 0);
      Exit;
   End;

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

   DM1.xSal := 'B';
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
   xSaldoP := 0.00;
   fNPago := Nil;
   fNPago := tfNPago.create(self);
   DM1.CrgLisFrmPag;
   DM1.xCnd := '0';
   xCreCuoFin := DM1.cdsCuotas.fieldByname('CRECUOTA').AsString;
   fNPago.EdtCuotas.Text := 'Cuota :  ' + xCrecuota;
   DM1.cdsCBcos.Close;
   DM1.cdsCBcos.DataRequest('SELECT BANCOID,BANCONOM FROM TGE105 WHERE BANCOID IN (''03'',''04'',''05'') Order By BANCOID');
   DM1.cdsCBcos.Open;
   fNPago.DBLCTipCob.Text := '02';
   fNPago.DBLCBanco.LookupTable := DM1.cdsCBcos;
   fNPago.DBLCBanco.LookupField := 'BANCOID';
   fNPago.Showmodal;
   fNPago.Free;

End;

//Inicio: DPP_201204_CAJ
{
Procedure TfDetPagos.ImpReciboEfe(xAsoId, xCreDid, xCreDocPag, xForpagId, xNuevo: String);
Var
   xSQLr: String;
   xMeses: Array[1..5] Of String;
   xCremToCob: Currency;
   xInt: Real;
   xLin, xLinPag, xLinTotPag, xPag, icc: Integer;
   xFechaImp, xImpCopia: String;
Begin
   mTexto01.Text := '';
   mTexto02.Text := '';
   mCopia.Visible := False;
   mCopia1.Visible := False;
   pplFecPag.Visible := False;
   pplFecPag1.Visible := False;
   xImpCopia := 'N';
   If xNuevo = 'S' Then
      xFechaImp := DateToStr(DM1.FechaSys)
   Else
      xFechaImp := DM1.cdsDLabo.FieldByname('CREFPAG').AsString;

   xSQLr := 'SELECT ASOID,CREDID,CREDOCPAG,CREESTID,CREANO,CREMES,CREMTOCOB,USUARIO,HREG '
      + ' FROM CRE310 '
      + ' WHERE ASOID=' + QuotedStr(Trim(xAsoId))
      + '   AND CREDID=' + QuotedStr(Trim(xCreDid))
      + '   AND CREDOCPAG=' + QuotedStr(Trim(xCreDocPag))
      + '   AND FORPAGID=' + QuotedStr(Trim(xForpagId))
      + '   AND CREESTID NOT IN (''04'',''13'') '
      + '   AND CREFPAG=' + QuotedStr(xFechaImp)
      + 'ORDER BY CREDID,CRECUOTA';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQLr);
   DM1.cdsQry2.Open;

   If xNuevo = 'N' Then
   Begin
      If DateToStr(DM1.FechaSys) <> DM1.cdsDLabo.FieldByname('CREFPAG').AsString Then
      Begin
         pplFecPag.Visible := True;
         pplFecPag1.Visible := True;
         pplFecPag.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
         pplFecPag1.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
         mCopia.Visible := True;
         mCopia1.Visible := True;
      End;
   End;

   TNumericField(DM1.cdsQry2.fieldbyname('CREMTOCOB')).DisplayFormat := '###,###.#0';
   If DM1.cdsQry2.RecordCount > 0 Then
   Begin

      xLinTotPag := 45; // 45 pagos por Pagina

      xSQLr := 'Select 1 item, RPAD('' '',1200,'' '') cuotas from dual order by item';
      DM1.cdsQry6.close;
      DM1.cdsQry6.DataRequest(xSQLr);
      DM1.cdsQry6.Open;

      For icc := 1 To 5 Do
         xMeses[icc] := ''; // xMeses := '';
      xPag := 1;
      xLin := 0;
      xLinPag := 0;
      xCremToCob := 0;

      DM1.cdsQry2.First;
      While Not DM1.cdsQry2.Eof Do
      Begin
         xLin := xLin + 1;
         xLinPag := xLinPag + 1;
         xCremToCob := xCremToCob + DM1.cdsQry2.FieldByname('CREMTOCOB').AsFloat;
         If xLin < 3 Then
            xMeses[xPag] := xMeses[xPag] + (DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('CREMES').AsString), 'S') + '/'
               + DM1.cdsQry2.FieldByname('CREANO').AsString) + '= ' + DM1.StrSpace(FormatFloat('##,###.#0', DM1.cdsQry2.FieldByname('CREMTOCOB').AsFloat), 7) + '    '
         Else
         Begin
            xLin := 0;
            xMeses[xPag] := xMeses[xPag] + (DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('CREMES').AsString), 'S') + '/'
               + DM1.cdsQry2.FieldByname('CREANO').AsString) + '= ' + DM1.StrSpace(FormatFloat('##,###.#0', DM1.cdsQry2.FieldByname('CREMTOCOB').AsFloat), 7) + #13;
         End;

         If xLinPag >= xLinTotPag Then
         Begin
            inc(xPag);
            xLinPag := 0;
         End;
         DM1.cdsQry2.Next;
      End;

      DM1.cdsQry6.Edit;
      DM1.cdsQry6.FieldByname('CUOTAS').AsString := xMeses[1];
      DM1.cdsQry6.Post;

      For icc := 2 To 5 Do
      Begin
         If Length(xMeses[icc]) > 5 Then
         Begin
            DM1.cdsQry6.Append;
            DM1.cdsQry6.FieldByname('ITEM').AsInteger := icc;
            DM1.cdsQry6.FieldByname('CUOTAS').AsString := xMeses[icc];
            DM1.cdsQry6.Post;
         End;
      End;

      Documento01.Caption := 'Comprobante De Ingreso N° : ' + Copy(xCreDocPag, 6, 10);
      Documento02.Caption := Documento01.Caption;
      DBMonto01.Caption := 'S/.  ' + FormatFloat('###,###.#0', xCremToCob);
      DBMonto02.Caption := DBMonto01.Caption;
      Asoapenom01.Caption := Copy(Trim(DM1.cdsAso.FieldByname('ASOAPENOMDNI').AsString), 1, 40); //+'   (Cod-Mod : '+Trim(DM1.cdsAso.FieldByname('ASOCODMOD').AsString)+')';
      Asoapenom02.Caption := Asoapenom01.Caption;
      xInt := Int(xCremToCob);
      NumLet01.Caption := '(' + Trim(DM1.xIntToLletras(StrToInt(FloatToStr(xInt)), DM1.Valores(FloatToStr(xCremToCob)))) + ')';
      NumLet02.Caption := NumLet01.Caption;

      mTexto01.Lines.Add('POR CONCEPTO  : (Pago de cuota y/o cuotas Préstamo N° ' + Copy(DM1.cdsSolicitud.FieldByname('CREDID').AsString, 11, 5) + ')');
      mTexto01.Lines.Add('');
      mTexto01.Lines.Add('POR LOS MESES (En Nuevos Soles)');
      mTexto01.Lines.Add('------------------------------'); //mTexto01.Lines.Add('');

      mTexto02.Lines.Add('POR CONCEPTO  : (Pago de cuota y/o cuotas Préstamo N° ' + Copy(DM1.cdsSolicitud.FieldByname('CREDID').AsString, 11, 5) + ')');
      mTexto02.Lines.Add('');
      mTexto02.Lines.Add('POR LOS MESES (En Nuevos Soles)');
      mTexto02.Lines.Add('------------------------------'); //mTexto02.Lines.Add('');

      Fecha01.Caption := 'Fecha de Impresión: ' + FormatDateTime('d "de" mmmm "del" yyyy', now) + ' - ' + TimeToStr(Time);

      Fecha02.Caption := Fecha01.Caption;
      Usuario01.Caption := Trim(DM1.CrgDescrip('USERID=' + QuotedStr(DM1.cdsQry2.FieldByname('USUARIO').AsString), 'TGE006', 'USERNOM'));
      Usuario02.Caption := Usuario01.Caption;

      ppdbCuotas.DataSource := DM1.dsQry6;

      RpRecCuo.Print;
      RpRecCuo.Cancel;
      ppdbCuotas.DataSource := Nil;
   End;
   DM1.cdsQry2.Close;

End;
}
//FINAL: DPP_201204_CAJ

Function TfDetPagos.SumaExceso(xAsoId, xCredId, xCreCuota: String): Currency;
Var
   xSQL: String;
Begin
   xSQL := 'SELECT SUM(NVL(CREMTOEXC,0)-NVL(CREAPLEXC,0)) CREMTOEXC FROM CRE310 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND CREDID=' + QuotedStr(xCredId) + ' AND ' +
      'CRECUOTA=' + QuotedStr(xCreCuota) + ' AND CREESTID NOT IN (''04'',''13'') ';

   DM1.cdsTDoc.Close;
   DM1.cdsTDoc.DataRequest(xSQL);
   DM1.cdsTDoc.Open;
   If DM1.cdsTDoc.RecordCount > 0 Then
      If DM1.cdsTDoc.Fieldbyname('CREMTOEXC').AsCurrency < 0 Then
         Result := 0
      Else
         Result := DM1.cdsTDoc.Fieldbyname('CREMTOEXC').AsCurrency
   Else
      Result := 0;

   DM1.cdsTDoc.Close;

End;

Procedure TfDetPagos.BitPrintClick(Sender: TObject);
Var
   xAsoid, xCreDid, xCreCuota, xCreDocPag, xForpagId, xMeses, xSQL: String;
   xCremToCob: Currency;
   xInt: Real;
   xLin, Boton: Integer;
Begin
   If DM1.cdsDLabo.FieldByname('FORPAGID').AsString = '02' Then
   Begin
      xAsoid := DM1.cdsDLabo.FieldByname('ASOID').AsString;
      xCreDid := DM1.cdsDLabo.FieldByname('CREDID').AsString;
      xCreCuota := DM1.cdsDLabo.FieldByname('CRECUOTA').AsString;

      If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
      Begin
         If DM1.ControlImpresion(xAsoid, xCreDid, 'CUO') Then
         Begin
            Boton := Application.MessageBox('¿Está Seguro de Habilitar la Re-Impresión del Recibo?', 'Detalle de Pagos', MB_YESNO + MB_ICONQUESTION);
            If Boton = ID_YES Then
            Begin
               xSQL := 'UPDATE CRE310 SET TIPNABO=NULL WHERE ASOID=' + QuotedStr(xAsoid) + ' AND CREDID=' + QuotedStr(xCreDid) + ' AND FORPAGID=''02'' AND CREESTID NOT IN (''04'',''13'',''99'') ';
               DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               MessageDlg(' IMPRESION DE RECIBO HABILITADA !!! ', mtInformation, [mbOk], 0);
            End;
         End;
      End;

      If DM1.ControlImpresion(xAsoid, xCreDid, 'CUO') Then
      Begin
         MessageDlg(' RECIBO YA FUE IMPRESO, NECESITA AUTORIZACION DE UN NIVEL SUPERIOR !!! ', mtError, [mbOk], 0);
         Exit;
      End
      Else
      Begin
         xCreDocPag := DM1.cdsDLabo.FieldByname('CREDOCPAG').AsString;
         xForpagId := DM1.cdsDLabo.FieldByname('FORPAGID').AsString;
      // Inicio: DPP_201204_CAJ
         //ImpReciboEfe(xAsoId, xCreDid, xCreDocPag, xForpagId, 'N');
           FNuevoPago := Nil;
           FNuevoPago := tFNuevoPago.Create(Self);
           FNuevoPago.ImpReciboEfe(xAsoId,xCreDocPag, xForpagId,'N');
      // Fin: DPP_201204_CAJ

         If DM1.NivelUsuario(DM1.wUsuario) = 1 Then
         Begin
            xSQL := 'UPDATE CRE310 SET TIPNABO=''I'' WHERE ASOID=' + QuotedStr(xAsoid) + ' AND CREDID=' + QuotedStr(xCreDid) + ' AND CRECUOTA=' + QuotedStr(xCreCuota) + ' AND FORPAGID=''02'' AND CREESTID NOT IN (''04'',''13'',''99'') ';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         End;

      End;
   End;
End;

Procedure TfDetPagos.BitAnularClick(Sender: TObject);
Var
   xAsoid, xCreDid, xCreCuota, xDocPag, xCrefPag, xSql, xFrmPag, xUser: String;
   xRegistro: TBookmark;
   xImporte, xImpApl: Currency;
   Boton: Integer;
Begin
   If DM1.NivelUsuario(DM1.wUsuario) < 3 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   xAsoid := DM1.cdsDLabo.FieldByName('ASOID').AsString;
   xCreDid := DM1.cdsDLabo.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsDLabo.FieldByName('CRECUOTA').AsString;

   If DetAplicacion(xAsoId, xCredId, xCreCuota) = 'S' Then
   Begin
      MessageDlg(' No Puede Eliminar Registro Existe Una Aplicación ó Devolución Para Esta Cuota !!! ', mtError, [mbOk], 0);
      Exit;
   End;

   If DM1.cdsDLabo.FieldByName('CNTFLAG').AsString = 'S' Then
   Begin
      MessageDlg(' OPERACION CONTABILIZADA NO SE PUEDEN ELIMINAR !!! ', mtError, [mbOk], 0);
      Exit;
   End;

   If DM1.cdsDLabo.FieldByName('FORPAGID').AsString <> '02' Then Exit;

   If DM1.NivelUsuario(DM1.wUsuario) < 2 Then
   Begin
      MessageDlg(' SU NIVEL DE USUARIO NO LE PERMITE ANULAR PAGOS EN EFECTIVO !!! ', mtError, [mbOk], 0);
      Exit;
   End
   Else
   Begin

      If DM1.NivelUsuario(DM1.wUsuario) = 2 Then
      Begin
         If DM1.cdsDLabo.FieldByName('OFDESID').AsString <> DM1.xOfiDes Then
         Begin
            MessageDlg(' NO PUEDE ANULAR CUOTAS QUE NO SE CANCELARON EN ESTE ORIGEN DE OPERACIONES!!! ', mtError, [mbOk], 0);
            Exit;
         End;
      End

   End;

   If Length(Trim(DM1.cdsDLabo.FieldByName('CREAPLEXC').AsString)) = 0 Then
      xImpApl := 0
   Else
      xImpApl := DM1.cdsDLabo.FieldByName('CREAPLEXC').AsFloat;

   If xImpApl > 0 Then
   Begin
      MessageDlg(' NO PUEDE ELIMINAR OPERACION EXISTE UNA DEVOLUCION O APLICACION. !! ', mtError, [mbOk], 0);
      Exit;
   End;

   If DM1.cdsDLabo.FieldByName('CREFPAG').AsString <> DateToStr(DM1.FechaSys) Then
   Begin
      MessageDlg('LA ANULACION DE PAGOS POR CUOTAS EN EFECTIVO SOLO ES POSIBLE EL MISMO DIA DE LA OPERACION.!!!', mtError, [mbOk], 0);
      Exit;
   End;

   xUser := DM1.cdsDLabo.FieldByName('USUARIO').AsString;
   xCrefPag := DM1.cdsDLabo.FieldByName('CREFPAG').AsString;
   xSQL := 'SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(xUser) + ' AND FECTRANS=' + QuotedStr(xCrefPag);
   DM1.cdsQry5.Close;
   DM1.cdsQry5.DataRequest(xSQL);
   DM1.cdsQry5.Open;
   If DM1.cdsQry5.RecordCount > 0 Then
   Begin
      DM1.cdsQry5.Close;
      MessageDlg('Liquidación De Cierre De Caja , Ya Fue Emitido..!', mtError, [mbOk], 0);
      Exit;
   End;
   DM1.cdsQry5.Close;

   DM1.xSgr := 'ANUCUO';
   Boton := Application.MessageBox('¿Está Seguro De Eliminar Las Cuotas De Este Documento?',
      'Anular Cuotas', MB_YESNO + MB_ICONQUESTION);

   If Boton = ID_YES Then
   Begin
      xRegistro := DM1.cdsCuotas.GetBookmark;
      Begin
         fMenObs := Nil;
         fMenObs := tfMenObs.Create(Self);
         fMenObs.Caption := 'Anulación De Cuotas ';
         fMenObs.Showmodal;
         fMenObs.Free;
      End;

      Close;
      DM1.cdsCuotas.GotoBookmark(xRegistro);
   End;

End;

Procedure TfDetPagos.FormActivate(Sender: TObject);
Begin
   BitAnular.Enabled := (DM1.NivelUsuario(DM1.wUsuario) = 3);
End;

procedure TfDetPagos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// Inicio: DPP_201204_CAJ
   Dm1.cdsPais.Close;
   Dm1.cdsPais.IndexFieldNames:='';
// Fin: DPP_201204_CAJ
end;

End.


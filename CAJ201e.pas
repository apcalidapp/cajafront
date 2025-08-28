unit CAJ201e;
// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ201e
// Formulario           :   fMenObs
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Ingresar una observación para anular una transacción

// Actualizaciones      :
// HPP_201004_CAJ - HPC_201003_CAJ 18/05/2010 se coloca control transaccional a las grabaciones
// HPP_201103_CAJ - HPC_201101_CAJ 31/01/2011 anula el pago de la devolucion al fsc
// HPC_201111_CAJ  21/09/9999  Ingresar un Motivo de anulación de monto asignado
// HPP_201112_CAJ       : Se realiza el pase a producción a partir del pase HPC_201111_CAJ
// HPC_201202_CAJ       : Nueva metodo de actualizar el cronoggrama para todos los crèditos involucrados en la aplicaciòn
// DPP_201204_CAJ       : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201208_CAJ       : Se cambia actualización del Detalle de Cronograma (CRE302) luego de la ANULACIÓN
// DPP_201208_CAJ       : Pase a producción a partir del pase HPC_201208_CAJ
// HPC_201209_CAJ       : Grabar el Motivo por que se anula 
// DPP_201209_CAJ       : El pase se realiza a partir del pase HPC_201209_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, DB,
  DBClient, ppCtrls, ppBands, ppPrnabl, ppClass, ppVar, ppCache, ppProd,
  ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, ExtCtrls ;

type
  TfMenObs = class(TForm)
    GroupBox1: TGroupBox;
    mObsDat: TMemo;
    BitGrabar: TBitBtn;
    BitSalir: TBitBtn;
    procedure BitSalirClick(Sender: TObject);
    procedure BitGrabarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AnulaAportes(xAsoId,xCrefPag,xDocPag,xUsuario,xFrmPag:String);
  public
    { Public declarations }
  end;

var
  fMenObs: TfMenObs;

implementation

uses CAJDM1, CAJ201d, CAJ201c, CAJ201a;

{$R *.dfm}

procedure TfMenObs.BitSalirClick(Sender: TObject);
begin
   // Inicio: DPP_201209_CAJ   : Grabar el Motivo por que se anula
   if DM1.xSgr='ANUDESEM' then
   begin
      mObsDat.Clear;
   end;
   // Fin: DPP_201209_CAJ   : Grabar el Motivo por que se anula

   if DM1.xSgr='ANUASIG' then
   begin
      mObsDat.Clear;
   end;


If DM1.xSgr='MPE' Then
   Begin
     If Length(Trim(mObsDat.Lines.Text))=0 Then
        Begin
          MessageDlg(' Debe Ingresar El Motivo Para Otorgar Este Prestamo Extraordinario. ', mtError,[mbOk],0);
          Exit;
        End;
   End;
 Close;


end;

procedure TfMenObs.BitGrabarClick(Sender: TObject);
var xAsoId,xCreDid,xNroNabo,xCrefPag,xDocPag,xFecPre,xFecOto,xFrmPag,xSQL,xTipAso,xNroOfi,xUsuario:String;
    xRegistro: TBookmark;
     xestfon:STRING;

begin
   // Inicio: DPP_201209_CAJ   : Grabar el Motivo por que se anula
   if DM1.xSgr='ANUDESEM' then
   begin
      If Length(Trim(mObsDat.Lines.Text)) = 0 Then
      Begin
         MessageDlg(' Debe Ingresar El Motivo De Anulación.  ', mtError, [mbOk], 0);
         Exit;
      End;
      If Length(Trim(mObsDat.Lines.Text)) <= 5 Then
      Begin
         MessageDlg(' El Motivo debe tener más de 5 caracteres. ', mtError, [mbOk], 0);
         Exit;
      End;
      If MessageDlg('¿ Esta Seguro De Anular ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
      Begin
         DM1.xSgr:='ANUDESEM-G';
         Close;
      End;
   end;
   // Fin: DPP_201209_CAJ   : Grabar el Motivo por que se anula

   if DM1.xSgr='ANUASIG' then
   begin
      If Length(Trim(mObsDat.Lines.Text)) = 0 Then
      Begin
         MessageDlg(' Debe Ingresar El Motivo De Anulación de Montos Asignados.  ', mtError, [mbOk], 0);
         Exit;
      End;
      If Length(Trim(mObsDat.Lines.Text)) <= 5 Then
      Begin
         MessageDlg(' El Motivo debe tener más de 5 caracteres. ', mtError, [mbOk], 0);
         Exit;
      End;
      If MessageDlg('¿ Esta Seguro De Anular El Monto Asignado ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
      Begin
         DM1.xSgr:='ANUASIG-G';
         Close;
      End;  
   end;

If DM1.xSgr = 'ANUCUO' Then
   Begin
     If Length(Trim(mObsDat.Lines.Text)) = 0 Then
         Begin
            MessageDlg(' Debe Ingresar El Motivo De Anulación.  ', mtError, [mbOk], 0);
            Exit;
         End;
        DM1.DCOM1.AppServer.SolStartTransaction;
        Try
            xAsoId := DM1.cdsDLabo.FieldByName('ASOID').AsString;
            xCredId := DM1.cdsDLabo.FieldByName('CREDID').AsString;
            xDocPag := DM1.cdsDLabo.FieldByName('CREDOCPAG').AsString;
            xCrefPag := DM1.cdsDLabo.FieldByName('CREFPAG').AsString;
            xFrmPag := DM1.cdsDLabo.FieldByName('FORPAGID').AsString;
            fDetPagos.AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xCrefPag);
            //Inicio: DPP_201204_CAJ
            //fNPago.ActualizaCrono(xAsoId, xCreDid);
         // Inicio DPP_201208_CAJ
            {Dm1.cdsPais.First;
            While Not Dm1.cdsPais.Eof Do
            Begin
              fNPago.ActualizaCrono(xAsoId, Dm1.cdsPais.FieldByname('Credid').AsString);
              Dm1.cdsPais.Next;
            End;}
            DM1.cdsDFam.First;
            While Not Dm1.cdsDFam.Eof Do
            Begin
              xSql:='BEGIN SP_ACT_CRE302('''+xAsoId+''','''+Dm1.cdsDFam.FieldByname('Credid').AsString+''','+Dm1.cdsDFam.FieldByname('CRECUOTA').AsString+'); END;';
              DM1.DCOM1.AppServer.EjecutaSql(xSql);
              Dm1.cdsDFam.Next;
            End;
            DM1.AplicaSaldoPre(xAsoId,Dm1.cdsPais.FieldByname('Credid').AsString);
            DM1.CargaCronograma(xAsoId,xCreDid);
         // Fin DPP_201208_CAJ
            DM1.DCOM1.AppServer.SolCommit;
            Close;
        Except
            DM1.DCOM1.AppServer.SolRollBack;
            showmessage('No se pudo terminar la Operación. Por favor comuniquese con Sistemas.!');
        End;

    End

//ANULA EL PAGO DE LA DEVOLUCION AL FSC
Else If DM1.xSgr='ANUDEVFSC' Then
   Begin


    If Length(Trim(mObsDat.Lines.Text)) = 0 Then
       Begin
          MessageDlg(' Debe Ingresar El Motivo De Anulación.  ', mtError, [mbOk], 0);
          Exit;
       End;

    // Anulando devolución de fondo solidario
     XSQL := 'SELECT NUM_DEU, SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU FROM COB_FSC_PAGOS_AL_FSC WHERE ASOID = '+QuotedStr(DM1.cdsDetalle.FieldByName('ASOID').AsString)
            +' AND NROOPE = '+QuotedStr(DM1.cdsDetalle.FieldByName('NROOPE').AsString)+' AND FOPERAC='+QuotedStr(DM1.cdsDetalle.FieldByName('FOPERAC').AsString)+' AND  EST_COB_COD NOT IN (''04'',''13'') GROUP BY NUM_DEU';
     DM1.cdsQry.Close;
     DM1.cdsQry.DataRequest(xSql);
     DM1.cdsQry.Open;
     While Not DM1.cdsQry.Eof Do
       Begin
        // Actualizando la tabla de pagos al estado de anulado
        xSql := 'UPDATE COB_FSC_PAGOS_AL_FSC SET EST_COB_COD = ''13'', EST_COB_DES = ''ANULADO'', OBS_COB_ANU='''+TRIM(mObsDat.Text)+''', USU_ANU = '+QuotedStr(DM1.wUsuario)
               +', FEC_HOR_ANU = SYSDATE WHERE ASOID = '+QuotedStr(DM1.cdsDetalle.FieldByName('ASOID').AsString)+' AND NROOPE = '+QuotedStr(DM1.cdsDetalle.FieldByName('NROOPE').AsString)
               +'AND FOPERAC='+QuotedStr(DM1.cdsDetalle.FieldByName('FOPERAC').AsString)+' AND EST_COB_COD NOT IN (''04'',''13'')';
       DM1.DCOM1.AppServer.EjecutaSql(xSql);
       // Se verifica si existen pagos todavia para ese numero de deuda y se captura la ultima fecha de cobranza
       xSql := 'SELECT MAX(FEC_COB_DEU) FEC_COB_DEU FROM COB_FSC_PAGOS_AL_FSC WHERE ASOID = '+QuotedStr(DM1.cdsDetalle.FieldByName('ASOID').AsString)
              +' AND NUM_DEU = '+QuotedStr(DM1.cdsDetalle.FieldByName('NUM_DEU').AsString)+' AND EST_COB_COD NOT IN (''04'',''13'')';
       DM1.cdsQry1.Close;
       DM1.cdsQry1.DataRequest(xSql);
       DM1.cdsQry1.Open;
      // Actualizando la cabecera
      If DM1.cdsQry1.FieldByName('FEC_COB_DEU').AsString = '' Then xestfon := '02' Else xestfon := '27';
        xSql := 'UPDATE COB_FSC_DEUDA_FSC_CAB SET'
        +' IMP_COB_FSC = IMP_COB_FSC - '+FloatToStr(DM1.cdsQry.FieldByName('IMP_COB_DEU').AsFloat)
        +',IMP_SAL_FSC = NVL(IMP_SAL_FSC,0) + '+FloatToStr(DM1.cdsQry.FieldByName('IMP_COB_DEU').AsFloat)
        +', ULT_FEC_COB = '+QuotedStr(DM1.cdsQry1.FieldByName('FEC_COB_DEU').AsString)+', ID_EST_FSC = '+QuotedStr(xestfon)
        +' WHERE ASOID = '+QuotedStr(DM1.cdsDetalle.FieldByName('ASOID').AsString)+' AND NUM_DEU = '+QuotedStr(DM1.cdsQry.FieldByName('NUM_DEU').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DM1.cdsQry.Next;
      End;
     MessageDlg(' La Anulación fue Exitosa. !! ', mtInformation, [mbOk], 0);
     BitSalirClick(Self);
   End

   Else If (DM1.xSgr = 'ANU') Or (DM1.xSgr = 'EXT') Then
        Begin
            xAsoId := DM1.cdsSolicitud.fieldbyname('ASOID').AsString;
            xCreDid := DM1.cdsSolicitud.fieldbyname('CREDID').AsString;
            xNroNabo := DM1.cdsSolicitud.FieldByName('NRONABO').AsString;
            xFecPre := DM1.cdsSolicitud.FieldByName('CREFOTORG').AsString;
             xRegistro := DM1.cdsSolicitud.GetBookmark;
            If Length(Trim(mObsDat.Lines.Text)) = 0 Then
            Begin
                If DM1.xSgr = 'ANU' Then
                    MessageDlg(' Debe Ingresar El Motivo De Anulación. ', mtError, [mbOk], 0)
                Else
                    MessageDlg(' Debe Ingresar El Motivo Del Extorno. ', mtError, [mbOk], 0);

                Exit;
            End
            Else
            Begin
                DM1.DCOM1.AppServer.SolStartTransaction;
                Try
                    Screen.Cursor := crHourGlass;
                    FOtorPre.AnulaPrestamo(xAsoId, xCreDid, xNroNabo, xFecPre, DM1.xSgr);
                    FOtorPre.AnulaAct(xAsoId, xCreDid, DM1.xSgr);
                    DM1.ActSaldoPrest(xAsoId);
                    xSQL := 'UPDATE SRB000 '
                          + '   SET CREDID    = NULL,'
                          + '       CREFOTORG = NULL,'
                          + '       USRCRE    = NULL,'
                          + '       USRASIG   = NULL,'
                          + '       NROTRAN   = NULL,'
                          + '       DEPDEV    = NULL,'
                          + '       ESTDEP    = ''02'' '
                          + ' WHERE ASOID     = ' + QuotedStr(xAsoId)
                          + '   AND CREDID    = ' + QuotedStr(xCreDid);
                    DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                    FOtorPre.CrgPrestamos('P');
                    Screen.Cursor := crDefault;
                    DM1.DCOM1.AppServer.SolCommit;
                    If DM1.xSgr = 'ANU' Then
                        MessageDlg(' La Anulación fue Exitosa. !! ', mtInformation, [mbOk], 0)
                    Else
                        MessageDlg(' El Extorno fue Exitoso. !! ', mtInformation, [mbOk], 0);
                    DM1.cdsSolicitud.GotoBookmark(xRegistro);
                    Close;
                Except
                    Screen.Cursor := crDefault;
                    DM1.DCOM1.AppServer.SolRollBack;
                    showmessage('No se pudo terminar la Transacción. Por favor comuniquese con Sistemas.!');
                End;
            End;
        End
        Else
            If DM1.xSgr = 'ANUAPO' Then
            Begin
                DM1.DCOM1.AppServer.SolStartTransaction;
                Try
                    xAsoId := DM1.cdsTResol.FieldByName('ASOID').AsString;
                    xCrefPag := DM1.cdsTResol.FieldByName('TRANSFOPE').AsString;
                    xDocPag := DM1.cdsTResol.FieldByName('TRANSNOPE').AsString;
                    xUsuario := DM1.cdsTResol.FieldByName('USUARIO').AsString;
                    xFrmPag := '02';
                    AnulaAportes(xAsoId, xCrefPag, xDocPag, xUsuario, xFrmPag);
                    DM1.DCOM1.AppServer.SolCommit;
                    Close;
                Except
                    Screen.Cursor := crDefault;
                    DM1.DCOM1.AppServer.SolRollBack;
                    showmessage('No se pudo terminar la Operación. Por favor comuniquese con Sistemas..!');
                End;

            End
            Else
                If DM1.xSgr = 'ANUOFI' Then
                Begin
                End
                Else
                    If DM1.xSgr = 'MPE' Then
                    Begin
                    End
                    Else
                        If DM1.xSgr = 'DES' Then
                        Begin
                            If Length(Trim(mObsDat.Lines.Text)) = 0 Then
                            Begin
                                MessageDlg(' Debe ingresar el motivo de la Anulación.  ', mtError, [mbOk], 0);
                                Exit;
                            End;

                            DM1.DCOM1.AppServer.SolStartTransaction;
                            Try
                                xAsoId := DM1.cdsHijo.FieldByName('ASOID').AsString;
                                xCreDid := DM1.cdsHijo.FieldByName('CREDID').AsString;
                                xFecOto := DM1.cdsHijo.FieldByName('CREFOTORG').AsString;
                                xRegistro := DM1.cdsHijo.GetBookmark;
                                DM1.cdsQry1.Close;
                                DM1.cdsQry1.DataRequest('SELECT * FROM DESEFE WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND CREFOTORG=To_Date(' + QuotedStr(xFecOto) + ',''dd/mm/yyyy'') AND DOCUMENTO IS NOT NULL');
                                DM1.cdsQry1.Open;
                                If DM1.cdsQry1.RecordCount = 1 Then
                                Begin
                                    xSQL := 'UPDATE DESEFE '
                                          + '   SET ANULADO   = ''S'', '
                                          + '       MOTANUL   = ' + QuotedStr(Copy(mObsDat.Text, 1, 200))+ ','
                                          + '       USRANUL   = ' + QuotedStr(DM1.wUsuario) + ','
                                          + '       FECANUL   = SYSDATE '
                                          + ' WHERE ASOID     = ' + QuotedStr(Trim(xAsoId))
                                          + '   AND CREDID    = ' + QuotedStr(Trim(xCreDid))
                                          + '   AND CREFOTORG = To_Date(' + QuotedStr(xFecOto) + ',''dd/mm/yyyy'') '
                                          + '   AND DOCUMENTO IS NOT NULL';
                                    DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                                    DM1.cdsSolicitud.Close;
                                    DM1.cdsSolicitud.DataRequest('SELECT ASOID,CREDID,FLGCAJA,FECHACAJA,CRENUMCOMP,CAJAUSU,HORACAJA,ANULACAJA,ASOCODPAGO ' +
                                        'FROM CRE301 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND CREFOTORG=To_Date(' + QuotedStr(xFecOto) + ',''dd/mm/yyyy'')');
                                    DM1.cdsSolicitud.Open;
                                    If DM1.cdsSolicitud.RecordCount = 1 Then
                                    Begin
                                        DM1.cdsSolicitud.Edit;
                                        DM1.cdsSolicitud.FieldByName('FLGCAJA').AsString := 'N';
                                        DM1.cdsSolicitud.FieldByName('ANULACAJA').AsString := 'S';
                                        DM1.cdsSolicitud.ApplyUpdates(0);
                                    End;
                                    DM1.cdsSolicitud.Close;
//                 If fDesEfe.rdgEstAso.ItemIndex=0 Then xTipAso:='DO' Else xTipAso:='CE' ;
//                 fDesEfe.MstDesembolso(xTipAso,DM1.xOfiDes,fDesEfe.rdgEstDes.ItemIndex);
                                    DM1.cdsHijo.GotoBookmark(xRegistro);
                                    MessageDlg(' Anulación Satisfatoria !!! ', mtInformation, [mbOk], 0);
                                End
                                Else
                                Begin
                                    MessageDlg(' No Es Posible Anular El Desembolso .... ', mtError, [mbOk], 0);
                                End;

                                DM1.cdsQry1.Close;
                                DM1.DCOM1.AppServer.SolCommit;
                                Close;
                            Except
                                Screen.Cursor := crDefault;
                                DM1.DCOM1.AppServer.SolRollBack;
                                showmessage('No se pudo terminar la Operación. Por favor comuniquese con Sistemas.!');
                            End;
                        End;

End;



procedure TfMenObs.AnulaAportes(xAsoId, xCrefPag, xDocPag, xUsuario, xFrmPag: String);
var xSQL,xPerIni,xPerFin:String;
begin
xSQL:='INSERT INTO APO313(ASOID, TRANSID, USEID, USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, '+
      'TMONID,TRANSNOPE, TRANSFOPE, TRANSANO, TRANSMES, TRANSMTO, TRANSINTID, USUARIO, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, FORPAGOABR, '+
      'DPTOID, CIUDID, FREG, HREG, TRANSAAMM,APOSEC,CIAID,USUANULA,FECANULA,OBSANULA,OFDESID) SELECT ASOID, TRANSID, USEID, USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, '+
      'TMONID,TRANSNOPE, TRANSFOPE, TRANSANO, TRANSMES, TRANSMTO, TRANSINTID, USUARIO, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, FORPAGOABR, DPTOID, CIUDID, FREG, HREG, '+
      'TRANSAAMM,APOSEC,CIAID,'+QuotedStr(DM1.wUsuario)+',SYSDATE,'+QuotedStr(mObsDat.Text)+',OFDESID FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSFOPE='+QuotedStr(xCrefPag)+' AND '+
      'TRANSNOPE='+QuotedStr(xDocPag)+' AND FORPAGOID='+QuotedStr(xFrmPag)+' AND USUARIO='+QuotedStr(xUsuario);
       DM1.DCOM1.AppServer.EjecutaSql(xSQL);
xSQL:='DELETE FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSFOPE='+QuotedStr(xCrefPag)+' AND '+
      'TRANSNOPE='+QuotedStr(xDocPag)+' AND FORPAGOID='+QuotedStr(xFrmPag)+' AND USUARIO='+QuotedStr(xUsuario);
       DM1.DCOM1.AppServer.EjecutaSql(xSQL);



xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
xPerFin:=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2);

xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
      'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
      'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
DM1.cdsAportes.Close;
DM1.cdsAportes.DataRequest(xSQL);
DM1.cdsAportes.Open;
TNumericField(DM1.cdsAportes.fieldbyname('APOVALOR')).DisplayFormat:='###,##0.#0';
TNumericField(DM1.cdsAportes.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
TNumericField(DM1.cdsAportes.fieldbyname('PORPAGAR')).DisplayFormat:='###,##0.#0';
end;

end.

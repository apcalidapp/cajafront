////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ201b.pas
// Formulario              : fCronoPag
// Fecha de Creación       :
// Autor                   : SACSA
// Objetivo                : Cronograma de Pagos
// Actualizaciones         :
//                         : HPP_200905_CAJ - realizado por JCARBONEL
//                         : HPP_200906_CAJ - F3 SAR 2009-0483  DAD-JD-2009-0103 : Daniel Fernández - Fecha : 15/06/2009 - Muestra la situación (Tipo de Asociado) con el cual se generó el crédito
//                         : HPP_201004_CAJ - por JDCRUZ - SAR2010-0247 - deshabilita opcion de marcar cuotas refinanciado
//                         : HPP_201101_CAJ - por EALVA - Memorándum 024-2010-DM-CB - SAR2010-0293 - Habilitar la opción marcar cuotas diferida y vencidas
//                         : HPC_201202_CAJ - DESHABILITA PAGAR DESDE Y PAGAR CON DOBLE CLICK SOBRE LA CUOTA.
// DPP_201204_CAJ          : Se realiza el pase a producción a partir del HPC_201202_CAJ
//                           HPC_201205_CAJA - por RMEDINA SE DESACTIVA BOTON DE PAGO INDIVIDUAL
// DPP_201206_CAJ          : Se realiza el pase a producción a partir del HPC_201205_CAJ
// HPC_201208_CAJ          : Se actualiza Fondo de Desgravamen en la cobranza
// DPP_201208_CAJ          : Pase a producción a partir del pase HPC_201208_CAJ
// HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda


Unit CAJ201b;

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, ExtCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, Db,
   ppDB, ppDBPipe, ppCtrls, ppBands, ppPrnabl, ppClass, ppVar, ppCache,
   ppComm, ppRelatv, ppProd, ppReport,
   ppParameter, ppModule, daDataModule, ppEndUsr;
Type
   TfCronoPag = Class(TForm)
      GroupBox1: TGroupBox;
      lblEstado: TLabel;
      BitMarcar: TBitBtn;
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      EdtDesUse: TEdit;
      EdtFecDes: TEdit;
      EdtCodMod: TEdit;
      EdtNomGen: TEdit;
      EdtFecPre: TEdit;
      EdtCreDid: TEdit;
      EdtDesTip: TEdit;
      Panel2: TPanel;
      EdtMonto: TEdit;
      EdtNumCuo: TEdit;
      EdtMoneda: TEdit;
      ChkSolicitud: TCheckBox;
      gBPagos: TGroupBox;
      dtgPagos: TwwDBGrid;
      BitSalir: TBitBtn;
      BitPagar: TBitBtn;
      GroupBox2: TGroupBox;
      BitPrint: TBitBtn;
      ChkFoto: TCheckBox;
      ppDBEstCta: TppDBPipeline;
      BitProc: TBitBtn;
      ppREstCta: TppReport;
      ppParameterList1: TppParameterList;
      BitDetPag: TBitBtn;
    ppDesigner1: TppDesigner;
    ppHeaderBand1: TppHeaderBand;
    ppSystemVariable2: TppSystemVariable;
    ppLine4: TppLine;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLblTitulo: TppLabel;
    ppLabel21: TppLabel;
    ppLblCodMod: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    pplblTipCre: TppLabel;
    pplblNomGen: TppLabel;
    pplblNumPre: TppLabel;
    ppLabel25: TppLabel;
    pplblFecPre: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    pplblUse: TppLabel;
    pplblMonto: TppLabel;
    ppLabel28: TppLabel;
    pplblNumCuo: TppLabel;
    ppLabel29: TppLabel;
    pplblTipCli: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    ppLabel42: TppLabel;
    ppShpImg: TppShape;
    ppImage1: TppImage;
    ppLabel20: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppLblInt: TppLabel;
    ppLblFlat: TppLabel;
    ppLine5: TppLine;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLblCuenta: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLblOriOto: TppLabel;
    pplblRotulo: TppLabel;
    pplblRot02: TppLabel;
    ppLblTipDes: TppLabel;
    ppLblEstado: TppLabel;
    ppLblCuotas: TppLabel;
    ppLabel76: TppLabel;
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
    ppLabel58: TppLabel;
    ppLabel71: TppLabel;
    ppLabel70: TppLabel;
    ppLabel79: TppLabel;
    ppLabel80: TppLabel;
    pplblTipCliOtorg: TppLabel;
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
    ppDBText10: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine6: TppLine;
    ppLine1: TppLine;
    ppLabel1: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLabel2: TppLabel;
    lblSalTot: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLblCuoVen: TppLabel;
    pplblCuoPen: TppLabel;
    ppLabel32: TppLabel;
    pplblMonPag: TppLabel;
    ppLNota1: TppLabel;
    ppLine7: TppLine;
    ppLabel43: TppLabel;
    ppLabel46: TppLabel;
    ppLabel45: TppLabel;
      ppLabel44: TppLabel;
      ppLblUser: TppLabel;
      ppDBCalc6: TppDBCalc;
      ppLblApro: TppLabel;
      ppLNota2: TppLabel;
      ppLabel33: TppLabel;
      lblVen: TppLabel;
      lblPen: TppLabel;
      lblTot: TppLabel;
      ppLabel69: TppLabel;
      ppLabel75: TppLabel;
      ppLabel74: TppLabel;
      ppLabel73: TppLabel;
      ppLabel72: TppLabel;
      ppLabel56: TppLabel;
      ppLabel57: TppLabel;
      ppLabel77: TppLabel;
      ppLabel78: TppLabel;
      ppLblCuoDif: TppLabel;
      lblDif: TppLabel;
// Inicio: DPP_201208_CAJ
      ppDBText11: TppDBText;
      ppDBCalc7: TppDBCalc;
      ppLabel59: TppLabel;
      ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppLblDesgravamen: TppLabel;
// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    lblSalVen: TLabel;
    lblSalDif: TLabel;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
// Fin: DPP_201208_CAJ
      Procedure BitSalirClick(Sender: TObject);
      Procedure FormCreate(Sender: TObject);
      Procedure dtgPagosDrawDataCell(Sender: TObject; Const Rect: TRect; Field: TField; State: TGridDrawState);
      Procedure FormActivate(Sender: TObject);
      Procedure dtgPagosRowChanged(Sender: TObject);
      Procedure BitMarcarClick(Sender: TObject);
      Procedure dtgPagosDblClick(Sender: TObject);
      //Inicio: DPP_201206_CAJ
      //Procedure BitPagarClick(Sender: TObject);
      //Fin: DPP_201206_CAJ
      Procedure BitPrintClick(Sender: TObject);
      Procedure ChkSolicitudClick(Sender: TObject);
      Procedure BitProcClick(Sender: TObject);

      Procedure BitDetPagClick(Sender: TObject);

   Private
      { Private declarations }
      xSaldoP: Currency;
      Function vrfMarca(xDataSet: tDataSet): String;
      Function VrfSaldo(xAsoId, xIdEval: String): Currency;
// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
      Procedure GeneraCuotasVencidas;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
   Public
      { Public declarations }
      Procedure LimpiaFlgvar(xAsoId, xCreDid: String);
      Procedure GrabaFlgvar(xAsoId, xCreDid, xCreCuota: String);
   End;
Var
   fCronoPag: TfCronoPag;

Implementation

Uses CAJDM1, CAJ201c, CAJ201d, CAJ201a,
     CAJ201f;
{$R *.dfm}

Procedure TfCronoPag.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfCronoPag.GrabaFlgvar(xAsoId, xCreDid, xCreCuota: String);
Begin
   DM1.cdsQry3.Close;
   DM1.cdsQry3.DataRequest('SELECT ASOID,CREDID,CRECUOTA,FLAGVAR FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND CRECUOTA=' + QuotedStr(Trim(xCreCuota)) + ' AND FLAGVAR=''S'' ');
   DM1.cdsQry3.Open;
   If DM1.cdsQry3.RecordCount = 1 Then
   Begin
      DM1.cdsQry3.Edit;
      DM1.cdsQry3.FieldByName('FLAGVAR').AsString := ' ';
      DM1.cdsQry3.ApplyUpdates(0);
   End;
   DM1.cdsQry3.Close;
End;

Procedure TfCronoPag.LimpiaFlgvar(xAsoId, xCreDid: String);
Var
   xCreCuota: String;
Begin
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest('SELECT ASOID,CREDID,CRECUOTA,FLAGVAR FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND FLAGVAR=''S'' ');
   DM1.cdsQry2.Open;
   If DM1.cdsQry2.RecordCount > 0 Then
   Begin
      DM1.cdsQry2.First;
      While Not DM1.cdsQry2.Eof Do
      Begin
         xCreCuota := DM1.cdsQry2.FieldByName('CRECUOTA').AsString;
         GrabaFlgvar(xAsoId, xCreDid, xCreCuota);
         DM1.cdsQry2.Next;
      End;
   End;
   DM1.cdsQry2.Close;

End;

Procedure TfCronoPag.FormCreate(Sender: TObject);
Begin
   dtgPagos.SetControlType('FLAGVAR', fctCheckBox, 'S;N');
End;

Procedure TfCronoPag.dtgPagosDrawDataCell(Sender: TObject;
   Const Rect: TRect; Field: TField; State: TGridDrawState);
Begin
   If (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '21') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '23') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '26') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '24') Then
   Begin
      dtgPagos.Canvas.Font.Color := clGreen;
      dtgPagos.DefaultDrawDataCell(rect, Field, State);
   End;
   If (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '12') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '22') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '29') Then
   Begin
      dtgPagos.Canvas.Font.Color := $00FF5BFF;
      dtgPagos.DefaultDrawDataCell(rect, Field, State);
   End;
   If (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '13') Or
      (DM1.cdsCuotas.FieldByName('CREESTID').AsString = '04') Then
   Begin
      dtgPagos.Canvas.Font.Color := clRed;
      dtgPagos.DefaultDrawDataCell(rect, Field, State);
   End;
End;

Procedure TfCronoPag.FormActivate(Sender: TObject);
Var
   xCrecapital, xCremtoint, xCremtoflat, xCremtocob, xCremto: Currency;
// Inicio: DPP_201208_CAJ
   xCremtoDesgrav : Currency;
// Fin: DPP_201208_CAJ
   xAsoId, xCreDid: String;
Begin
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCrecapital := 0;
   xCremtoint := 0;
   xCremtoflat := 0;
// Inicio: DPP_201208_CAJ
   xCremtoDesgrav:=0;
// Fin: DPP_201208_CAJ
   xCremtocob := 0;
   xCremto := 0;
   DM1.cdsQry.Close;
// Inicio: DPP_201208_CAJ
   //DM1.cdsQry.DataRequest('SELECT SUM(CRECAPITAL) AS CRECAPITAL,SUM(CREMTOINT) AS CREMTOINT,SUM(CREMTOFLAT) AS CREMTOFLAT,SUM(CREMTOCOB) AS CREMTOCOB,SUM(CREMTO) AS CREMTO FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' Group By ASOID,CREDID');
   DM1.cdsQry.DataRequest('SELECT SUM(CRECAPITAL) AS CRECAPITAL,SUM(CREMTOINT) AS CREMTOINT,SUM(CREMTOFLAT) AS CREMTOFLAT,SUM(MONCOBDESGRAV) AS MONCOBDESGRAV,SUM(CREMTOCOB) AS CREMTOCOB,SUM(CREMTO) AS CREMTO FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' Group By ASOID,CREDID');
// Fin: DPP_201208_CAJ
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      xCrecapital := DM1.cdsQry.fieldbyname('CRECAPITAL').AsCurrency;
      xCremtoint := DM1.cdsQry.fieldbyname('CREMTOINT').AsCurrency;
      xCremtoflat := DM1.cdsQry.fieldbyname('CREMTOFLAT').AsCurrency;
// Inicio: DPP_201208_CAJ
      xCremtoDesgrav := DM1.cdsQry.fieldbyname('MONCOBDESGRAV').AsCurrency;
// Fin: DPP_201208_CAJ
      xCremtocob := DM1.cdsQry.fieldbyname('CREMTOCOB').AsCurrency;
      xCremto := DM1.cdsQry.fieldbyname('CREMTO').AsCurrency;
   End
   Else
   Begin
      xCrecapital := 0;
      xCremtoint := 0;
      xCremtoflat := 0;
   // Inicio: DPP_201208_CAJ
      xCremtoDesgrav := 0;
   // Fin: DPP_201208_CAJ
      xCremtocob := 0;
      xCremto := 0;
   End;
   DM1.cdsQry.Close;
   dtgPagos.ColumnByName('CREFVEN').FooterValue := 'Total';
   dtgPagos.ColumnByName('CRECAPITAL').FooterValue := FloatToStrF(xCrecapital, ffNumber, 10, 2);
   dtgPagos.ColumnByName('CREMTOINT').FooterValue := FloatToStrF(xCremtoint, ffNumber, 10, 2);
   dtgPagos.ColumnByName('CREMTOFLAT').FooterValue := FloatToStrF(xCremtoflat, ffNumber, 10, 2);
// Inicio: DPP_201208_CAJ
   dtgPagos.ColumnByName('MOCOBDESGRAV').FooterValue := FloatToStrF(xCremtoDesgrav, ffNumber, 10, 2);
// Fin: DPP_201208_CAJ
   dtgPagos.ColumnByName('CREMTOCOB').FooterValue := FloatToStrF(xCremtocob, ffNumber, 10, 2);
   dtgPagos.ColumnByName('CREMTO').FooterValue := FloatToStrF(xCremto, ffNumber, 10, 2);
   BitMarcar.Enabled:= true;

// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
   GeneraCuotasVencidas;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
End;

Procedure TfCronoPag.dtgPagosRowChanged(Sender: TObject);
Begin
   If DM1.cdsCuotas.FieldByName('FLAGVAR').AsString = 'S' Then
      BitMarcar.Caption := 'DesMarcar'
   Else
      BitMarcar.Caption := 'Marcar';
End;


Procedure TfCronoPag.BitMarcarClick(Sender: TObject);
Var
   xAsoId, xCreDid, xCreCuota, xSQL, xNroEval, xfecCalculo, x, y: String;
   xRegistro: TBookmark;
   xRegPrest: TBookmark;
   xSaldoAct, xSaldoSol: Real;
Begin
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
   xRegPrest := DM1.cdsSolicitud.GetBookmark;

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

   If ChkSolicitud.Checked Then
   Begin
      xAsoId := DM1.cdsAso.fieldbyname('ASOID').AsString;
      xNroEval := DM1.NroEval(xAsoId);
      xSaldoAct := 0;
      xSaldoSol := 0;
      xfecCalculo := Trim(Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2));
   // Inicio: DPP_201208_CAJ
      //xSQL := 'SELECT ASOID,CREDID,CRECUOTA, CASE WHEN CREANO||CREMES>' + QuotedStr(xfecCalculo) + ' THEN (NVL(CREAMORT,0)+NVL(CREFLAT,0))-NVL(CREMTOCOB,0) ELSE NVL(CREMTO,0)-NVL(CREMTOCOB,0)  END AS ABONO '
        xSQL := 'SELECT ASOID,CREDID,CRECUOTA, CASE WHEN CREANO||CREMES>' + QuotedStr(xfecCalculo) + ' THEN (NVL(CREAMORT,0)+NVL(CREFLAT,0)+NVL(MONPACDESGRAV,0))-NVL(CREMTOCOB,0) ELSE NVL(CREMTO,0)-NVL(CREMTOCOB,0)  END AS ABONO '
   // Fin: DPP_201208_CAJ
            + '  FROM CRE302 A '
            + ' WHERE EXISTS ( SELECT ASOID,CREDID '
            + '                  FROM (SELECT ASOID,CREDID,CRECUOTA,CREMTO '
            + '                          FROM EVAL_SAL_CRE_PAG '
            + '                         WHERE ASOID   = ' + QuotedStr(xAsoId)
            + '                           AND IDEVAL  = ' + QuotedStr(xNroEval)
            + '                           AND FECEVAL =' + QuotedStr(DateToStr(DM1.FechaSys))
            + '                       ) '
            + '                 WHERE A.ASOID    = ASOID '
            + '                   AND A.CREDID   = CREDID '
            + '                   AND A.CRECUOTA = CRECUOTA '
            + '              ) '
            + '   AND A.CREESTID IN (''02'',''11'',''27'',''31'') '
            + '   AND ASOID      = ' + QuotedStr(xAsoId)
            + '   AND CREDID     = ' + QuotedStr(xCreDid);
      DM1.cdsPais.Close;
      DM1.cdsPais.DataRequest(xSQL);
      DM1.cdsPais.Open;
      If DM1.cdsPais.RecordCount > 0 Then
      Begin
         DM1.cdsPais.First;
         While Not DM1.cdsPais.Eof Do
         Begin
            xSaldoAct := xSaldoAct + DM1.cdsPais.FieldByName('ABONO').AsFloat;
            DM1.cdsPais.Next;
         End;
      End;
      xRegistro := DM1.cdsCuotas.GetBookmark;
      DM1.cdsPais.First;
      While Not DM1.cdsPais.Eof Do
      Begin
         xAsoId := DM1.cdsPais.FieldByName('ASOID').AsString;
         xCredId := DM1.cdsPais.FieldByName('CREDID').AsString;
         xCreCuota := DM1.cdsPais.FieldByName('CRECUOTA').AsString;
         xSQL := 'UPDATE CRE302 '
               + '   SET FLAGVAR  = ''S'' '
               + ' WHERE ASOID    = ' + QuotedStr(Trim(xAsoId))
               + '   AND CREDID   = ' + QuotedStr(Trim(xCreDid))
               + '   AND CRECUOTA = ' + QuotedStr(Trim(xCreCuota));
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         DM1.cdsPais.Next;
      End;
      DM1.cdsPais.Close;
      fNpago.ActualizaCrono(xAsoId, xCreDid);
      DM1.cdsCuotas.GotoBookmark(xRegistro);
      dtgPagos.SetFocus;
   End
   Else
   Begin
      If (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '02') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '11')
          Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '27') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '31') Then
      Begin
         xRegistro := DM1.cdsCuotas.GetBookmark;
         xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
         xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
         xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
         xRegistro := DM1.cdsCuotas.GetBookmark;
         xfecCalculo := Trim(Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2));
         If (DM1.cdsCuotas.FieldByName('CREFVEN').AsString = DM1.cdsCuotas.FieldByName('CREFVENINI').AsString)
             And (xfecCalculo < Trim(Copy(DM1.cdsCuotas.FieldByName('CREFVEN').AsString, 7, 4) + Copy(DM1.cdsCuotas.FieldByName('CREFVEN').AsString, 4, 2)))
             Then
            Begin
               MessageDlg(' SOLO DISPONIBLE PARA CUOTAS VENCIDAS Y DIFERIDAS', mtError, [mbOk], 0);
               Exit;
            End;

         If DM1.cdsCuotas.FieldByName('FLAGVAR').AsString = 'S' Then
         Begin
            BitMarcar.Caption := 'Marcar';
            xSQL := 'UPDATE CRE302 '
                  + '   SET FLAGVAR  = ''N'' '
                  + ' WHERE ASOID    = ' + QuotedStr(Trim(xAsoId))
                  + '   AND CREDID   = ' + QuotedStr(Trim(xCreDid))
                  + '   AND CRECUOTA = ' + QuotedStr(Trim(xCreCuota));
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            fNpago.ActualizaCrono(xAsoId, xCreDid);
            DM1.cdsCuotas.GotoBookmark(xRegistro);
            dtgPagos.SetFocus;
         End
         Else
         Begin
            BitMarcar.Caption := 'DesMarcar';
            xSQL := 'UPDATE CRE302 '
                  + '   SET FLAGVAR  = ''S'' '
                  + ' WHERE ASOID    = ' + QuotedStr(Trim(xAsoId))
                  + '   AND CREDID   = ' + QuotedStr(Trim(xCreDid))
                  + '   AND CRECUOTA = ' + QuotedStr(Trim(xCreCuota));
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            fNpago.ActualizaCrono(xAsoId, xCreDid);
            DM1.cdsCuotas.GotoBookmark(xRegistro);
            dtgPagos.SetFocus;
         End;
      End
      Else
      Begin
         MessageDlg(' CUOTA NO ESTA PENDIENTE DE PAGO', mtInformation, [mbOk], 0);
         dtgPagos.SetFocus;
      End;
   End;

   DM1.cdsSolicitud.GotoBookmark(xRegPrest);

End;


Procedure TfCronoPag.dtgPagosDblClick(Sender: TObject);
Var
   xAsoId, xCredId, xCreCuota, xCreCuoFin, xfCalc: String;
   xRegistro: TBookmark;
   xSQL: String;

Begin
   If dtgPagos.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
   xRegistro := DM1.cdsCuotas.GetBookmark;
   xSaldoP := 0.00;
   DM1.xSal := 'A';
   DM1.xGrabaExc := 'N';
   If ((DM1.cdsCuotas.fieldbyname('CREESTID').AsString <> '02') And (DM1.cdsCuotas.fieldbyname('CREESTID').AsString <> '11') And (DM1.cdsCuotas.fieldbyname('CREESTID').AsString <> '27') And (DM1.cdsCuotas.fieldbyname('CREESTID').AsString <> '31')) And (DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency = 0) Then
      Exit;
   If (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '14') And (DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency = 0) Then Exit;
   If DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency > 0 Then
   Begin
      xSQL := 'SELECT * FROM CRE310 '
            + ' WHERE ASOID     = ' + QuotedStr(Trim(xAsoId))
            + '   AND CREDID    = ' + QuotedStr(Trim(xCreDid))
            + '   AND CRECUOTA  = ' + QuotedStr(xCreCuota)
            + '   AND CREESTID <> ''13''  '
            + ' Order By CREFPAG ';
      DM1.cdsDLabo.Close;
      DM1.cdsDLabo.DataRequest(xSQL);
      DM1.cdsDLabo.Open;
      TNumericField(DM1.cdsDLabo.fieldbyname('CREMTOCOB')).DisplayFormat := '###,###.#0';
      TNumericField(DM1.cdsDLabo.fieldbyname('CREMTOCUO')).DisplayFormat := '###,###.#0';
      If DM1.cdsDLabo.RecordCount > 0 Then
      Begin
         fDetPagos := Nil;
         fDetPagos := tfDetPagos.Create(Self);
         //Inicio: DPP_201206_CAJ
         //SE DESACTIVA BOTON DE PAGO INDIVIDUAL
         (*
         Case DM1.cdsCuotas.fieldbyname('CREESTID').AsInteger Of
            2: fDetPagos.dtgDetPag.IndicatorButton.Enabled := True;
            11: fDetPagos.dtgDetPag.IndicatorButton.Enabled := True;
            27: fDetPagos.dtgDetPag.IndicatorButton.Enabled := True;
            31: fDetPagos.dtgDetPag.IndicatorButton.Enabled := True;
         End;
         *)
         //Fin: DPP_201206_CAJ
         fDetPagos.Showmodal;
         fDetPagos.Free;
         DM1.cdsCuotas.GotoBookmark(xRegistro);
      End;
   End;

End;

Function TfCronoPag.vrfMarca(xDataSet: tDataSet): String;
Var
   xMarca: String;
Begin
   xMarca := 'N';
   xDataSet.First;
   While Not xDataSet.Eof Do
   Begin
      If xDataSet.FieldByName('FLAGVAR').AsString = 'S' Then
      Begin
         xMarca := 'S';
         Result := xMarca;
      End;
      xDataSet.Next;
   End;
   Result := xMarca;
End;

Function TfCronoPag.VrfSaldo(xAsoId, xIdEval: String): Currency;
Var
   xSQL: String;
   xSaldo: Currency;
Begin
   xSaldo := 0;
   xSQL := 'SELECT SUM(NVL(SALPAG,0)) SALPAG '
         + '  FROM EVAL_SAL_CRE_PRE '
         + ' WHERE ASOID  = ' + QuotedStr(xAsoId)
         + '   AND IDEVAL = ' + QuotedStr(xIdEval);
   DM1.cdsListaCred.Close;
   DM1.cdsListaCred.DataRequest(xSQL);
   DM1.cdsListaCred.Open;
   If DM1.cdsListaCred.FieldByName('SALPAG').AsCurrency > 0 Then
   Begin
      xSaldo := DM1.cdsListaCred.FieldByName('SALPAG').AsCurrency;
   End;
   DM1.cdsListaCred.Close;
   Result := xSaldo;
End;

Procedure TfCronoPag.BitPrintClick(Sender: TObject);
Var
   xAsoId, xCredId, xfVenc, xfCalc: String;
   xSalAnt, xSalVen, xSalDif: Currency;
   xCuoPen, xCuoVen, xCuoDif: Integer;
   xRegistro: TBookmark;
Begin
   If dtgPagos.DataSource.DataSet.RecordCount = 0 Then Exit;
   xRegistro := DM1.cdsCuotas.GetBookmark;
   DM1.xSgr := 'REP';
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   lblSalTot.Caption := FormatFloat('###,###.00', DM1.SaldoActual(xAsoId, xCreDid, '1'));
   ppLblCodMod.Caption := DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
   If Length(Trim(DM1.cdsSolicitud.FieldByName('FLGREFI').AsString)) > 0 Then
      pplblTipCre.Caption := Trim(DM1.cdsSolicitud.FieldByName('TIPCREID').AsString) + '-' + DM1.RecuperaDatos('CRE110', 'TIPCREID', DM1.cdsSolicitud.FieldByName('TIPCREID').AsString, 'TIPCREDES') + '    [REFINANCIADO]'
   Else
      pplblTipCre.Caption := Trim(DM1.cdsSolicitud.FieldByName('TIPCREID').AsString) + '-' + DM1.RecuperaDatos('CRE110', 'TIPCREID', DM1.cdsSolicitud.FieldByName('TIPCREID').AsString, 'TIPCREDES') + '    [NORMAL]';
   ppLblEstado.Caption := Trim(lblEstado.Caption);
   pplblNomGen.Caption := DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString;
   ppLblCuenta.Caption := DM1.cdsAso.FieldByName('ASONCTA').AsString + ' - [' + DM1.cdsAso.FieldByName('SITCTA').AsString + ']';
   pplblNumPre.Caption := DM1.cdsSolicitud.FieldByName('CREDID').AsString;
   pplblFecPre.Caption := DM1.cdsSolicitud.FieldByName('CREFOTORG').AsString;
   ppLblOriOto.Caption := Copy(DM1.cdsSolicitud.FieldByName('CREDID').AsString, 1, 2) + ' -  ' + DM1.CrgDescrip('OFDESID=' + QuotedStr(Trim(Copy(DM1.cdsSolicitud.FieldByName('CREDID').AsString, 1, 2))), 'APO110', 'OFDESNOM');
   pplblUse.Caption := Trim(EdtDesUse.Text);
   pplblMonto.Caption := FormatFloat('###,###.#0', DM1.cdsSolicitud.FieldByName('CREMTOOTOR').AsFloat);
   pplblNumCuo.Caption := FormatFloat('###,###', DM1.cdsSolicitud.FieldByName('CRENUMCUO').AsFloat);
   ppLblInt.Caption := FormatFloat('##0.#0', DM1.cdsSolicitud.FieldByName('CREINTERES').AsFloat);

// Inicio: DPP_201208_CAJ
   ppLblDesgravamen.Caption := FormatFloat('##0.000%', DM1.cdsSolicitud.FieldByName('TASFONDES').AsFloat);
// Fin: DPP_201208_CAJ


   ppLblFlat.Caption := FormatFloat('##0.#0', DM1.cdsSolicitud.FieldByName('CREDFLAT').AsFloat);
   pplblTipCliOtorg.Caption := DM1.cdsSolicitud.FieldByName('ASOTIPID').AsString + ' - ' + DM1.RecuperaDatos('APO107','ASOTIPID',DM1.cdsSolicitud.FieldByName('ASOTIPID').AsString,'ASOTIPDES');
   pplblTipCli.Caption := DM1.cdsAso.fieldbyname('ASOTIPID').AsString + ' - ' + DM1.RecuperaDatos('APO107', 'ASOTIPID', DM1.cdsAso.fieldbyname('ASOTIPID').AsString, 'ASOTIPDES');
   ppLblTipDes.Caption := Trim(DM1.cdsSolicitud.FieldByName('TIPDESEID').AsString) + '-' + DM1.RecuperaDatos('CRE104', 'TIPDESEID', DM1.cdsSolicitud.FieldByName('TIPDESEID').AsString, 'TIPDESEABR');
   DM1.cdsCuotas.First;
   xSalAnt := 0;
   xSalVen := 0;
   xSalDif := 0;
   xCuoVen := 0;
   xCuoPen := 0;
   xCuoDif := 0;
   xfCalc := Trim(Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2));
   While Not DM1.cdsCuotas.Eof Do
   Begin
      If (DM1.cdsCuotas.fieldbyname('CREFVEN').AsString <> DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString) And ((DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '02') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '11') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '27')) Then
      Begin
         xCuoDif := xCuoDif + 1;
         xSalDif := xSalDif + (DM1.cdsCuotas.fieldbyname('CREMTO').AsCurrency - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency);
      End;
      If (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '02') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '11') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '27') Then
      Begin
         xfVenc := Trim(DM1.cdsCuotas.fieldbyname('CREANO').AsString + DM1.cdsCuotas.fieldbyname('CREMES').AsString);
         If (xfVenc > xfCalc) And (DM1.cdsCuotas.fieldbyname('CREFVEN').AsString = DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString) Then
         Begin
         // Inicio: DPP_201208_CAJ
         // xSalAnt := xSalAnt + (DM1.cdsCuotas.fieldbyname('CREAMORT').AsCurrency + DM1.cdsCuotas.fieldbyname('CREFLAT').AsCurrency) - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency;
            xSalAnt := xSalAnt + (DM1.cdsCuotas.fieldbyname('CREAMORT').AsCurrency + DM1.cdsCuotas.fieldbyname('CREFLAT').AsCurrency + DM1.cdsCuotas.fieldbyname('MONPACDESGRAV').AsCurrency) - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency;
         // Fin: DPP_201208_CAJ
            xCuoPen := xCuoPen + 1;
         End
         Else
            If DM1.cdsCuotas.fieldbyname('CREFVEN').AsString = DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString Then
            Begin
               xSalVen := xSalVen + (DM1.cdsCuotas.fieldbyname('CREMTO').AsCurrency - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency);
               xCuoVen := xCuoVen + 1;
            End;
      End;
      DM1.cdsCuotas.Next;
   End;
   lblDif.Caption := '(' + FormatFloat('###,##0', xCuoDif) + ')';
   lblVen.Caption := '(' + FormatFloat('###,##0', xCuoVen) + ')';
   lblPen.Caption := '(' + FormatFloat('###,##0', xCuoPen) + ')';
   lblTot.Caption := '(' + FormatFloat('###,##0', xCuoVen + xCuoPen + xCuoDif) + ')';
   If DM1.cdsSolicitud.FieldByName('FORPAGOID').AsString = '18' Then
      ppLNota2.Caption := 'POR EL "BANCO DE LA NACION"'
   Else
      ppLNota2.Caption := 'POR "PLANILLA DE HABERES"';
   ppLblCuoDif.Caption := FormatFloat('###,###.00', xSalDif);
   ppLblCuoVen.Caption := FormatFloat('###,###.00', xSalVen);
   pplblCuoPen.Caption := FormatFloat('###,###.00', xSalAnt);
   pplblMonPag.Caption := FormatFloat('###,###.00', xSalVen + xSalAnt + xSalDif);
   DM1.cdsAbonoCuotas.Close;
   DM1.cdsAbonoCuotas.DataRequest('SELECT COUNT(ASOID) AS CUOPEN FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND CREESTID IN (''02'',''11'',''27'',''31'') ');
   DM1.cdsAbonoCuotas.Open;
   ppLblCuotas.Caption := '( ' + lblTot.Caption + '-Cuotas Por Pagar )';
   DM1.cdsAbonoCuotas.Close;
   DM1.cdsAsoX.Close;
   DM1.cdsAsoX.DataRequest('SELECT ASOID,CREDID,CRECUOTA,CREFVEN,CREMTO,CASE WHEN CREFVEN<>CREFVENINI THEN ''(D)'' ELSE NULL END AS REPRO ,  ' +
      'CASE WHEN NVL(CREMTOCOB,0)=0 THEN NVL(CREAMORT,0)   ELSE NVL(CRECAPITAL,0)  END AS AMORT, ' +
      'CASE WHEN NVL(CREMTOCOB,0)=0 THEN NVL(CREINTERES,0) ELSE NVL(CREMTOINT,0)   END AS INTER, ' +
      'CASE WHEN NVL(CREMTOCOB,0)=0 THEN NVL(CREFLAT,0)    ELSE NVL(CREMTOFLAT,0)  END AS GASTO, ' +
   // Inicio: DPP_201208_CAJ
      'CASE WHEN NVL(CREMTOCOB,0)=0 THEN NVL(MONPACDESGRAV,0)  ELSE NVL(MONCOBDESGRAV,0)  END AS DESGRAV, ' +
   // Fin: DPP_201208_CAJ
      'NVL(CREMTOCOB,0) CREMTOCOB,NVL(CREMTOEXC,0)-NVL(CREAPLEXC,0) CREMTOEXC,CREESTADO FROM CRE302 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' ORDER BY CREDID,CRECUOTA');
   DM1.cdsAsoX.Open;
   ppLblTitulo.Caption := 'CRONOGRAMA DE PAGOS N°: ' + pplblNumPre.Caption + '  al: ' + DateToStr(DM1.FechaSys);
   If ChkFoto.Checked = True Then
   Begin
      ppShpImg.Visible := True;
      ppImage1.Visible := True;

   End
   Else
   Begin
      ppShpImg.Visible := False;
      ppImage1.Visible := False;
   End;
   ppLblUser.Caption := 'Impreso por   : ' + DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.wUsuario)), 'TGE006', 'USERNOM');
   ppLblApro.Caption := 'Otorgado por  : ' + DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.cdsSolicitud.FieldByName('USUARIO').AsString)), 'TGE006', 'USERNOM');

   ppREstCta.Print;
   ppREstCta.Cancel;
   DM1.cdsAsoX.Close;
   DM1.cdsCuotas.GotoBookmark(xRegistro);
   dtgPagos.SetFocus;

End;

Procedure TfCronoPag.ChkSolicitudClick(Sender: TObject);
Var
   xAsoId, xNroEval: String;
Begin
   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      ChkSolicitud.Checked := False;
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;
   xAsoId := DM1.cdsAso.fieldbyname('ASOID').AsString;
   xNroEval := DM1.NroEval(xAsoId);
   If FOtorPre.ChkSolicitud(xAsoId) = '2' Then
   Begin
      ChkSolicitud.Checked := False;
      MessageDlg('No EXISTE Ninguna SOLICITUD APROBADA!!!', mtError, [mbOk], 0);
      Exit;
   End;
   If FOtorPre.ChkSolicitud(xAsoId) = '1' Then
   Begin
      ChkSolicitud.Checked := False;
      MessageDlg('La SOLICITUD Generada Se Encuentra OBSERVADA!!!', mtError, [mbOk], 0);
      Exit;
   End;
   If FOtorPre.ChkSolicitud(xAsoId) = '0' Then
   Begin
      If VrfSaldo(xAsoId, xNroEval) > 0 Then
      Begin
       BitMarcar.Enabled:= true;
      End
      Else
      Begin
         ChkSolicitud.Checked := False;
         MessageDlg(' NO Registra Ningun Saldo Pendiente Para Ser COBRADO POR SOLICITUD DE CREDITOS!!!', mtError, [mbOk], 0);
         Exit;
      End;
   End;

End;

Procedure TfCronoPag.BitProcClick(Sender: TObject);
Var
   xAsoId, xCreDid, xCreCuota, xfCalc, xfVen, xSql: String;
   xRegistro: TBookmark;
   xTipo: Integer;
   xAplicaAccion: Boolean;
Begin
   If DM1.cdsSolicitud.FieldByName('CREESTID').AsString = '31' Then Exit;
   xTipo := DM1.cdsCuotas.FieldByName('CREESTID').AsInteger;
   Case xTipo Of
      14:
         Begin
         End
   Else
      Exit;
   End;
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
   xfCalc := Trim(Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2));
   xfVen := DM1.cdsCuotas.FieldByName('CREANO').AsString + DM1.cdsCuotas.FieldByName('CREMES').AsString;
   xAplicaAccion := False;
   xRegistro := DM1.cdsCuotas.GetBookmark;
   If MessageDlg('¿Esta Seguro De Cambiar El Estado De La Cuota?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
   Begin
      If DM1.cdsCuotas.FieldByName('CREESTID').AsString = '14' Then
      Begin
         DM1.cdsHijo.Close;
         DM1.cdsHijo.DataRequest('SELECT ASOID,CREDID,CRECUOTA,CREESTID,CREESTADO,CREMTOCOB FROM CRE302 WHERE ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And  CRECUOTA=' + QuotedStr(Trim(xCreCuota)));
         DM1.cdsHijo.Open;
         If DM1.cdsHijo.RecordCount = 1 Then
         Begin
            If xfCalc > xfVen Then
            Begin
               If DM1.cdsHijo.FieldByName('CREMTOCOB').AsCurrency > 0 Then
               Begin
                  DM1.cdsHijo.Edit;
                  DM1.cdsHijo.FieldByName('CREESTID').AsString := '27';
                  DM1.cdsHijo.FieldByName('CREESTADO').AsString := 'PARCIAL';
                  DM1.cdsHijo.ApplyUpdates(0);
               End
               Else
               Begin
                  DM1.cdsHijo.Edit;
                  DM1.cdsHijo.FieldByName('CREESTID').AsString := '11';
                  DM1.cdsHijo.FieldByName('CREESTADO').AsString := 'NO PAGADO';
                  DM1.cdsHijo.ApplyUpdates(0);
               End;
            End
            Else
            Begin
               If DM1.cdsHijo.FieldByName('CREMTOCOB').AsCurrency > 0 Then
               Begin
                  DM1.cdsHijo.Edit;
                  DM1.cdsHijo.FieldByName('CREESTID').AsString := '27';
                  DM1.cdsHijo.FieldByName('CREESTADO').AsString := 'PARCIAL';
                  DM1.cdsHijo.ApplyUpdates(0);
               End
               Else
               Begin
                  DM1.cdsHijo.Edit;
                  DM1.cdsHijo.FieldByName('CREESTID').AsString := '02';
                  DM1.cdsHijo.FieldByName('CREESTADO').AsString := 'POR COBRAR';
                  DM1.cdsHijo.ApplyUpdates(0);
               End;
            End;
         End;
         DM1.cdsHijo.Close;
         fNpago.ActualizaCrono(xAsoId, xCreDid);
         DM1.cdsCuotas.GotoBookmark(xRegistro);
         dtgPagos.SetFocus;
      End;
   End;

End;

Procedure TfCronoPag.BitDetPagClick(Sender: TObject);
Var
   xSQL, xAsoId, xCreDid: String;
Begin
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCreDid := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   Try
      fDetReg := TfDetReg.Create(self);
      xSQL := 'SELECT CRECUOTA,CREFVEN,CREFPAG,FORPAGABR,CREDOCPAG,NVL(DEVOL,0) DEVOL, '
         + '          NVL(PAGOS,0) PAGOS,FREG, CCBCOID, BANCONOM,NROOPE,FOPERAC '
         + '     FROM (SELECT A.CRECUOTA,CREFVEN,A.CREFPAG,A.FORPAGABR,A.CREDOCPAG, '
         + '                  CASE WHEN FORPAGABR=''DEV'' THEN NVL(A.CREMTOCOB,0) END DEVOL, '
         + '                  CASE WHEN FORPAGABR<>''DEV'' THEN NVL(A.CREMTOCOB,0) END PAGOS,'
         + '                  A.FREG, A.CCBCOID, C.BANCONOM,A.NROOPE,A.FOPERAC '
         + '             FROM CRE310 A,CRE302 B, TGE105 C '
         + '            WHERE A.ASOID    = ' + QuotedStr(xAsoId)
         + '              AND A.CREDID   = ' + QuotedStr(xCreDid)
         + '              AND A.CREESTID NOT IN (''13'', ''04'') '
         + '              AND A.ASOID    = B.ASOID '
         + '              AND A.CREDID   = B.CREDID '
         + '              AND A.CRECUOTA = B.CRECUOTA '
         + '              AND A.BANCOID  = C.BANCOID(+) ) '
         + 'ORDER BY FREG DESC';
      DM1.cdsCEdu.Close;
      DM1.cdsCEdu.DataRequest(xSQL);
      DM1.cdsCEdu.Open;
      TNumericField(DM1.cdsCEdu.fieldbyname('PAGOS')).DisplayFormat := '###,##0.#0';
      TNumericField(DM1.cdsCEdu.fieldbyname('DEVOL')).DisplayFormat := '###,##0.#0';
      If DM1.cdsCEdu.RecordCount > 0 Then
      Begin
         fDetReg.Showmodal;
      End;
   Finally
      DM1.cdsCEdu.Close;
      fDetReg.free;
   End;
End;

// Inicio HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
Procedure TfCronoPag.GeneraCuotasVencidas;
Var
   xAsoId, xCredId, xfVenc, xfCalc: String;
   xSalAnt, xSalVen, xSalDif: Currency;
   xCuoPen, xCuoVen, xCuoDif: Integer;
   xRegistro: TBookmark;
Begin
   If dtgPagos.DataSource.DataSet.RecordCount = 0 Then Exit;
   xRegistro := DM1.cdsCuotas.GetBookmark;
   DM1.xSgr := 'REP';
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;

   DM1.cdsCuotas.First;
   xSalAnt := 0;
   xSalVen := 0;
   xSalDif := 0;
   xCuoVen := 0;
   xCuoPen := 0;
   xCuoDif := 0;
   xfCalc := Trim(Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2));
   While Not DM1.cdsCuotas.Eof Do
   Begin
      If (DM1.cdsCuotas.fieldbyname('CREFVEN').AsString <> DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString) And ((DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '02') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '11') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '27')) Then
      Begin
         xCuoDif := xCuoDif + 1;
         xSalDif := xSalDif + (DM1.cdsCuotas.fieldbyname('CREMTO').AsCurrency - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency);
      End;
      If (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '02') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '11') Or (DM1.cdsCuotas.fieldbyname('CREESTID').AsString = '27') Then
      Begin
         xfVenc := Trim(DM1.cdsCuotas.fieldbyname('CREANO').AsString + DM1.cdsCuotas.fieldbyname('CREMES').AsString);
         If (xfVenc > xfCalc) And (DM1.cdsCuotas.fieldbyname('CREFVEN').AsString = DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString) Then
         Begin
            xSalAnt := xSalAnt + (DM1.cdsCuotas.fieldbyname('CREAMORT').AsCurrency + DM1.cdsCuotas.fieldbyname('CREFLAT').AsCurrency + DM1.cdsCuotas.fieldbyname('MONPACDESGRAV').AsCurrency) - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency;
            xCuoPen := xCuoPen + 1;
         End
         Else
            If DM1.cdsCuotas.fieldbyname('CREFVEN').AsString = DM1.cdsCuotas.fieldbyname('CREFVENINI').AsString Then
            Begin
               xSalVen := xSalVen + (DM1.cdsCuotas.fieldbyname('CREMTO').AsCurrency - DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency);
               xCuoVen := xCuoVen + 1;
            End;
      End;
      DM1.cdsCuotas.Next;
   End;

   lblSalDif.Caption := DM1.StrSpace('S/'+FormatFloat('###,###.00', xSalDif),10)+' (' + DM1.StrSpace(FormatFloat('###,##0', xCuoDif),2) + ')';
   lblSalVen.Caption := DM1.StrSpace('S/'+FormatFloat('###,###.00', xSalVen),10)+' (' + DM1.StrSpace(FormatFloat('###,##0', xCuoVen),2) + ')';

   DM1.cdsCuotas.GotoBookmark(xRegistro);
   dtgPagos.SetFocus;
End;
// Fin  HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda


End.


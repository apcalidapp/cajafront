Unit CAJ201c;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ201c
// Formulario           :   fNPago
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Pagos de Cuotas

// Actualizaciones      :
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
//                 CUANDO SE MARCABA ALGUNA DE LAS CUOTAS POR PAGAR CON EL BOTON TfCronoPag.BitMarcarClick
//                 Y LUEGO SE DABA CLIC EN EL BOTON TfCronoPag.BitPagar, CALCULABA EL MONTO A PAGAR SIN CONCIDERAR LOS INTERESES
// HPP_201004_CAJ  por JDCRUZ SAR2010-0247
// HPP_201005_CAJ  por JDCRUZ para controlar el error que sale en la impresion. en tarantela
// HPC_201114_CAJ  23/09/2011  -  Al Imprimir copia de Recibo debe mostrar la fecha de pago
// HPP_201116_CAJ       : Pase a producción realizado a partir del pase HPC_201114_CAJ
// HPC_201202_CAJ       : Deshabilita la funcion de impersion de recibo, ya no se utiliza este formulario
// DPP_201204_CAJ       : Se realiza el pase a producción a partir del HPC_201202_CAJ

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ComCtrls, wwdbdatetimepicker, ExtCtrls, StdCtrls, wwdblook,
   Buttons;

Type
   TfNPago = Class(TForm)
      GrpGrabar: TGroupBox;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      LblExceso: TLabel;
      BitGrabar: TBitBtn;
      BitSalir: TBitBtn;
      DBLCBanco: TwwDBLookupCombo;
      DBLCuenta: TwwDBLookupCombo;
      EdtDesBan: TEdit;
      EdtMonCob: TEdit;
      mObsPag: TMemo;
      EdtMonExc: TEdit;
      EdtPreBco: TEdit;
      EdtDocPag: TEdit;
      pnlVerifica: TPanel;
      Shape2: TShape;
      Label4: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      DtpFecPagVer: TwwDBDateTimePicker;
      EdtPreBcoVer: TEdit;
      EdtDocPagVer: TEdit;
      EdtMonCobVer: TEdit;
      GroupBox1: TGroupBox;
      Shape1: TShape;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      EdtCuotas: TEdit;
      EdtMonPag: TEdit;
      EdtForPago: TEdit;
      DBLCTipCob: TwwDBLookupCombo;
      DtpFecReg: TDateTimePicker;
      DtpFecPag: TwwDBDateTimePicker;
      BitTel: TButton;
      Procedure BitSalirClick(Sender: TObject);
      Procedure DBLCTipCobChange(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure BitGrabarClick(Sender: TObject);
      Procedure EdtMonCobKeyPress(Sender: TObject; Var Key: Char);
      Procedure EdtMonCobVerKeyPress(Sender: TObject; Var Key: Char);

   Private
    { Private declarations }
      xRecEfe, xRecExe: String;
      Function ValidaIngresoBancos(xAsoId, xCreDocPag, xCrefPag: String): String;
      Function ValidaGrabaPag(xFrmPag: String): Char;
      Function GnrCEfe(): String;
      Function GnrCExe(): String;
      Procedure GrabaFPago(xAsoId, xCreDid, xCreCuota, xCnd, xFrmPag, xFecCalculo: String; xAplicar, xExceso: Currency);
      Procedure GrabaFExce(xAsoId, xCreDid, xCreCuota, xCnd, xFrmPag, xFecCalculo: String; xAplicar: Currency);
      Procedure DistCuotaPag(xCuotaApl: Currency; xEstado: Integer);
      Procedure DistExcesos(xAsoId: String; xCuotaApl: Currency);
      Procedure EnabDocto(xFrm: String);
      Procedure GrbAplExc(xAsoId, xCreDid, xCreCuota: String; xAplExc: Currency);

   Public
    { Public declarations }
      Procedure ActualizaCrono(xAsoId, xCreDid: String);
      Procedure InsertaDetPagos(xCuotaApl, xExceso, xAmoPag, xIntPag, xGasPag: Currency; xEstado: Integer; xEstAnt, xDesAnt, xFrmPag, xCnd: String);
      Procedure AplicaCronogramaPago(xCuotaApl, xExceso: Currency; xEstado: Integer; xVen: Char; xFrmPag: String);
   End;

Var
   fNPago: TfNPago;

Implementation

Uses CAJDM1, CAJ201b, CAJ201d, CAJ201a;

{$R *.dfm}

{ TfNPago }

Procedure TfNPago.ActualizaCrono(xAsoId, xCreDid: String);
Var
   xCrecapital, xCremtoint, xCremtoflat, xCremtocob, xCremto: Currency;
Begin
   DM1.CargaCronograma(xAsoId, xCreDid);
   xCrecapital := 0;
   xCremtoint := 0;
   xCremtoflat := 0;
   xCremtocob := 0;
   xCremto := 0;
   DM1.cdsCuotas.First;
   While Not DM1.cdsCuotas.Eof Do
   Begin
      xCrecapital := xCrecapital + DM1.cdsCuotas.fieldbyname('CRECAPITAL').AsCurrency;
      xCremtoint := xCremtoint + DM1.cdsCuotas.fieldbyname('CREMTOINT').AsCurrency;
      xCremtoflat := xCremtoflat + DM1.cdsCuotas.fieldbyname('CREMTOFLAT').AsCurrency;
      xCremtocob := xCremtocob + DM1.cdsCuotas.fieldbyname('CREMTOCOB').AsCurrency;
      xCremto := xCremto + DM1.cdsCuotas.fieldbyname('CREMTO').AsCurrency;
      DM1.cdsCuotas.Next;
   End;
   fCronoPag.dtgPagos.ColumnByName('CREFVEN').FooterValue := 'Total';
   fCronoPag.dtgPagos.ColumnByName('CRECAPITAL').FooterValue := FloatToStrF(xCrecapital, ffNumber, 10, 2);
   fCronoPag.dtgPagos.ColumnByName('CREMTOINT').FooterValue := FloatToStrF(xCremtoint, ffNumber, 10, 2);
   fCronoPag.dtgPagos.ColumnByName('CREMTOFLAT').FooterValue := FloatToStrF(xCremtoflat, ffNumber, 10, 2);
   fCronoPag.dtgPagos.ColumnByName('CREMTOCOB').FooterValue := FloatToStrF(xCremtocob, ffNumber, 10, 2);
   fCronoPag.dtgPagos.ColumnByName('CREMTO').FooterValue := FloatToStrF(xCremto, ffNumber, 10, 2);
   DM1.AplicaSaldoPre(xAsoId, xCreDid);
End;

Procedure TfNPago.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfNPago.DBLCTipCobChange(Sender: TObject);
Var
   xAsoId, xCredId, xCreCuora, xfCalc: String;
   xSaldoP: Currency;
Begin
   EdtDocPag.Text := '';
   If DM1.cdsFormaPago.Locate('FORPAGOID', VarArrayof([DBLCTipCob.text]), []) Then
   Begin
      EnabDocto(Trim(DBLCTipCob.text));
      If Trim(DBLCTipCob.text) = '03' Then
      Begin
         DBLCBanco.Enabled := True;
         EdtDesBan.Enabled := True;
         DBLCuenta.Enabled := True;
         EdtMonCob.ReadOnly := False;
         LblExceso.Enabled := False;
         EdtMonExc.Enabled := False;
         EdtMonExc.Text := FormatFloat('###,###.#0', 0);
         EdtPreBco.Enabled := True;
         mObsPag.Height := 60;
         pnlVerifica.Visible := True;
      End
      Else
      Begin
         EdtDesBan.Text := '';
         DBLCBanco.Text := '';
         DBLCuenta.Text := '';
         DBLCBanco.Enabled := False;
         EdtDesBan.Enabled := False;
         DBLCuenta.Enabled := False;
         EdtMonExc.Text := FormatFloat('###,###.#0', 0);
         EdtMonCob.ReadOnly := False;
         LblExceso.Enabled := False;
         EdtMonExc.Enabled := False;
         EdtPreBco.Text := '';
         EdtPreBco.Enabled := False;
         EdtDocPag.Text := '';
         mObsPag.Height := 124;
         pnlVerifica.Visible := False;
      End;
      If DM1.xArea = 'SIS' Then DtpFecPag.Enabled := True;
      EdtForPago.Text := DM1.cdsFormaPago.fieldbyname('FORPAGODES').AsString;
   End
   Else
   Begin
      If Length(DBLCTipCob.Text) <> 2 Then
      Begin
         Beep;
         EdtForPago.Text := '';
      End;
   End

End;

Procedure TfNPago.EnabDocto(xFrm: String);
Begin
   Case StrToInt(xFrm) Of
      2:
         Begin
            DtpFecPag.Date := DM1.FechaSys;
            DtpFecPag.Enabled := False;
            EdtDocPag.Enabled := False;
         End;
      6:
         Begin
            DtpFecPag.Date := DM1.FechaSys;
            DtpFecPag.Enabled := False;
            EdtDocPag.Enabled := False;
         End;
      18:
         Begin
            EdtMonCob.ReadOnly := True;
            BitTel.Enabled := False;
         End
   Else
      Begin
         EdtDocPag.Enabled := True;
         DtpFecPag.Enabled := True;
         DtpFecPag.Date := 0;
      End;

   End;
End;

Procedure TfNPago.FormActivate(Sender: TObject);
Var
   xAsoId, xCredId, xCreCuota, xfCalc: String;
   xSaldoP: Currency;
Begin
   DBLCBanco.Enabled := False;
   EdtDesBan.Enabled := False;
   DBLCuenta.Enabled := False;
   DtpFecReg.Date := DM1.FechaSys;
   mObsPag.Height := 124;
   DtpFecPag.Date := DM1.FechaSys;
   DtpFecPag.Enabled := False;
   GrpGrabar.Enabled := True;
   xfCalc := Trim(Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 7, 4) + Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 4, 2));
   xAsoId := DM1.cdsCuotas.FieldByName('ASOID').AsString;
   xCredId := DM1.cdsCuotas.FieldByName('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.FieldByName('CRECUOTA').AsString;
   xSaldoP := DM1.CalSalPag(xAsoid, xCreDid, xfCalc, xCrecuota, DM1.xCnd, Trim(DBLCTipCob.Text));
   EdtMonPag.Text := FormatFloat('###,###.#0', xSaldoP);

   EdtMonCob.Text := EdtMonPag.Text;
   BitGrabar.SetFocus;
End;

Procedure TfNPago.BitGrabarClick(Sender: TObject);
Var
   xAsoId, xCreDid, xCreCuota, xCnd, xFrmPag, xFecCalculo, xRecEfe, xRecExe: String;
   xAplicar, xExceso: Currency;
   xIsTerminoTransaccion: boolean;
Begin
   xAsoId := DM1.cdsCuotas.fieldbyname('ASOID').AsString;
   xCreDid := DM1.cdsCuotas.fieldbyname('CREDID').AsString;
   xCreCuota := DM1.cdsCuotas.fieldbyname('CRECUOTA').AsString;
   xFrmPag := Trim(DBLCTipCob.Text);

   If DtpFecPag.Date > DM1.FechaSys Then
   Begin
      MessageDlg('La Fecha De Documento No Puede Ser Mayor A La Fecha De Registro', mtError, [mbOk], 0);
      Exit;
   End;

   If ValidaGrabaPag(Trim(DBLCTipCob.Text)) = 'N' Then Exit;
   If DM1.xGrabaExc = 'N' Then
      If (DM1.Valores(EdtMonCob.Text) > DM1.Valores(EdtMonPag.Text)) And (xFrmPag <> '18') Then
      Begin
         MessageDlg(' No Se Puede Registrar Montos Mayores Al Saldo ', mtError, [mbOk], 0);
         Exit;
      End;

   If xFrmPag = '03' Then
   Begin
      If Trim(DBLCBanco.Text) = '03' Then
      Begin
         If DtpFecPag.Date <> DM1.FechaSys Then
         Begin
            MessageDlg('El Registro De La Papeleta De Deposito Solo Es Posible El Mismo Dia De Efectuado El Pago En El Banco', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;

   If xFrmPag = '15' Then
   Begin

   End;
   If DM1.Valores(EdtMonPag.Text) < 0 Then
   Begin
      MessageDlg(' No Se Puede Registrar Montos Negativos ', mtError, [mbOk], 0);
      Exit;
   End;
   If DM1.Valores(EdtMonCob.Text) > DM1.Valores(EdtMonPag.Text) Then
   Begin
      xExceso := DM1.Valores(EdtMonCob.Text) - DM1.Valores(EdtMonPag.Text);
   End;

   If DM1.xGrabaExc = 'N' Then
   Begin
      If xFrmPag = '03' Then
      Begin
         If Length(Trim(ValidaIngresoBancos(xAsoId, Trim(EdtPreBco.Text + EdtDocPag.Text), DtpFecPag.Text))) > 0 Then
         Begin
            MessageDlg(' Esta Operación Ya Fue Registrada Por  :  ' + pChar(ValidaIngresoBancos(xAsoId, Trim(EdtPreBco.Text + EdtDocPag.Text), DtpFecPag.Text)), mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;

   If xFrmPag = '02' Then
   Begin
      xRecEfe := GnrCEfe;
      EdtDocPag.Text := xRecEfe;
      If Length(Trim(xRecEfe)) = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError, [mbOk], 0);
         Exit;
      End;
   End;

   If DM1.xGrabaExc = 'N' Then
   Begin
      If xFrmPag = '03' Then
      Begin
         If DtpFecPag.Text <> DtpFecPagVer.Text Then
         Begin
            MessageDlg('No Se Puede Registrar Fechas De Documentos Distintas ', mtError, [mbOk], 0);
            Exit;
         End;
         If EdtDocPag.Text <> EdtDocPagVer.Text Then
         Begin
            MessageDlg('No Se Puede Registrar Numeros De Documentos Distintos ', mtError, [mbOk], 0);
            Exit;
         End;
         If DM1.Valores(EdtMonCob.Text) <> DM1.Valores(EdtMonCobVer.Text) Then
         Begin
            If DM1.Valores(EdtMonCobVer.Text) > DM1.Valores(EdtMonCob.Text) Then
            Begin
               MessageDlg('Atención   :   FALTA REGISTRAR :  S/.  ' + pChar('  ' + Trim(FormatFloat('###,##0.#0', DM1.Valores(EdtMonCobVer.Text) - DM1.Valores(EdtMonCob.Text)))) + pChar('  SOLO SE PODRA REGISTRAR COMO EXCESO'), mtInformation, [mbOk], 0);
            End;
         End;
      End;
   End;

   If xFrmPag = '06' Then
   Begin
      xRecExe := GnrCExe;
      EdtDocPag.Text := xRecExe;
      If Length(Trim(xRecExe)) = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError, [mbOk], 0);
         Exit;
      End;
   End;
   xFecCalculo := Trim(Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 7, 4) + Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 4, 2));
   xAplicar := DM1.Valores(EdtMonCob.Text);
   Screen.Cursor := crHourglass;
    // jdcruz -- para controlar el error que sale en la impresion. en tarantela
    // si sale error, ya no bloquea la sesion del oracle.

   DM1.DCOM1.AppServer.SolStartTransaction;
   Try
      xIsTerminoTransaccion := false;
      If DM1.xGrabaExc = 'N' Then
         GrabaFPago(xAsoId, xCreDid, xCreCuota, DM1.xCnd, xFrmPag, xFecCalculo, xAplicar, xExceso)
      Else
         GrabaFExce(xAsoId, xCreDid, xCreCuota, DM1.xCnd, xFrmPag, xFecCalculo, xAplicar);

      fCronoPag.LimpiaFlgvar(xAsoId, xCreDid);
      ActualizaCrono(xAsoId, xCreDid);
      If xFrmPag = '06' Then DistExcesos(xAsoId, xAplicar);
      DM1.DCOM1.AppServer.SolCommit;
      xIsTerminoTransaccion := true;
   Except
      DM1.DCOM1.AppServer.SolRollBack;
      showmessage('No se pudo terminar la Operación. Por favor comuniquese con Sistemas.!');
   End;

   Try
      If xIsTerminoTransaccion Then
      Begin
         If xFrmPag = '02' Then
         Begin
            If DM1.xSal <> 'B' Then
            Begin
               fDetPagos := Nil;
               fDetPagos := tfDetPagos.Create(Self);
            End;
           //INICIO: DPP_201204_CAJ
             {fDetPagos.ImpReciboEfe(xAsoId, xCreDid, xRecEfe, xFrmPag, 'S');}
           //FINAL: DPP_201204_CAJ
         End;
         If DM1.xSal = 'B' Then fDetPagos.Close;
      End;
   Except
      showmessage('No se pudo imprimir el documento. Por favor comuniquese con Sistemas.!');
   End;
   Screen.Cursor := crDefault;
End;

Procedure TfNPago.DistCuotaPag(xCuotaApl: Currency; xEstado: Integer);
Var
   sUno, sDos: Currency;
Begin
   sUno := 0.00;
   sDos := 0.00;
   If xEstado > 0 Then
   Begin
      If xCuotaApl > DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
      Begin
         DM1.cdshijo.fieldbyname('CREMTOFLAT').AsCurrency := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
         sUno := xCuotaApl - DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
         If sUno > DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency Then
         Begin
            DM1.cdshijo.fieldbyname('CREMTOINT').AsCurrency := DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency;
            sDos := sUno - DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency;
            If sDos > DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
            Begin
               DM1.cdshijo.fieldbyname('CRECAPITAL').AsCurrency := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency;
            End
            Else
            Begin
               DM1.cdshijo.fieldbyname('CRECAPITAL').AsCurrency := sDos;
            End;
         End
         Else
         Begin
            DM1.cdshijo.fieldbyname('CREMTOINT').AsCurrency := sUno;
         End;
      End
      Else
      Begin
         DM1.cdshijo.fieldbyname('CREMTOFLAT').AsCurrency := xCuotaApl;
      End;
   End
   Else
   Begin
      DM1.cdshijo.fieldbyname('CREMTOINT').AsCurrency := 0.00;
      If xCuotaApl > DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
      Begin
         DM1.cdshijo.fieldbyname('CREMTOFLAT').AsCurrency := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
         sUno := xCuotaApl - DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
         If sUno > DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
         Begin
            DM1.cdshijo.fieldbyname('CRECAPITAL').AsCurrency := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency;
         End
         Else
         Begin
            DM1.cdshijo.fieldbyname('CRECAPITAL').AsCurrency := sUno;
         End;
      End
      Else
      Begin
         DM1.cdshijo.fieldbyname('CREMTOFLAT').AsCurrency := xCuotaApl;
      End;
   End;

End;

Procedure TfNPago.DistExcesos(xAsoId: String; xCuotaApl: Currency);
Var
   xSQL, xCreDid, xCreCuota: String;
   xValor, xAplExc: Currency;
Begin
   xSQL := 'SELECT CREDID,CRECUOTA,CREFPAG,CREMTOCOB,CREMTOEXC,CREAPLEXC FROM CRE310 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND  CREMTOEXC>0 AND CREAPLEXC<CREMTOEXC AND CREESTID<>''13'' ORDER BY CREDID,CRECUOTA';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      DM1.cdsQry.First;
      While Not DM1.cdsQry.Eof Do
      Begin
         If xCuotaApl > 0 Then
            xValor := DM1.cdsQry.FieldByName('CREMTOEXC').AsCurrency - DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency;
         If xValor <= xCuotaApl Then
         Begin
            DM1.cdsQry.Edit;
            DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency := DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency + xValor;
            xCuotaApl := xCuotaApl - xValor;
         End
         Else
         Begin
            DM1.cdsQry.Edit;
            DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency := DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency + xCuotaApl;
            xCuotaApl := 0;
         End;
         DM1.cdsQry.Next;
      End;
   End;
   DM1.cdsQry.ApplyUpdates(0);
   DM1.cdsQry.Close;
   xSql := 'SELECT ASOID,CREDID,CRECUOTA,SUM(CREAPLEXC) AS CREAPLEXC FROM CRE310 WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND  CREMTOEXC>0 AND CREESTID<>''13'' GROUP BY ASOID,CREDID,CRECUOTA';
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
      DM1.cdsQry.First;
   While Not DM1.cdsQry.Eof Do
   Begin
      xCreDid := DM1.cdsQry.FieldByName('CREDID').AsString;
      xCreCuota := DM1.cdsQry.FieldByName('CRECUOTA').AsString;
      xAplExc := DM1.cdsQry.FieldByName('CREAPLEXC').AsCurrency;
      GrbAplExc(xAsoId, xCreDid, xCreCuota, xAplExc);
      DM1.cdsQry.Next
   End;
   DM1.cdsQry.Close;
End;

Function TfNPago.GnrCEfe: String;
Var
   xCorrAct: Integer;
   xCorrEfe, xSQL: String;
Begin
   xSQL := 'SELECT CREAREA,TIPO,CANCUO,CORREANO FROM CRE206 WHERE CREAREA=''COB'' AND TIPO=''8'' AND CORREANO=' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4)) + ' AND CANCUO IS NOT NULL';
   DM1.cdsDfam.Close;
   DM1.cdsDfam.DataRequest(xSQL);
   DM1.cdsDfam.Open;
   If DM1.cdsDfam.RecordCount = 1 Then
   Begin
      xCorrAct := StrToInt(DM1.cdsDfam.fieldbyname('CANCUO').AsString) + 1;
      xCorrEfe := Format('%.10d', [xCorrAct]);
      DM1.cdsDfam.Edit;
      DM1.cdsDfam.fieldbyname('CANCUO').AsString := xCorrEfe;
      DM1.cdsDfam.ApplyUpdates(0);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      If Trim(xCorrEfe) > Trim(DM1.cdsQry.fieldbyname('CANCUO').AsString) Then xCorrEfe := '';
      DM1.cdsQry.Close;

      Result := xCorrEfe;
   End;
   DM1.cdsDfam.Close;
End;

Function TfNPago.GnrCExe: String;
Var
   xCorrAct: Integer;
   xCorrExe, xSQL: String;
Begin
   xSQL := 'SELECT CREAREA,TIPO,CANCUO,CORREANO FROM CRE206 WHERE CREAREA=''COB'' AND TIPO=''E'' AND CORREANO=' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4)) + ' AND CANCUO IS NOT NULL';
   DM1.cdsDfam.Close;
   DM1.cdsDfam.DataRequest(xSQL);
   DM1.cdsDfam.Open;
   If DM1.cdsDfam.RecordCount = 1 Then
   Begin
      xCorrAct := StrToInt(DM1.cdsDfam.fieldbyname('CANCUO').AsString) + 1;
      xCorrExe := Format('%.10d', [xCorrAct]);
      DM1.cdsDfam.Edit;
      DM1.cdsDfam.fieldbyname('CANCUO').AsString := xCorrExe;
      DM1.cdsDfam.ApplyUpdates(0);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      If Trim(xCorrExe) > Trim(DM1.cdsQry.fieldbyname('CANCUO').AsString) Then xCorrExe := '';
      DM1.cdsQry.Close;

      Result := xCorrExe;
   End;
   DM1.cdsDfam.Close;
End;

Procedure TfNPago.GrabaFExce(xAsoId, xCreDid, xCreCuota, xCnd, xFrmPag, xFecCalculo: String; xAplicar: Currency);
Var
   xEstAnt, xEstDes: String;
Begin
   DM1.cdshijo.Close;
   DM1.cdshijo.DataRequest('SELECT ASOID, ASOCODMOD, ASOCODPAGO, TIPCREID, TMONID, CREANO, CREMES, CRESALDO,          ' +
      'CRECUOTA,CREMTO, CREAMORT, CREINTERES, CREFLAT, CREFVEN, CREFPAG, USEID, UPROID, DPTOID,  ' +
      'UPAGOID, BANCOID, CCBCOID, NROOPE, FOPERAC, TCAMBIO, CREMTOCOB, CREMONLOC, CREMONEXT,     ' +
      'USUARIO, FREG, HREG, FORPAGOID, CREFDEV, CREFRECL, ASOAPENOM, AGENBCOID, CRECAPITAL,      ' +
      'CREMTOINT, CREMTOFLAT, CRENEWID, FNABONO, CREDID, CRETCALID, TIPDESEID, TMONABR,          ' +
      'CRETCALABR, TIPDESABR, TIPCREABR, FORPAGOABR, CIAID, CREESTID, CREESTADO,                 ' +
      'CREMTOGADM, ASOCODAUX, NRONABO, CIUDID, FLGPAG,CREDIDNABO, CREMTOEXC, AREAID,CREDOCPAG    ' +
      'FROM CRE302 Where ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And CRECUOTA=' + xCreCuota + ' And  CREESTID IN (''21'',''23'',''12'',''13'',''04'',''24'',''26'') ');
   DM1.cdshijo.Open;
   If DM1.cdshijo.RecordCount > 1 Then
   Begin
      MessageDlg('Operación Inconsistente Comuniquese Con Sistemas...!', mtError, [mbOk], 0);
      DM1.cdshijo.Close;
      Exit;
   End;
   DM1.cdsDLabo.Close;
   DM1.cdsDLabo.DataRequest('SELECT CIAID,ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,         ' +
      'CREMONLOC,CREMONEXT,CREMTOCOB,CREFPAG,TMONID,CREAMORT,CREINTERES,CREDOCPAG,    ' +
      'CREFLAT,TCAMBIO,USUARIO,FREG,UPROID,DPTOID,UPAGOID,BANCOID,CCBCOID,HREG,        ' +
      'ASOAPENOM,CIUDID,CREOBS,CREANO,CREMES,AREAID,FORPAGABR,TRANSINTID, FORPAGABR , ' +
      'FORPAGID,CREESTID,CREESTADO,FOPERAC,CREESTANT,CREESTANTDES,CREMTOCUO,NROOPE,   ' +
      'PERCONTA,CREMTOEXC,CREAPLEXC,CNTANOMM,TIPOCONT,FOPERACTMP,NROOPETMP,CNTFLAG,OFDESID FROM CRE310 Where ASOID =' + QuotedStr(Trim(xAsoId)));

   DM1.cdsDLabo.Open;

   If xAplicar > 0 Then
   Begin
      xEstAnt := Trim(DM1.cdshijo.fieldbyname('CREESTID').AsString);
      xEstDes := Trim(DM1.cdshijo.fieldbyname('CREESTADO').AsString);
      DM1.cdshijo.Edit;
      DM1.cdshijo.fieldbyname('CREMTOEXC').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOEXC').AsCurrency + xAplicar;
      InsertaDetPagos(xAplicar, 0, 0, 0, 0, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
      DM1.cdshijo.ApplyUpdates(0);
      DM1.cdsDLabo.ApplyUpdates(0);
   End;
   DM1.cdshijo.Close;
   DM1.cdsDLabo.Close;
   Close;
End;

Procedure TfNPago.GrabaFPago(xAsoId, xCreDid, xCreCuota, xCnd, xFrmPag, xFecCalculo: String; xAplicar, xExceso: Currency);
Var
   xCuota, xAmoPag, xIntPag, xGasPag: Currency;
   xfVenc, xEstAnt, xEstDes: String;
Begin

   DM1.cdshijo.Close;

   If xCnd = '0' Then
   Begin
      DM1.cdshijo.DataRequest('SELECT ASOID, ASOCODMOD, ASOCODPAGO, TIPCREID, TMONID, CREANO, CREMES, CRESALDO,          ' +
         'CRECUOTA,CREMTO, CREAMORT, CREINTERES, CREFLAT, CREFVEN, CREFVENINI,CREFPAG, USEID, UPROID, DPTOID,  ' +
         'UPAGOID, BANCOID, CCBCOID, NROOPE, FOPERAC, TCAMBIO, CREMTOCOB, CREMONLOC, CREMONEXT,     ' +
         'USUARIO, FREG, HREG, FORPAGOID, CREFDEV, CREFRECL, ASOAPENOM, AGENBCOID, CRECAPITAL,      ' +
         'CREMTOINT, CREMTOFLAT, CRENEWID, FNABONO, CREDID, CRETCALID, TIPDESEID, TMONABR,          ' +
         'CRETCALABR, TIPDESABR, TIPCREABR, FORPAGOABR, CIAID, CREESTID, CREESTADO, FLGINT, ' +
         'CREMTOGADM, ASOCODAUX, NRONABO, CIUDID, FLGPAG,CREDIDNABO, CREMTOEXC, AREAID,CREDOCPAG,CREAPLEXC, FLAGVAR    ' +
         'FROM CRE302 Where ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And CRECUOTA=' + xCreCuota + ' And  CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA');
   End
   Else
      If xCnd = '1' Then
      Begin
         DM1.cdshijo.DataRequest('SELECT ASOID, ASOCODMOD, ASOCODPAGO, TIPCREID, TMONID, CREANO, CREMES, CRESALDO,          ' +
            'CRECUOTA,CREMTO, CREAMORT, CREINTERES, CREFLAT, CREFVEN,CREFVENINI, CREFPAG, USEID, UPROID, DPTOID,  ' +
            'UPAGOID, BANCOID, CCBCOID, NROOPE, FOPERAC, TCAMBIO, CREMTOCOB, CREMONLOC, CREMONEXT,     ' +
            'USUARIO, FREG, HREG, FORPAGOID, CREFDEV, CREFRECL, ASOAPENOM, AGENBCOID, CRECAPITAL,      ' +
            'CREMTOINT, CREMTOFLAT, CRENEWID, FNABONO, CREDID, CRETCALID, TIPDESEID, TMONABR,          ' +
            'CRETCALABR, TIPDESABR, TIPCREABR, FORPAGOABR, CIAID, CREESTID, CREESTADO, FLGINT, ' +
            'CREMTOGADM, ASOCODAUX, NRONABO, CIUDID, FLGPAG,CREDIDNABO, CREMTOEXC, AREAID,CREDOCPAG,CREAPLEXC, FLAGVAR    ' +
            'FROM CRE302 Where ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And CRECUOTA>=' + xCreCuota + ' And  CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA');
      End
      Else
         If xCnd = '2' Then
         Begin
            DM1.cdshijo.DataRequest('SELECT ASOID, ASOCODMOD, ASOCODPAGO, TIPCREID, TMONID, CREANO, CREMES, CRESALDO, FLGINT,         ' +
               'CRECUOTA,CREMTO, CREAMORT, CREINTERES, CREFLAT, CREFVEN,CREFVENINI, CREFPAG, USEID, UPROID, DPTOID,  ' +
               'UPAGOID, BANCOID, CCBCOID, NROOPE, FOPERAC, TCAMBIO, CREMTOCOB, CREMONLOC, CREMONEXT,     ' +
               'USUARIO, FREG, HREG, FORPAGOID, CREFDEV, CREFRECL, ASOAPENOM, AGENBCOID, CRECAPITAL,      ' +
               'CREMTOINT, CREMTOFLAT, CRENEWID, FNABONO, CREDID, CRETCALID, TIPDESEID, TMONABR,          ' +
               'CRETCALABR, TIPDESABR, TIPCREABR, FORPAGOABR, CIAID, CREESTID, CREESTADO, FLAGVAR,        ' +
               'CREMTOGADM, ASOCODAUX, NRONABO, CIUDID, FLGPAG,CREDIDNABO, CREMTOEXC, AREAID,CREDOCPAG,CREAPLEXC    ' +
               'FROM CRE302 Where ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And NVL(FLAGVAR,''N'')=''S'' And  CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA');
         End;

   DM1.cdshijo.Open;

   DM1.cdsDLabo.Close;
   DM1.cdsDLabo.DataRequest('SELECT CIAID,ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,         ' +
      'CREMONLOC,CREMONEXT,CREMTOCOB,CREFPAG,TMONID,CREAMORT,CREINTERES,CREDOCPAG,    ' +
      'CREFLAT,TCAMBIO,USUARIO,FREG,UPROID,DPTOID,UPAGOID,BANCOID,CCBCOID,HREG,       ' +
      'ASOAPENOM,CIUDID,CREOBS,CREANO,CREMES,AREAID,FORPAGABR,TRANSINTID, FORPAGABR , ' +
      'FORPAGID,CREESTID,CREESTADO,FOPERAC,CREESTANT,CREESTANTDES,CREMTOCUO,NROOPE,   ' +
      'PERCONTA,CREMTOEXC,CREAPLEXC,CNTANOMM,TIPOCONT,FOPERACTMP,NROOPETMP,NRONABO,CNTFLAG,OFDESID '
      + 'FROM CRE310 '
      + 'Where ASOID =' + QuotedStr(Trim(xAsoId)));
   DM1.cdsDLabo.Open;

   xCuota := 0;
   xAmoPag := 0;
   xIntPag := 0;
   xGasPag := 0;
   DM1.cdshijo.First;
   While Not DM1.cdshijo.Eof Do
   Begin
      If xAplicar > 0 Then
      Begin
         xfVenc := Trim(DM1.cdshijo.fieldbyname('CREANO').AsString + DM1.cdshijo.fieldbyname('CREMES').AsString);
         xEstAnt := Trim(DM1.cdshijo.fieldbyname('CREESTID').AsString);
         xEstDes := Trim(DM1.cdshijo.fieldbyname('CREESTADO').AsString);
         xAmoPag := DM1.cdshijo.fieldbyname('CRECAPITAL').AsCurrency;
         xIntPag := DM1.cdshijo.fieldbyname('CREMTOINT').AsCurrency;
         xGasPag := DM1.cdshijo.fieldbyname('CREMTOFLAT').AsCurrency;
         If (xfVenc > xFecCalCulo) And (DM1.cdshijo.fieldbyname('CREFVEN').AsString = DM1.cdshijo.fieldbyname('CREFVENINI').AsString) Then
         Begin
            If xCnd = '0' Then
            Begin
               xCuota := (DM1.cdshijo.fieldbyname('CREMTO').AsCurrency - DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency);
               If xCuota > xAplicar Then
               Begin
                  AplicaCronogramaPago(xAplicar, xExceso, 2, 'S', xFrmPag);
                  InsertaDetPagos(xAplicar, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
               End
               Else
               Begin
                  AplicaCronogramaPago(xCuota, xExceso, 1, 'S', xFrmPag);
                  InsertaDetPagos(xCuota, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
               End;
            End
            Else
            Begin
               If DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency > 0 Then
               Begin
                  xCuota := (DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency + DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency) - DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency;
                  If xCuota > xAplicar Then
                  Begin
                     AplicaCronogramaPago(xAplicar, xExceso, 2, 'N', xFrmPag);
                     InsertaDetPagos(xAplicar, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
                  End
                  Else
                  Begin
                     AplicaCronogramaPago(xCuota, xExceso, 0, 'N', xFrmPag);
                     InsertaDetPagos(xCuota, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
                  End;
               End
               Else
               Begin
                  If (Not DM1.cdshijo.fieldbyname('FLAGVAR').IsNull) And (DM1.cdshijo.fieldbyname('FLAGVAR').AsString = 'S') Then
                     xCuota := (DM1.cdshijo.fieldbyname('CREMTO').AsCurrency - DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency)
                  Else
                     xCuota := (DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency + DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency);

                  If xCuota > xAplicar Then
                  Begin
                     AplicaCronogramaPago(xAplicar, xExceso, 2, 'N', xFrmPag);
                     InsertaDetPagos(xAplicar, xExceso, xAmoPag, xIntPag, xGasPag, 0, xEstAnt, xEstDes, xFrmPag, xCnd);
                  End
                  Else
                  Begin
                     If (Not DM1.cdshijo.fieldbyname('FLAGVAR').IsNull) And (DM1.cdshijo.fieldbyname('FLAGVAR').AsString = 'S') Then
                        AplicaCronogramaPago(xCuota, xExceso, 1, 'S', xFrmPag)
                     Else
                        AplicaCronogramaPago(xCuota, xExceso, 0, 'N', xFrmPag);
                     InsertaDetPagos(xCuota, xExceso, xAmoPag, xIntPag, xGasPag, 0, xEstAnt, xEstDes, xFrmPag, xCnd);
                  End;
               End;
            End;
         End
         Else
         Begin
            xCuota := (DM1.cdshijo.fieldbyname('CREMTO').AsCurrency - DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency);
            If xCuota > xAplicar Then
            Begin
               AplicaCronogramaPago(xAplicar, xExceso, 2, 'S', xFrmPag);
               InsertaDetPagos(xAplicar, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
            End
            Else
            Begin
               AplicaCronogramaPago(xCuota, xExceso, 1, 'S', xFrmPag);
               InsertaDetPagos(xCuota, xExceso, xAmoPag, xIntPag, xGasPag, 1, xEstAnt, xEstDes, xFrmPag, xCnd);
            End;
         End;
      End;
      xAplicar := xAplicar - xCuota;
      DM1.cdshijo.Next;
   End;
   DM1.cdshijo.ApplyUpdates(0);
   DM1.cdsDLabo.ApplyUpdates(0);
   DM1.cdshijo.Close;
   DM1.cdsDLabo.Close;
   Close;
End;

Procedure TfNPago.GrbAplExc(xAsoId, xCreDid, xCreCuota: String; xAplExc: Currency);
Var
   xSQL: String;
Begin
   xSql := 'SELECT ASOID,CREDID,CRECUOTA,CREAPLEXC FROM CRE302 Where ASOID =' + QuotedStr(Trim(xAsoId)) + ' And CREDID=' + QuotedStr(Trim(xCreDid)) + ' And CRECUOTA=' + xCreCuota;
   DM1.cdsTipDesem.DataRequest(xSql);
   DM1.cdsTipDesem.Open;
   DM1.cdsTipDesem.Edit;
   DM1.cdsTipDesem.FieldByName('CREAPLEXC').AsCurrency := xAplExc;
   DM1.cdsTipDesem.ApplyUpdates(0);
   DM1.cdsTipDesem.Close;
End;

Function TfNPago.ValidaGrabaPag(xFrmPag: String): Char;
Begin
   Case StrToInt(xFrmPag) Of
      1:
         Begin
            If (Length(Trim(EdtForPago.Text)) = 0) Or
               (Length(Trim(mObsPag.Lines.Text)) = 0) Or
               (Length(Trim(EdtDocPag.Text)) = 0) Or
               (Length(Trim(DateToStr(DtpFecPag.Date))) = 0) Or
               (DM1.Valores(EdtMonCob.Text) = 0) Then
            Begin
               Result := 'N';
               MessageDlg(' Faltan Datos Para Poder Grabar El Pago  ', mtError, [mbOk], 0);
            End
            Else
            Begin
               Result := 'S';
            End;

         End;
      2:
         Begin
            If (Length(Trim(EdtForPago.Text)) = 0) Or
               (Length(Trim(DateToStr(DtpFecPag.Date))) = 0) Or
               (DM1.Valores(EdtMonCob.Text) = 0) Then
            Begin
               Result := 'N';
               MessageDlg(' Faltan Datos Para Poder Grabar El Pago  ', mtError, [mbOk], 0);
            End
            Else
            Begin
               Result := 'S';
            End;
         End;
      3:
         Begin
            If (Length(Trim(EdtForPago.Text)) = 0) Or
               (Length(Trim(EdtDesBan.Text)) = 0) Or
               (Length(Trim(DBLCuenta.Text)) = 0) Or
               (Length(Trim(EdtDocPag.Text)) = 0) Or
               (Length(Trim(mObsPag.Lines.Text)) = 0) Or
               (Length(Trim(DateToStr(DtpFecPag.Date))) = 0) Or
               (DM1.Valores(EdtMonCob.Text) = 0) Then
            Begin
               Result := 'N';
               MessageDlg(' Faltan Datos Para Poder Grabar El Pago  ', mtError, [mbOk], 0);
            End
            Else
            Begin
               Result := 'S';
            End;
         End;
      6:
         Begin
            If (Length(Trim(EdtForPago.Text)) = 0) Or
               (Length(Trim(mObsPag.Lines.Text)) = 0) Or
               (Length(Trim(DateToStr(DtpFecPag.Date))) = 0) Or
               (DM1.Valores(EdtMonCob.Text) = 0) Then
            Begin
               Result := 'N';
               MessageDlg(' Faltan Datos Para Poder Grabar El Pago  ', mtError, [mbOk], 0);
            End
            Else
            Begin
               Result := 'S';
            End;
         End
   Else
      Begin
         If (Length(Trim(EdtForPago.Text)) = 0) Or
            (Length(Trim(mObsPag.Lines.Text)) = 0) Or
            (Length(Trim(EdtDocPag.Text)) = 0) Or
            (Length(Trim(DateToStr(DtpFecPag.Date))) = 0) Or
            (DM1.Valores(EdtMonCob.Text) = 0) Then
         Begin
            Result := 'N';
            MessageDlg(' Faltan Datos Para Poder Grabar El Pago  ', mtError, [mbOk], 0);
         End
         Else
         Begin
            Result := 'S';
         End;
      End;
   End;
End;

Function TfNPago.ValidaIngresoBancos(xAsoId, xCreDocPag, xCrefPag: String): String;
Var
   xSQL: String;
Begin
   xSQL := 'SELECT ASOID,CREFPAG,CREDOCPAG,USUARIO,HREG FROM CRE310 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND CREDOCPAG=' + QuotedStr(xCreDocPag) + ' AND CREFPAG=' + QuotedStr(xCrefPag) + ' AND CREESTID<>''13'' AND FORPAGID=''03''';
   DM1.cdsEstCiv.Close;
   DM1.cdsEstCiv.DataRequest(xSQL);
   DM1.cdsEstCiv.Open;
   If DM1.cdsEstCiv.RecordCount > 0 Then
      Result := DM1.cdsEstCiv.FieldByName('USUARIO').AsString + '  Fecha y Hora  :  ' + DM1.cdsEstCiv.FieldByName('HREG').AsString
   Else
      Result := '';

   DM1.cdsEstCiv.Close;

End;

Procedure TfNPago.InsertaDetPagos(xCuotaApl, xExceso, xAmoPag, xIntPag, xGasPag: Currency; xEstado: Integer; xEstAnt, xDesAnt, xFrmPag, xCnd: String);
Var
   xFlgPag: Char;
   xFecCal, xAnoMes, xSQL, xDist: String;
   sUno, sDos, sTres, xSaldo, wSaldo, fSaldo: Currency;
Begin
   DM1.cdsDLabo.Insert;
   DM1.cdsDLabo.fieldbyname('CIAID').AsString := '02';
   DM1.cdsDLabo.fieldbyname('ASOID').AsString := DM1.cdshijo.fieldbyname('ASOID').AsString;
   DM1.cdsDLabo.fieldbyname('ASOCODMOD').AsString := DM1.cdshijo.fieldbyname('ASOCODMOD').AsString;
   DM1.cdsDLabo.fieldbyname('ASOCODAUX').AsString := DM1.cdshijo.fieldbyname('ASOCODAUX').AsString;
   DM1.cdsDLabo.fieldbyname('USEID').AsString := DM1.cdshijo.fieldbyname('USEID').AsString;
   DM1.cdsDLabo.fieldbyname('TIPCREID').AsString := DM1.cdshijo.fieldbyname('TIPCREID').AsString;
   DM1.cdsDLabo.fieldbyname('CREDID').AsString := DM1.cdshijo.fieldbyname('CREDID').AsString;
   DM1.cdsDLabo.fieldbyname('CRECUOTA').AsFloat := DM1.cdshijo.fieldbyname('CRECUOTA').AsFloat;
   DM1.cdsDLabo.fieldbyname('CREMTOCUO').AsFloat := DM1.cdshijo.fieldbyname('CREMTO').AsFloat;
   DM1.cdsDLabo.fieldbyname('CREMONLOC').AsFloat := xCuotaApl + xExceso;
   DM1.cdsDLabo.fieldbyname('CREMONEXT').AsFloat := (xCuotaApl + xExceso) / StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
   DM1.cdsDLabo.fieldbyname('CREMTOCOB').AsFloat := xCuotaApl + xExceso;
   DM1.cdsDLabo.fieldbyname('CREMTOEXC').AsFloat := xExceso;
   DM1.cdsDLabo.fieldbyname('TMONID').AsString := 'N';
   If DM1.xGrabaExc = 'N' Then
   Begin
      If xFrmPag = '15' Then
         xFecCal := Trim(Copy(DateToStr(DM1.FechasOutPut(DM1.FechaSys)), 7, 4) + Copy(DateToStr(DM1.FechasOutPut(DM1.FechaSys)), 4, 2))
      Else
         xFecCal := Trim(Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 7, 4) + Copy(DateToStr(DM1.FechasOutPut(DtpFecPag.Date)), 4, 2));
      xAnoMes := DM1.cdshijo.fieldbyname('CREANO').AsString + DM1.cdshijo.fieldbyname('CREMES').AsString;
      If xEstAnt = '27' Then
      Begin
         sUno := 0.00;
         sDos := 0.00;
         sTres := 0.00;
         fSaldo := 0;
         wSaldo := 0;
         xDist := 'A';
         If (StrToInt(xAnoMes) > StrToInt(xFecCal)) And (DM1.cdsHijo.fieldbyname('CREFVEN').AsString <> DM1.cdsHijo.fieldbyname('CREFVENINI').AsString) Then xDist := 'V';
         If (StrToInt(xFecCal) >= StrToInt(xAnoMes)) Then xDist := 'V';
         If (xCnd = '0') Then xDist := 'V';
         If xDist = 'V' Then
         Begin
            If xGasPag >= DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := 0.00;
               wSaldo := xCuotaApl;
            End
            Else
            Begin
               sUno := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency - xGasPag;
               If sUno >= xCuotaApl Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := xCuotaApl;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := sUno;
                  wSaldo := xCuotaApl - sUno;
               End;
            End;
            If xIntPag >= DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := 0.00;
               fSaldo := wSaldo;
            End
            Else
            Begin
               sDos := DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency - xIntPag;
               If sDos >= wSaldo Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := wSaldo;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := sDos;
                  fSaldo := wSaldo - sDos;
               End;
            End;
            If xAmoPag >= DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := 0.00;
            End
            Else
            Begin
               sTres := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency - xAmoPag;
               If sTres >= fSaldo Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := fSaldo;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := sTres;
               End;
            End;
         End
         Else
         Begin
            DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := 0.00;
            If xGasPag >= DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := 0.00;
               wSaldo := xCuotaApl;
            End
            Else
            Begin
               sUno := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency - xGasPag;
               If sUno >= xCuotaApl Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := xCuotaApl;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := sUno;
                  wSaldo := xCuotaApl - sUno;
               End;
            End;

            If xAmoPag >= DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := 0.00;
            End
            Else
            Begin
               sTres := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency - xAmoPag;
               If sTres >= wSaldo Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := wSaldo;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := sTres;
               End;
            End;
         End;
      End
      Else
      Begin
         sUno := 0.00;
         sDos := 0.00;
         xDist := 'A';
         If (StrToInt(xAnoMes) > StrToInt(xFecCal)) And (DM1.cdsHijo.fieldbyname('CREFVEN').AsString <> DM1.cdsHijo.fieldbyname('CREFVENINI').AsString) Then xDist := 'V';
         If (StrToInt(xFecCal) >= StrToInt(xAnoMes)) Then xDist := 'V';
         If (xCnd = '0') Then xDist := 'V';
         If xDist = 'V' Then
         Begin
            If xCuotaApl > DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
               sUno := xCuotaApl - DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
               If sUno > DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency;
                  sDos := sUno - DM1.cdshijo.fieldbyname('CREINTERES').AsCurrency;
                  If sDos > DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
                  Begin
                     DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency;
                  End
                  Else
                  Begin
                     DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := sDos;
                  End;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := sUno;
               End;
            End
            Else
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := xCuotaApl;
            End;
         End
         Else
         Begin
            DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := 0.00;
            If xCuotaApl > DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency Then
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
               sUno := xCuotaApl - DM1.cdshijo.fieldbyname('CREFLAT').AsCurrency;
               If sUno > DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency Then
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := DM1.cdshijo.fieldbyname('CREAMORT').AsCurrency;
               End
               Else
               Begin
                  DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := sUno;
               End;
            End
            Else
            Begin
               DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := xCuotaApl;
            End;
         End;
      End;
   End
   Else
   Begin
      DM1.cdsDLabo.fieldbyname('CREAMORT').AsCurrency := 0;
      DM1.cdsDLabo.fieldbyname('CREFLAT').AsCurrency := 0;
      DM1.cdsDLabo.fieldbyname('CREINTERES').AsCurrency := 0;
   End;

   If xFrmPag = '18' Then
   Begin
      xSaldo := DM1.cdsCEdu.FieldByName('IMPORTE').AsCurrency - DM1.Valores(EdtMonCob.Text);
      DM1.cdsCEdu.Edit;
      DM1.cdsCEdu.FieldByName('IMPORTE').AsCurrency := xSaldo;
      DM1.cdsDLabo.fieldbyname('FOPERACTMP').AsString := DM1.cdsCEdu.FieldByName('FOPERACTMP').AsString;
      DM1.cdsDLabo.fieldbyname('NROOPETMP').AsString := DM1.cdsCEdu.FieldByName('NROOPETMP').AsString;
      If xSaldo <= 0 Then
      Begin
         xSql := 'UPDATE COB332 SET FL_EXISTE=''S'',FL_CTACTE=''S'',FL_NODEST=NULL,FL_NOORIG=NULL,FL_COBSS=NULL  WHERE APOSEC =' + QuotedStr(Trim(DM1.cdsCEdu.FieldByName('APOSEC').AsString)) + ' And ASONCTA=' + QuotedStr(Trim(DM1.cdsCEdu.FieldByName('ASONCTA').AsString));
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         DM1.cdsCEdu.Delete;
      End;
      DM1.cdsCEdu.ApplyUpdates(0);
      DM1.cdsCEdu.Close;
      EdtMonCob.ReadOnly := True;
   End;

   DM1.cdsDLabo.fieldbyname('TCAMBIO').AsFloat := StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
   DM1.cdsDLabo.fieldbyname('USUARIO').AsString := DM1.wUsuario;
   DM1.cdsDLabo.fieldbyname('FREG').AsDateTime := DM1.FechaSys;
   DM1.cdsDLabo.fieldbyname('UPROID').AsString := DM1.cdshijo.fieldbyname('UPROID').AsString;
   DM1.cdsDLabo.fieldbyname('DPTOID').AsString := DM1.cdshijo.fieldbyname('DPTOID').AsString;
   DM1.cdsDLabo.fieldbyname('UPAGOID').AsString := DM1.cdshijo.fieldbyname('UPAGOID').AsString;
   DM1.cdsDLabo.fieldbyname('ASOAPENOM').AsString := DM1.cdshijo.fieldbyname('ASOAPENOM').AsString;
   DM1.cdsDLabo.fieldbyname('CIUDID').AsString := DM1.cdsAso.fieldbyname('CIUDID').AsString;
   DM1.cdsDLabo.fieldbyname('CREANO').AsString := DM1.cdshijo.fieldbyname('CREANO').AsString;
   DM1.cdsDLabo.fieldbyname('CREMES').AsString := DM1.cdshijo.fieldbyname('CREMES').AsString;
   DM1.cdsDLabo.fieldbyname('AREAID').AsString := DM1.xArea;
   DM1.cdsDLabo.fieldbyname('FORPAGABR').AsString := DM1.CrgDescrip('FORPAGOID=' + QuotedStr(Trim(xFrmPag)), 'COB101', 'FORPAGOABR');
   If xFrmPag = '15' Then
   Begin
   End
   Else
   Begin
      DM1.cdsDLabo.fieldbyname('TRANSINTID').AsString := 'CUO';
      DM1.cdsDLabo.fieldbyname('FORPAGID').AsString := Trim(DBLCTipCob.Text);
      If xFrmPag = '03' Then
      Begin
         DM1.cdsDLabo.fieldbyname('CREDOCPAG').AsString := Trim(EdtPreBco.Text + EdtDocPag.Text);
         DM1.cdsDLabo.fieldbyname('NROOPE').AsString := Trim(EdtPreBco.Text + EdtDocPag.Text);
      End
      Else
      Begin
         DM1.cdsDLabo.fieldbyname('CREDOCPAG').AsString := Trim(EdtDocPag.Text);
         DM1.cdsDLabo.fieldbyname('NROOPE').AsString := Trim(EdtDocPag.Text);
      End;
      DM1.cdsDLabo.fieldbyname('CREFPAG').AsDateTime := DM1.FechasOutPut(DtpFecPag.Date);
      DM1.cdsDLabo.fieldbyname('BANCOID').AsString := Trim(DBLCBanco.Text);
      DM1.cdsDLabo.fieldbyname('CCBCOID').AsString := Trim(DBLCuenta.Text);
      DM1.cdsDLabo.fieldbyname('CREOBS').AsString := Trim(mObsPag.Lines.Text);
   End;
   DM1.cdsDLabo.fieldbyname('OFDESID').AsString := DM1.xOfiDes;
   DM1.cdsDLabo.fieldbyname('CREESTID').AsString := DM1.cdshijo.fieldbyname('CREESTID').AsString;
   DM1.cdsDLabo.fieldbyname('CREESTADO').AsString := DM1.cdshijo.fieldbyname('CREESTADO').AsString;
   DM1.cdsDLabo.fieldbyname('FOPERAC').AsDateTime := DM1.FechaSys;
   DM1.cdsDLabo.fieldbyname('HREG').AsString := DateToStr(DM1.FechaSys) + DM1.HoraSys;
   DM1.cdsDLabo.fieldbyname('CREESTANT').AsString := xEstAnt;
   DM1.cdsDLabo.fieldbyname('CREESTANTDES').AsString := xDesAnt;
   DM1.cdsDLabo.fieldbyname('PERCONTA').AsString := Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2);
   DM1.cdsDLabo.fieldbyname('CNTANOMM').AsString := Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2);
   DM1.cdsDLabo.fieldbyname('TIPOCONT').AsString := DM1.CrgDescrip('IDCONT=' + QuotedStr(Trim(xFrmPag)), 'COB804', 'TIPOCONT');
   If DM1.xGrabaExc = 'S' Then
   Begin
      DM1.cdsDLabo.fieldbyname('CREMTOEXC').AsCurrency := xCuotaApl;
      DM1.cdsDLabo.fieldbyname('TRANSINTID').AsString := 'EXC';
   End;
End;

Procedure TfNPago.AplicaCronogramaPago(xCuotaApl, xExceso: Currency; xEstado: Integer; xVen: Char; xFrmPag: String);
Var
   xEstId, xFlg, xEstCuo, xConsulta: String;
   xSldApli: Currency;
Begin
   Case xEstado Of
      0:
         Begin
            xEstId := '23';
            xEstCuo := 'CANCELADO A';
            xFlg := 'A';
         End;
      1:
         Begin
            xEstId := '21';
            xEstCuo := 'CANCELADO';
            xFlg := 'P';
         End
   Else
      Begin
         xEstId := '27';
         xEstCuo := 'PARCIAL';
      End;
   End;
   DM1.cdshijo.Edit;
   DM1.cdshijo.fieldbyname('CREESTID').AsString := xEstId;
   DM1.cdshijo.fieldbyname('CREESTADO').AsString := xEstCuo;
   If (xFrmPag = '18') And (xExceso > 0) Then
   Begin
      DM1.cdshijo.fieldbyname('CREMTOEXC').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOEXC').AsCurrency + xExceso;
      DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency + xCuotaApl + xExceso;
   End
   Else
   Begin
      DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency + xCuotaApl;
   End;
   If xEstado > 1 Then
      DM1.cdshijo.fieldbyname('CRESALDO').AsCurrency := DM1.cdshijo.fieldbyname('CREMTO').AsCurrency - DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency
   Else
      DM1.cdshijo.fieldbyname('CRESALDO').AsCurrency := 0;
   If xFrmPag = '15' Then
      DM1.cdshijo.fieldbyname('CREFPAG').AsDateTime := DM1.FechasOutPut(DM1.FechaSys)
   Else
      DM1.cdshijo.fieldbyname('CREFPAG').AsDateTime := DM1.FechasOutPut(DtpFecPag.Date);

   DM1.cdshijo.fieldbyname('FLGPAG').AsString := xFlg;
   DM1.cdshijo.fieldbyname('TCAMBIO').AsCurrency := StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
   DM1.cdshijo.fieldbyname('CREMONLOC').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency;
   DM1.cdshijo.fieldbyname('CREMONEXT').AsCurrency := DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency / StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
   If xFrmPag <> '15' Then
   Begin
      If xFrmPag = '03' Then
      Begin
         DM1.cdshijo.fieldbyname('CREDOCPAG').AsString := Trim(EdtPreBco.Text + EdtDocPag.Text);
         DM1.cdshijo.fieldbyname('NROOPE').AsString := Trim(EdtPreBco.Text + EdtDocPag.Text);
      End
      Else
      Begin
         DM1.cdshijo.fieldbyname('CREDOCPAG').AsString := Trim(EdtDocPag.Text);
         DM1.cdshijo.fieldbyname('NROOPE').AsString := Trim(EdtDocPag.Text);
      End;
   End;

   If xFlg = 'P' Then DM1.cdshijo.fieldbyname('FLGINT').AsString := 'S';
   DM1.cdshijo.fieldbyname('FOPERAC').AsDateTime := DM1.FechaSys;
   xSldApli := DM1.cdshijo.fieldbyname('CREMTOCOB').AsCurrency;
   If xVen = 'S' Then
      DistCuotaPag(xSldApli, 1)
   Else
      DistCuotaPag(xSldApli, 0);
End;

Procedure TfNPago.EdtMonCobKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Not (key In [#8, '0'..'9', DecimalSeparator, '+', '-']) Then key := #0;
End;

Procedure TfNPago.EdtMonCobVerKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Not (key In [#8, '0'..'9', DecimalSeparator, '+', '-']) Then key := #0;
End;

End.


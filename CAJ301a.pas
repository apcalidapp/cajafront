Unit CAJ301a;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ301a
// Formulario           :   fPagAnter
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Ver el Detalle de Pagos de Aportes

// Actualizaciones      :
// HPP_200907_CAJ  Memorándum 026-2009-DM-ECB - SAR2009-0551 - DAD-JD-2009-0133 JUVER DE LA CRUZ
// HPP_201101_CAJ  Control de impresión
// HPC_201114_CAJ  23/09/2011  -  Al Imprimir copia de Recibo debe mostrar la fecha de pago
// HPP_201116_CAJ       : Se realiza el pase a producción a partir del pase HPC_201114_CAJ
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, ppBands, ppStrtch,
   ppMemo, ppCtrls, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd,
   ppReport;

Type
   TfPagAnter = Class(TForm)
      BitPrint: TBitBtn;
      BitSalir: TBitBtn;
      dtgPagAnt: TwwDBGrid;
      BitAnular: TBitBtn;
      RpRecApo: TppReport;
      ppHeaderBand1: TppHeaderBand;
      ppLabel1: TppLabel;
      ppLabel3: TppLabel;
      ppLabel2: TppLabel;
      ppLabel4: TppLabel;
      ppLabel19: TppLabel;
      DBMonto01: TppLabel;
      DBMonto02: TppLabel;
      ppDetailBand1: TppDetailBand;
      ppLabel18: TppLabel;
      Documento01: TppLabel;
      pplMontosol: TppLabel;
      Asoapenom01: TppLabel;
      Usuario01: TppLabel;
      NumLet01: TppLabel;
      ppLabel14: TppLabel;
      Documento02: TppLabel;
      pplMontosol2: TppLabel;
      pplCredid2: TppLabel;
      Asoapenom02: TppLabel;
      Usuario02: TppLabel;
      NumLet02: TppLabel;
      lblCopia01: TppLabel;
      lblCopia02: TppLabel;
      ppLine1: TppLine;
      ppLine2: TppLine;
      ppLabel5: TppLabel;
      mTexto01: TppMemo;
      mTexto02: TppMemo;
      ppLabel6: TppLabel;
      ppLabel7: TppLabel;
      ppFooterBand1: TppFooterBand;
      Fecha01: TppLabel;
      Fecha02: TppLabel;
// Inicio: HPP_201116_CAJ
      mCopia: TppMemo;
      mCopia1: TppMemo;
      pplFecPag: TppLabel;
      pplFecPag1: TppLabel;
      Procedure BitSalirClick(Sender: TObject);
      Procedure BitPrintClick(Sender: TObject);
      Procedure BitAnularClick(Sender: TObject);

   Private
    { Private declarations }
      Procedure ImprimirRecibo();
// Fin: HPP_201116_CAJ
   Public
    { Public declarations }
   End;

Var
   fPagAnter: TfPagAnter;

Implementation

Uses CAJDM1, DB, CAJ201e;

{$R *.dfm}

Procedure TfPagAnter.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfPagAnter.BitPrintClick(Sender: TObject);
Var
   xAsoid, xSQL, xNumOpe, xFecOpe: String;
   Boton: Integer;
Begin
   If dtgPagAnt.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoid := DM1.cdsTResol.FieldByName('ASOID').AsString;
   xNumOpe := DM1.cdsTResol.FieldByName('TRANSNOPE').AsString;
   xFecOpe := DM1.cdsTResol.FieldByName('TRANSFOPE').AsString;

   If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
   Begin
      If DM1.ControlImpresion(xAsoid, xNumOpe, 'APO') Then
      Begin
         Boton := Application.MessageBox('¿Está Seguro de Habilitar la Re-Impresión del Recibo?', 'Detalle de Pagos', MB_YESNO + MB_ICONQUESTION);
         If Boton = ID_YES Then
         Begin
            xSQL := 'UPDATE APO301 SET APOFNP=NULL WHERE ASOID=' + QuotedStr(xAsoid) + ' AND TRANSNOPE=' + QuotedStr(xNumOpe) + ' AND TRANSFOPE=' + QuotedStr(xFecOpe) + ' AND FORPAGOID=''02'' AND TRANSINTID=''APO'' ';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            MessageDlg(' IMPRESION DE RECIBO HABILITADA !!! ', mtInformation, [mbOk], 0);
         End;
      End;
   End;

   If DM1.ControlImpresion(xAsoid, xNumOpe, 'APO') Then
   Begin
      MessageDlg(' RECIBO YA FUE IMPRESO, NECESITA AUTORIZACION DE UN NIVEL SUPERIOR !!! ', mtError, [mbOk], 0);
      Exit;
   End
   Else
   Begin
      ImprimirRecibo;
      If DM1.NivelUsuario(DM1.wUsuario) = 1 Then
      Begin
         xSQL := 'UPDATE APO301 SET APOFNP=''I'' WHERE ASOID=' + QuotedStr(xAsoid) + ' AND TRANSNOPE=' + QuotedStr(xNumOpe) + ' AND TRANSFOPE=' + QuotedStr(xFecOpe) + ' AND FORPAGOID=''02'' AND TRANSINTID=''APO'' AND ROWNUM=1 ';
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      End;
   End;
End;

Procedure TfPagAnter.BitAnularClick(Sender: TObject);
Var
   xAsoid, xCreDid, xCreCuota, xDocPag, xCrefPag, xSql, xFrmPag, xUser: String;
   xRegistro: TBookmark;
   xImporte, xImpApl: Currency;
   Boton: Integer;
Begin
   If dtgPagAnt.DataSource.DataSet.RecordCount = 0 Then Exit;
   If Not ((DM1.NivelUsuario(DM1.wUsuario) = 3) And (DM1.xOfiDes = '01')) Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION. !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If DM1.cdsTResol.FieldByName('TRANSFOPE').AsString <> DateToStr(DM1.FechaSys) Then
   Begin
      MessageDlg('LA ANULACION DE PAGOS POR APORTES EN EFECTIVO, SOLO ES POSIBLE EL MISMO DIA DE LA OPERACION.!!!', mtError, [mbOk], 0);
      Exit;
   End;

   If DM1.NivelUsuario(DM1.wUsuario) = 3 Then
   Else
   Begin
      If DM1.cdsTResol.FieldByName('OFDESID').AsString <> DM1.xOfiDes Then
      Begin
         MessageDlg('LA ANULACION DE PAGOS POR APORTES EN EFECTIVO, SOLO ES POSIBLE PARA LAS OPERACIONES GENERADAS EN EL MISMO ORIGEN.!!!', mtError, [mbOk], 0);
         Exit;
      End;
   End;

   DM1.xSgr := 'ANUAPO';
   Boton := Application.MessageBox('¿Está Seguro De Eliminar Los Aportes De Este Documento?',
      'Anular Aportes', MB_YESNO + MB_ICONQUESTION);

   If Boton = ID_YES Then
   Begin
      xRegistro := DM1.cdsTResol.GetBookmark;
      Begin
         fMenObs := Nil;
         fMenObs := tfMenObs.Create(Self);
         fMenObs.Caption := 'Anulación De Aportes ';
         fMenObs.Showmodal;
         fMenObs.Free;
      End;
      DM1.cdsTResol.GotoBookmark(xRegistro);
      Close;
   End;


End;



Procedure TfPagAnter.ImprimirRecibo;
Var
   Boton, xLin: Integer;
   xAsoid, xSQL, xCorrelativo, xPeriodo, xMeses: String;
   xTot, xMontApo: Real;
Begin
  // Inicio: HPP_201116_CAJ
   pplFecPag.Visible := False;
   pplFecPag1.Visible := False;
   mCopia.Visible := False;
   mCopia1.Visible := False;
   If datetostr(now) <> Datetostr(DM1.cdsTResol.FieldByName('TRANSFOPE').AsDateTime) Then
   Begin
      pplFecPag.Visible := True;
      pplFecPag1.Visible := True;
      pplFecPag.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsTResol.FieldByName('TRANSFOPE').AsDateTime);
      pplFecPag1.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsTResol.FieldByName('TRANSFOPE').AsDateTime);
      mCopia.Visible := True;
      mCopia1.Visible := True;
   End;
  // Fin: HPP_201116_CAJ

   Documento01.Caption := 'Comprobante De Ingreso N° : ' + DM1.cdsTResol.FieldByName('TRANSNOPE').AsString;
   Documento02.Caption := Documento01.Caption;
   Asoapenom01.Caption := Trim(DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString) + ' ( Cod.Mod : ' + Trim(DM1.cdsAso.FieldByName('ASOCODMOD').AsString) + ' )';
   Asoapenom02.Caption := Asoapenom01.Caption;
   xTot := Int(DM1.cdsTResol.FieldByName('TRANSMTO').AsCurrency);
   NumLet01.Caption := '(' + trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)), DM1.cdsTResol.FieldByName('TRANSMTO').AsCurrency)) + ')';
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   DBMonto01.Caption := 'S/ ' + FormatFloat('###,##0.#0', DM1.cdsTResol.FieldByName('TRANSMTO').AsCurrency);
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   DBMonto02.Caption := DBMonto01.Caption;
   Usuario01.Caption := DM1.CrgDescrip('USERID=' + QuotedStr(DM1.cdsTResol.FieldByName('USUARIO').AsString), 'USERTABLE', 'USERNOM');
   Usuario02.Caption := Usuario01.Caption;
   NumLet02.Caption := NumLet01.Caption;
   Fecha01.Caption := 'Fecha de Impresión: ' + FormatDateTime('d "de" mmmm "del" yyyy', now) + ' - ' + TimeToStr(Time);
   Fecha02.Caption := Fecha01.Caption;
   xSQL := 'SELECT ASOID,TRANSANO,TRANSMES,TRANSMTO FROM APO301 WHERE ASOID=' + QuotedStr(DM1.cdsTResol.FieldByName('ASOID').AsString) + ' AND TRANSFOPE=' + QuotedStr(DM1.cdsTResol.FieldByName('TRANSFOPE').AsString) + ' AND TRANSINTID=''APO'' AND USUARIO=' + QuotedStr(DM1.cdsTResol.FieldByName('USUARIO').AsString) + ' AND FORPAGOID=''02'' AND TRANSNOPE=' + QuotedStr(DM1.cdsTResol.FieldByName('TRANSNOPE').AsString) + ' ORDER BY TRANSANO,TRANSMES ';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQL);
   DM1.cdsQry2.Open;
   If DM1.cdsQry2.RecordCount > 0 Then
   Begin
      xMontApo := 0;
      xMeses := '';
      mTexto01.Text := '';
      mTexto02.Text := '';
      DM1.cdsQry2.First;
      xLin := 0;
      While Not DM1.cdsQry2.Eof Do
      Begin
         xLin := xLin + 1;
         xMontApo := xMontApo + DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat;
         If xLin < 3 Then
            xMeses := xMeses + (DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('TRANSMES').AsString), 'S') + '/' + DM1.cdsQry2.FieldByname('TRANSANO').AsString) + '= ' + DM1.StrSpace(FormatFloat('##,##0.#0', DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat), 5) + '   '
         Else
         Begin
            xLin := 0;
            xMeses := xMeses + (DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('TRANSMES').AsString), 'S') + '/' + DM1.cdsQry2.FieldByname('TRANSANO').AsString) + '= ' + DM1.StrSpace(FormatFloat('##,##0.#0', DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat), 5) + #13;
         End;
         DM1.cdsQry2.Next;
      End;
      mTexto01.Lines.Add('');
      mTexto01.Lines.Add('POR LOS MESES (En Nuevos Soles)');
      mTexto01.Lines.Add('------------------------------');
      mTexto01.Lines.Add('');
      mTexto01.Lines.Add(Copy(xMeses, 1, Length(Trim(xMeses))));

      mTexto02.Lines.Add('');
      mTexto02.Lines.Add('POR LOS MESES (En Nuevos Soles)');
      mTexto02.Lines.Add('------------------------------');
      mTexto02.Lines.Add('');
      mTexto02.Lines.Add(Copy(xMeses, 1, Length(Trim(xMeses))));
   End;
   DM1.cdsQry2.Close;
   RpRecApo.Print;
   RpRecApo.Cancel;
End;

End.


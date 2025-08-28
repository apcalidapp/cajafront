Unit COBD001;
// Inicio Uso Estándares          : 01/08/2011
// Unidad                         : COBD00-----1
// Formulario                     : FNuevoPago
// Fecha de Creación              : 02/01/2012
// Autor                          : Ricardo Medina Zavaleta.
// Objetivo                       : Ingreso Manual de Pagos
// Relacion de pases a producción : HPC_201202_CAJ

// HPC_201202_CAJ                 : Inicio Nuevo Ingreso Manual de Pagos a Cuotas
// DPP_201204_CAJ                 : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201206_CAJ                 : RMEDINA ,amortización/cancelaciòn de créditos
// DPP_201207_CAJ                 : Se realiza el pase a producción a partir del HPC_201206_CAJ
// HPC_201208_CAJ                 : Se cambia por un procedimiento general la amortizacion y/o cancelacion
//                                  Se actualiza Fondo de Desgravamen en la cobranza
// DPP_201208_CAJ                 : Pase a producción a partir del pase HPC_201208_CAJ
// SPP_201401_CAJ                 : Implementación de controles de caja
// HPC_201503_CAJ                 : En la impresión del Recibo se amplia el formato de impresión a 9,999.99
// HPC_201701_CAJ                 : Modificacion Reporte de impresion de pago de credito por cuotas
// HPC_201901_CAJ                 : Recibo de Ingresos en formato Laser
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201907_CAJ    : Validación docente que tenga solicitud de documentacion de crédito vigente cuando quiera pagar en su totalidad del saldo de las cuotas con estado "Por cobrar"
// HPC_201923_CRE    Cobrar Interes en Proceso para cuotas anticipadas
// CAJ_202301_HPC    Se adicionó control transaccional  
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, fcButton, fcImgBtn, fcShapeBtn, Grids, Wwdbigrd, Wwdbgrid,
   StdCtrls, ExtCtrls, wwdblook, ComCtrls, ImgList, DB, DBClient,
   wwdbdatetimepicker, Buttons, ppBands, ppMemo, ppStrtch, ppCtrls, ppVar,
   ppPrnabl, ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDB,
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   ppDBPipe, DBGrids, ppEndUsr, ppParameter, fcLabel;
// fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


Type
   TFNuevoPago = Class(TForm)
      rdgMetodoPagoaFuturo: TRadioGroup;
      dbgAbono: TwwDBGrid;
      imgFlecha: TImageList;
      ChkPagCuotasFuturo: TCheckBox;
      mObsPag: TMemo;
      Label9: TLabel;
      BitGrabar: TBitBtn;
      BitSalir: TBitBtn;
      Image1: TImage;
      Image2: TImage;
      grbExcedente: TGroupBox;
      Label12: TLabel;
      Label14: TLabel;
      Chkexceso: TCheckBox;
      Panel1: TPanel;
      edtExcedente: TEdit;
      grbDatos: TGroupBox;
      DBLCTipCob: TwwDBLookupCombo;
      Label5: TLabel;
      EdtForPago: TEdit;
      Shape1: TShape;
      DBLCBanco: TwwDBLookupCombo;
      Label6: TLabel;
      EdtDesBan: TEdit;
      Label7: TLabel;
      DBLCuenta: TwwDBLookupCombo;
      Label2: TLabel;
      DtpFecPag: TwwDBDateTimePicker;
      Label4: TLabel;
      EdtPreBco: TEdit;
      EdtDocPag: TEdit;
      Label1: TLabel;
      Label3: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      DtpFecReg: TDateTimePicker;
      Btnfiltra: TfcShapeBtn;
      pnlImportePagar: TPanel;
      edtmonpag: TEdit;
      ppdbCuotas: TppDBPipeline;
      RpRecCuo: TppReport;
      chkCuoMesVencida: TCheckBox;
      chkCuoMesanteriorVencida: TCheckBox;
      //Label10: TLabel;
      GrbXCre: TGroupBox;
      dbgCreditos: TwwDBGrid;
      chkXCre: TCheckBox;
      Shape2: TShape;
      Shape3: TShape;
      Label8: TLabel;
      Label10: TLabel;
      pnlxPucho: TPanel;
      dbgxPucho: TwwDBGrid;
      DSXPUCHOS: TDataSource;
      CDSXPUCHOS: TClientDataSet;
      DSXPUCHODESCARGO: TDataSource;
      CDSXPUCHODESCARGO: TClientDataSet;
      edtDocPag2: TEdit;
      DtpFecPag2: TwwDBDateTimePicker;
      edtmonpag2: TEdit;
      Btnadiciona: TfcShapeBtn;
      BtnFiltra2: TfcShapeBtn;
      BtnPuchos: TfcShapeBtn;
      Shape4: TShape;
      Label15: TLabel;
      Button1: TButton;
      pnlDetBoletas: TPanel;
      Shape5: TShape;
      Button2: TButton;
      dbgDetBoletas: TwwDBGrid;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
    ppParameterList1: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppLabel10: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel19: TppLabel;
    DBMonto01: TppLabel;
    DBMonto02: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    Documento01: TppLabel;
    Documento02: TppLabel;
    Asoapenom01: TppLabel;
    pplMontosol: TppLabel;
    pplMontosol2: TppLabel;
    Asoapenom02: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppLabel18: TppLabel;
    Usuario01: TppLabel;
    NumLet01: TppLabel;
    ppLabel16: TppLabel;
    pplCredid2: TppLabel;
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
    ppDBMemo1: TppDBMemo;
    ppDBMemo2: TppDBMemo;
    pplFecPag: TppLabel;
    pplFecPag1: TppLabel;
// Inicio SPP_201401_CAJ   
    //mCopia: TppMemo;
    //mCopia1: TppMemo;
    ppFooterBand2: TppFooterBand;
    Fecha02: TppLabel;
    RpCuoLaser: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    DBMonto03: TppLabel;
    DBMonto04: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppSystemVariable4: TppSystemVariable;
    Documento03: TppLabel;
    Documento04: TppLabel;
    Asoapenom03: TppLabel;
    ppLabel12: TppLabel;
    ppLabel22: TppLabel;
    Asoapenom04: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    NumLet03: TppLabel;
    NumLet04: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    mTexto03: TppMemo;
    mTexto04: TppMemo;
    ppDBMemo3: TppDBMemo;
    ppDBMemo4: TppDBMemo;
    ppLabel30: TppLabel;
    Usuario03: TppLabel;
    ppLabel32: TppLabel;
    Usuario04: TppLabel;
    pplFecPag2: TppLabel;
    pplFecPag3: TppLabel;
    Fecha03: TppLabel;
    Fecha04: TppLabel;
    lblCopia03: TppLabel;
    lblCopia04: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    Fecha01: TppLabel;
    Timer1: TTimer;
// Fin SPP_201401_CAJ   
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    pnlCobrar: TPanel;
    Label21: TLabel;
    Label22: TLabel;
    Panel2: TPanel;
    EdtMonRedon: TfcLabel;
    EdtMonCobrado: TfcLabel;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      Procedure dbgAbonoDrawDataCell(Sender: TObject; Const Rect: TRect;
         Field: TField; State: TGridDrawState);
      Procedure ChkPagCuotasFuturoClick(Sender: TObject);
      Procedure rdgMetodoPagoaFuturoClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure dbgAbonoCalcCellColors(Sender: TObject; Field: TField;
         State: TGridDrawState; Highlight: Boolean; AFont: TFont;
         ABrush: TBrush);
      Procedure FormCreate(Sender: TObject);
      Procedure DBLCTipCobChange(Sender: TObject);
      Procedure DtpFecPagChange(Sender: TObject);
      Procedure DtpFecPagExit(Sender: TObject);
      Procedure BitGrabarClick(Sender: TObject);
      Procedure DBLCBancoChange(Sender: TObject);
      Procedure EdtDesBanChange(Sender: TObject);
      Procedure edtmonpagKeyPress(Sender: TObject; Var Key: Char);
      Procedure edtmonpagExit(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure DBLCuentaChange(Sender: TObject);
      Procedure DBLCuentaExit(Sender: TObject);
      Procedure DBLCBancoExit(Sender: TObject);
      Procedure BtnfiltraClick(Sender: TObject);
      Procedure BitSalirClick(Sender: TObject);
      Procedure EdtDocPagKeyPress(Sender: TObject; Var Key: Char);
      Procedure EdtDocPagExit(Sender: TObject);
      Procedure chkCuoMesVencidaClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure chkCuoMesanteriorVencidaClick(Sender: TObject);
      Procedure VerificaPrestParalelos(vsAsoid: String);
      Procedure chkXCreClick(Sender: TObject);
      Procedure dbgCreditosRowChanged(Sender: TObject);
      Function VerificaInteresCre310(vsAsoid, vsCredid: String; VsCrecuota: Integer): currency;
      Procedure dbgAbonoDblClick(Sender: TObject);
      Procedure dbgxPuchoIButtonClick(Sender: TObject);
      Procedure edtDocPag2KeyPress(Sender: TObject; Var Key: Char);
      Procedure edtmonpag2KeyPress(Sender: TObject; Var Key: Char);
      Procedure edtDocPag2Exit(Sender: TObject);
      Procedure BtnadicionaClick(Sender: TObject);
      Procedure edtmonpag2Exit(Sender: TObject);
      Procedure BtnFiltra2Click(Sender: TObject);
      Procedure BtnPuchosClick(Sender: TObject);
      Procedure dbgxPuchoKeyDown(Sender: TObject; Var Key: Word;
         Shift: TShiftState);
      Procedure Button1Click(Sender: TObject);
      Procedure Button2Click(Sender: TObject);
      Procedure grbExcedenteDblClick(Sender: TObject);
// Inicio SPP_201401_CAJ 
    procedure dbgAbonoMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
// Fin SPP_201401_CAJ 
   Private
    { Private declarations }
      Function ValidaIngresoBancos(xAsoId, xCreDocPag, xCrefPag: String): String;
      Function GnrCEfe(): String;
      Function DistPagos(): String;
      Procedure ActfootBoletas();
      Procedure ActfootDetBoletas();
   Public
      xAfuturo, xAsoid, xPer, xCredid, vsRcobid, vsDetRcobid, vsPago, vsTipCont: String;
      xPer2: String;
      xSaldo, xSaldoFinal: currency;
      vcuenta: integer;
      vnMonpag, vnValFoot: currency;
      vsPorPuchos: Boolean;
      vsReProcesa: Boolean;
      Procedure ImpReciboEfe(xAsoId, xCreDocPag, xForpagId, xNuevo: String);
    { Public declarations }
   End;

Var
   FNuevoPago: TFNuevoPago;

Implementation

uses CAJDM1;

{$R *.dfm}

// Inicio SPP_201401_CAJ Implementación de controles de caja
Type
   THintConFont = Class(THintWindow)
      Constructor Create(AOwner: TComponent); Override;
   End;

Constructor THintConFont.Create(AOwner: TComponent);
Begin
   Inherited
      Create(Aowner);
   Canvas.Font.Name := 'Times New Roman';
   Canvas.Font.Size := 20;
   Canvas.Brush.Color := clYellow;
   Canvas.Font.Color := clYellow;
End;
// Fin SPP_201401_CAJ Implementación de controles de caja

Procedure TFNuevoPago.dbgAbonoDrawDataCell(Sender: TObject;
   Const Rect: TRect; Field: TField; State: TGridDrawState);
Begin
// Inicio  SPP_201401_CAJ  - Controles de Caja
   If Dm1.cdsGrupos.RecordCount<=0 Then Exit;

   If ((Field.DisplayName = 'Crédito') Or
      (Field.DisplayName = 'Cuota') Or
      (Field.DisplayName = 'FecVen~Original') Or
      (Field.DisplayName = 'Pago') ) And
      (DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) And
      (DM1.cdsGrupos.FieldByName('PAGO').AsFloat = DM1.cdsGrupos.FieldByName('SALDO').AsFloat )Then
   Begin
      dbgAbono.Canvas.Brush.Color := $00A2A532;
      dbgAbono.DefaultDrawDataCell(Rect, Field, State);
   End;

   If ((Field.DisplayName = 'Crédito') Or
      (Field.DisplayName = 'Cuota') Or
      (Field.DisplayName = 'FecVen~Original') Or
      (Field.DisplayName = 'Pago') ) And
      (DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) And
      (DM1.cdsGrupos.FieldByName('PAGO').AsFloat <> DM1.cdsGrupos.FieldByName('SALDO').AsFloat )Then
   Begin
      dbgAbono.Canvas.Brush.Color := $00C1D700;
      dbgAbono.DefaultDrawDataCell(Rect, Field, State);
   End;

   If ((Field.DisplayName = 'Cuota') Or (Field.DisplayName = 'Con~Int.')) And (DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) Then
   Begin
      dbgAbono.Canvas.Font.Style := [fsBold];
      dbgAbono.DefaultDrawDataCell(Rect, Field, State);
   End;

   If (Field.DisplayName = 'Orden') Then
   Begin
      dbgAbono.Canvas.FillRect(Rect);
      dbgAbono.DefaultDrawDataCell(Rect, Field, State);
      imgFlecha.Draw(dbgAbono.Canvas, Rect.Left - 2, Rect.Top - 3, Field.Value, True);
   End;

   If DM1.cdsGrupos.FieldByName('PROCESADO').AsString = 'X' Then
   Begin
      dbgAbono.Canvas.Brush.Color := $00DADADA;
      dbgAbono.DefaultDrawDataCell(Rect, Field, State);
   End;

   // Fin SPP_201401_CAJ  - Controles de Caja

End;

Procedure TFNuevoPago.ChkPagCuotasFuturoClick(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   grbExcedente.Visible := False;
   If ChkPagCuotasFuturo.Checked Then
   Begin
      XAFUTURO := 'S';
      rdgMetodoPagoaFuturo.Enabled := True;
      rdgMetodoPagoaFuturo.ItemIndex := 0;
   End
   Else
   Begin
      rdgMetodoPagoaFuturo.Enabled := False;
      rdgMetodoPagoaFuturo.ItemIndex := -1;
      XAFUTURO := 'N';
   End;
End;

Procedure TFNuevoPago.rdgMetodoPagoaFuturoClick(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   edtExcedente.Text := '0.00';
   Chkexceso.Checked := False;
   CDSXPUCHODESCARGO.EmptyDataSet;
   grbExcedente.Visible := False;
End;

Procedure TFNuevoPago.FormActivate(Sender: TObject);
Var
   XSQL: String;
Begin

   ChkPagCuotasFuturoClick(SELF);
   VerificaPrestParalelos(xAsoId);
   vsPorPuchos := False;

   If Dm1.vsCobranza = 'B' Then //Banco
   Begin
      DBLCTipCob.SetFocus;
      DBLCTipCob.DropDown;
      vsRcobid := '';
      vsDetRcobid := '';
      Chkexceso.Checked := True;
      vsPago := 'BAN';
      vsTipCont := 'BOL';
   End;

   If Dm1.vsCobranza = 'P' Then //Planilla
   Begin
      DBLCTipCob.Text := Dm1.cdsQry5.fieldByname('FORPAGID').asstring;
      If (Dm1.cdsQry5.fieldByname('FORPAGID').asstring <> '09') Or
         (Dm1.cdsQry5.fieldByname('FORPAGID').asstring <> '01') Or
         (Dm1.cdsQry5.fieldByname('FORPAGID').asstring <> '22') Then
      Begin
         Xsql := 'Select Forpagoid,Forpagoabr From Cob101 Where Forpagoabr=''' + Dm1.cdsQry5.fieldByname('Forpagabr').asstring + ''' ';
         Dm1.cdsResol.Close;
         Dm1.cdsResol.DataRequest(xsql);
         Dm1.cdsResol.Open;
         DBLCTipCob.Text := Dm1.cdsResol.fieldByname('Forpagoid').asstring;
      End;

      DBLCBanco.Text := Dm1.cdsQry5.fieldByname('BANCOID').asstring;
      DBLCuenta.Text := Dm1.cdsQry5.fieldByname('CCBCOID').asstring;
      EdtDocPag.Text := Dm1.cdsQry5.fieldByname('NROOPE').asstring;
      DtpFecPag.Date := Dm1.cdsQry5.fieldByname('FOPERAC').AsDateTime;
      vsPago := Dm1.cdsQry5.fieldByname('FORPAGABR').asstring;
      vsTipCont := 'PLA';
      vsRcobid := Dm1.cdsQry5.fieldByname('RCOBID').AsString;
      vsDetRcobid := Dm1.cdsQry5.fieldByname('DETRCOBID').AsString;
      edtmonpag.Text := CurrToStr(Dm1.cdsQry5.fieldByname('IMPORTE').AsCurrency);
      Begin
         chkCuoMesVencida.Checked := True;
         chkCuoMesanteriorVencida.Checked := False;
         chkCuoMesVencida.Visible := True;
         chkCuoMesanteriorVencida.Visible := True;
         XSQL := 'select months_between(LAST_DAY(to_date(''' + DateToStr(DtpFecReg.Date) + ''')),LAST_DAY(to_date(''' + DateToStr(DtpFecPag.Date) + '''))) meses from dual ';
         DM1.cdsResol.Close;
         DM1.cdsResol.DataRequest(XSQL);
         DM1.cdsResol.Open;
         If Dm1.cdsResol.FieldByName('Meses').AsInteger = 0 Then xPer := COPY(DateToStr(DtpFecPag.Date), 7, 4) + COPY(DateToStr(DtpFecPag.Date), 4, 2);
         If Dm1.cdsResol.FieldByName('Meses').AsInteger >= 1 Then xPer := COPY(DateToStr(DtpFecReg.Date), 7, 4) + COPY(DateToStr(DtpFecReg.Date), 4, 2);
      End;
      mObsPag.Text := 'Descuento de Planilla - ' + DM1.NombreMes(Dm1.cdsQry5.fieldByname('TRANSMES').asstring) + ' ' + Dm1.cdsQry5.fieldByname('TRANSANO').asstring;
      Btnfiltra.OnClick(self);

   End;

   If Dm1.vsCobranza = 'E' Then //Efectivo
   Begin
      DBLCTipCob.Text := '02';
      DBLCBanco.Text := '';
      DBLCuenta.Text := '';
      EdtDocPag.Text := '';
      DtpFecPag.Date := Dm1.FechaSys;
      vsPago := 'EFE';
      vsTipCont := 'EFE';
      vsRcobid := '';
      vsDetRcobid := '';
      edtmonpag.Text := '0.00';
      If Dm1.vsCobranza = 'E' Then
         xPer := COPY(DateToStr(DtpFecPag.Date), 7, 4)
            + COPY(DateToStr(DtpFecPag.Date), 4, 2);
      chkCuoMesVencida.Checked := False;
      chkCuoMesVencida.Visible := True;
      Chkexceso.Checked := False;
      Chkexceso.Enabled := False;
      Chkexceso.Visible := False;
      grbExcedente.Caption := '';
      mObsPag.Text := 'Pago en Efectivo - (' + DM1.wUsuario + ')';
      rdgMetodoPagoaFuturo.ItemIndex := 1; //RMZ
   End;

End;

Procedure TFNuevoPago.dbgAbonoCalcCellColors(Sender: TObject; Field: TField;
   State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
Begin
   If Highlight Then
   Begin
      If ((Field.DisplayName = 'Crédito') Or
         (Field.DisplayName = 'Cuota') Or
         (Field.DisplayName = 'Fecha~Vencimiento') Or
         (Field.DisplayName = 'Pago')) And
         (DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) Then
         AFont.Color := clBlack;
   End;

   If Field.DisplayName = 'Pago~Acumulado' Then
   Begin
      If Dm1.cdsGrupos.FieldByName('ACUMULADO').AsCurrency =  Dm1.Valores(edtmonpag.Text) Then
      Begin
         ABrush.Color := $00C5FEFD;
         AFont.Color := clRed;
      End;
   End;
End;

Procedure TFNuevoPago.FormCreate(Sender: TObject);
Var
   XSQL, xSQL1, XSQL2: String;
Begin

// Inicio SPP_201401_CAJ  - Controles de caja

 xSQL:='SELECT REF,POS,INTERES,A.ASOID,A.ASOCODMOD,FLECHA,A.ASOAPENOM,A.ASOCODAUX,TIPCREDES,A.CREAMORT, '+
       'A.CREINTERES,A.CREFLAT,AMORTIZACION,A.CREMTOFLAT,A.CREMTO,A.CREDID,CREDITO,CUOTA,A.CREANO,  '+
       'A.CREMES,FVENCIMIENTO,A.TIPCREID,A.FORPAGOID,A.FORPAGOABR,A.CREESTID,A.CREESTADO,A.PERCOB, '+
       'CREFOTORG,SALDO,CINTERES,INTERESCRE310,MODO,ACUMULADO,PAGO,A.MONCOBDESGRAV,A.MONPACDESGRAV, '+
       'XID,PROCESADO,A.CRECAPITAL,A.CREMTOINT,CREMTOFLA,CREMTODESG,A.CREMTOEXC,TIPCREPAR, '+
       'FECVENORI,NUMCUOORI '+
       'FROM COB_POLITICA_CUO_GTT A,CRE302 B WHERE A.ASOID=B.ASOID AND A.CREDID=B.CREDID '+
       'AND A.CUOTA=B.CRECUOTA  AND 1=2 '+
       'ORDER BY REF,POS,CREFOTORG ';

    Dm1.cdsGrupos.Close;
    Dm1.cdsGrupos.DataRequest(Xsql);
    Dm1.cdsGrupos.Open;
    dbgAbono.selected.clear;
    dbgAbono.Selected.Add('XID'#9'2'#9'Id');
    dbgAbono.Selected.Add('CREDITO'#9'7'#9'Crédito');
    dbgAbono.Selected.Add('CUOTA'#9'2'#9'Cuota');
    dbgAbono.Selected.Add('FECVENORI'#9'10'#9'FecVen~Original');
    dbgAbono.Selected.Add('CINTERES'#9'1'#9'Con~Int.');
    dbgAbono.Selected.Add('SALDO'#9'9'#9'Saldo~Cuota');
    dbgAbono.Selected.Add('PAGO'#9'9'#9'Pago');
    dbgAbono.Selected.Add('ACUMULADO'#9'9'#9'Pago~Acumulado');
    dbgAbono.Selected.Add('FLECHA'#9'1'#9'Orden');
    dbgAbono.Selected.Add('MODO'#9'10'#9'Estado de~Pendiente');
    dbgAbono.Selected.Add('TIPCREDES'#9'17'#9'Tipo Crédito');
    dbgAbono.Selected.Add('FVENCIMIENTO'#9'10'#9'FecVen~Actual');
    dbgAbono.Applyselected;
    dbgAbono.DataSource := Dm1.dsGrupos;

// Fin SPP_201401_CAJ  - Controles de caja

   DM1.xArea := Copy(Dm1.CrgArea(DM1.wUsuario), 1, 3);
   DtpFecReg.Date := dm1.FechaSys;

   If Dm1.vsCobranza = 'B' Then //Banco
   Begin
      XSQL1 := 'Select FORPAGOID,FORPAGODES '
         + '  From COB101 '
         + ' Where FORPAGOID in '
         + '       (Select FORPAGOID '
         + '          From COB_ASI_FOR_PAG_USU '
         + '         Where USERID=' + QuotedStr(DM1.wUsuario)
         + '           and ESTADO=''0'') '
         + '   and FORPAGACT=''S'' '
         + '   and  FORPAGOID IN (''03'') '
         + ' Order by FORPAGOID';
      XSQL2 := 'Select BANCOID,BANCONOM '
         + '  from TGE105 '
         + ' where NVL(FLAVIGCOB, ''X'') = ''S'' '
         + ' order by BANCOID';
      xAsoId := Dm1.cdsAso.FieldByName('ASOID').AsString;
      xCredId := '';
      grbDatos.Enabled := True;
      pnlImportePagar.Enabled := True;
   End;

   If Dm1.vsCobranza = 'P' Then //Planilla
   Begin
      XSQL1 := 'Select FORPAGOID,FORPAGODES '
         + '  from COB101 '
         + ' where ((FORPAGOID IN (' + quotedstr(Dm1.cdsQry5.fieldByname('FORPAGID').asstring) + ')) or (FORPAGOABR IN (' + quotedstr(Dm1.cdsQry5.fieldByname('FORPAGABR').asstring) + ')))'
         + '   and FORPAGACT=''S'' '
         + ' order by FORPAGOID';
      XSQL2 := 'Select BANCOID,BANCONOM '
         + '  from TGE105 '
         + ' where BANCOID=' + quotedstr(Dm1.cdsQry5.fieldByname('BANCOID').asstring)
         + '   and NVL(FLAVIGCOB, ''X'') = ''S'' '
         + ' order by BANCOID';
      xSQL := 'Select BANCOID,CCBCOID,CPTOID,LONGITUD '
         + '  from TGE106 '
         + ' where BANCOID=' + quotedstr(Dm1.cdsQry5.fieldByname('BANCOID').asstring)
         + '   and CIAID=''02'' '
         + '   and CCBCOID=' + quotedstr(Dm1.cdsQry5.fieldByname('CCBCOID').asstring)
         + ' order by CCBCOID';
      DM1.cdsCtasBco.Close;
      DM1.cdsCtasBco.DataRequest(xSQL);
      DM1.cdsCtasBco.Open;
      xAsoId := Dm1.cdsQry5.FieldByName('ASOID').AsString;
      xCredId := '';
      grbDatos.Enabled := False;
      pnlImportePagar.Enabled := False;
   End;

   If Dm1.vsCobranza = 'E' Then //Efectivo
   Begin
      XSQL1 := 'Select FORPAGOID,FORPAGODES '
         + '  from COB101 '
         + ' where FORPAGOID IN (''02'') '
         + ' order by FORPAGOID';
      XSQL2 := 'Select BANCOID,BANCONOM '
         + '  from TGE105 '
         + ' where BANCOID='''' '
         + '   and NVL(FLAVIGCOB, ''X'') = ''S'' '
         + ' order by BANCOID';
      xSQL := 'Select BANCOID,CCBCOID,CPTOID,LONGITUD '
         + '  from TGE106 '
         + ' where BANCOID='''' '
         + '   and CIAID=''02'' '
         + '   and CCBCOID='''' '
         + ' order by CCBCOID';
      DM1.cdsCtasBco.Close;
      DM1.cdsCtasBco.DataRequest(xSQL);
      DM1.cdsCtasBco.Open;
      xAsoId := Dm1.cdsAso.FieldByName('ASOID').AsString;
      xCredId := '';
      grbDatos.Enabled := False;
      pnlImportePagar.Enabled := True;
   End;

   If (Length(Trim(XSQL1)) > 0) And (Length(Trim(XSQL2)) > 0) Then
   Begin
      DM1.cdsFormaPago.Close;
      DM1.cdsFormaPago.DataRequest(XSQL1);
      DM1.cdsFormaPago.Open;

      DM1.cdsCBcos.Close;
      DM1.cdsCBcos.DataRequest(XSQL2);
      DM1.cdsCBcos.Open;

      DBLCTipCob.LookupTable := DM1.cdsFormaPago;
      DBLCTipCob.LookupField := 'FORPAGOID';
      If DM1.cdsFormaPago.RecordCount > 0 Then
         DBLCTipCob.Enabled := True
      Else
         DBLCTipCob.Enabled := False;
   End;

End;

Procedure TFNuevoPago.DBLCTipCobChange(Sender: TObject);
Begin
   BtnPuchos.Visible := False;
   EdtDocPag.Text := '';
   If DM1.cdsFormaPago.Locate('FORPAGOID', VarArrayof([DBLCTipCob.text]), []) Then
   Begin
      If (Trim(DBLCTipCob.text) = '06') Or
         (Trim(DBLCTipCob.text) = '31') Then DtpFecPag.OnExit(DtpFecPag);

      If Trim(DBLCTipCob.text) = '03' Then
      Begin
         BtnPuchos.Visible := True;
         DBLCBanco.Enabled := True;
         EdtDesBan.Enabled := True;
         DBLCuenta.Enabled := True;
         EdtPreBco.Enabled := True;
         DBLCBanco.SetFocus;
         DBLCBanco.DropDown;
      End;

      EdtForPago.Text := DM1.cdsFormaPago.fieldbyname('FORPAGODES').AsString;
   End
   Else
   Begin
      If Length(TRIM(DBLCTipCob.Text)) <> 2 Then
      Begin
         Beep;
         EdtForPago.Text := '';
      End;
   End

End;

Procedure TFNuevoPago.DtpFecPagChange(Sender: TObject);
Begin
   If Trim(DBLCTipCob.text) = '03' Then xPer := FormatDateTime('YYYYMM', DtpFecPag.Date);
   Dm1.cdsGrupos.EmptyDataSet;
   grbExcedente.Visible := False;
End;

Procedure TFNuevoPago.DtpFecPagExit(Sender: TObject);
Begin
   If Trim(DBLCTipCob.text) = '03' Then xPer := FormatDateTime('YYYYMM', DtpFecPag.Date);
End;

Procedure TFNuevoPago.BitGrabarClick(Sender: TObject);
Var
   Xsql, vpCredid, vpCrecuota, vpInteres, xRecEfe: String;
   vnNumero: integer;
Begin

//Inicio CAJ_202301_HPC
 DM1.DCOM1.AppServer.SolStartTransaction;
 Try
//Fin CAJ_202301_HPC
 //Consistencia datos para procesar
   If vnMonpag <> dm1.Valores(edtmonpag.Text) Then
   Begin
      ShowMessage('Debe presionar el botón de PROCESO PREVIO');
      Btnfiltra.SetFocus;
      exit;
   End;

   If ((DBLCTipCob.Text = '02') And (Dm1.vsCobranza <> 'E')) Or
      ((DBLCTipCob.Text = '03') And (Dm1.vsCobranza <> 'B')) Then
   Begin
      ShowMessage('Verifique el Tipo de Cobranza NO COINCIDE con la OPERACION A REALIZAR');
      exit;
   End;


   If ( (Dm1.cdsGrupos.RecordCount=0) and  (Dm1.Valores(edtExcedente.Text) = 0) )  Or
      ( (Dm1.cdsGrupos.RecordCount=0) and  ((Dm1.Valores(edtExcedente.Text) > 0) And (Chkexceso.Checked=False)) ) or
      ( (Dm1.cdsGrupos.RecordCount=0) and  ((Dm1.Valores(edtExcedente.Text) > 0) And (Chkexceso.Visible=False)) ) Then
   Begin
      ShowMessage('*** CUIDADO NO SE DESCARGARA A NINGUNA CUOTA, VERIFIQUE ***');
      exit;
   End;

   If DM1.Valores(EdtMonPag.Text) < 0 Then
   Begin
      MessageDlg(' No Se Puede Registrar Montos Negativos ', mtError, [mbOk], 0);
      Exit;
   End;

   If Length(Trim(DBLCTipCob.Text)) = 0 Then
   Begin
      MessageDlg('Debe ingresar la Forma de Pago', mtError, [mbOk], 0);
      DBLCTipCob.SetFocus;
      exit;
   End;

   If DBLCTipCob.Text = '03' Then
   Begin
      If Length(trim(DBLCBanco.Text)) = 0 Then
      Begin
         MessageDlg('Debe ingresar el Banco', mtError, [mbOk], 0);
         DBLCBanco.SetFocus;
         exit;
      End;

      If Length(Trim(DBLCuenta.Text)) = 0 Then
      Begin
         MessageDlg('Debe ingresar la Cuenta Bancaria', mtError, [mbOk], 0);
         DBLCuenta.SetFocus;
         exit;
      End;
   End;

   If (Length(Trim(DtpFecPag.Text)) = 0) And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      MessageDlg('Debe ingresar la Fecha de Pago', mtError, [mbOk], 0);
      DtpFecPag.SetFocus;
      EXIT;
   End;

   If (DtpFecPag.Date > DM1.FechaSys) And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      MessageDlg('La Fecha De Documento No Puede Ser Mayor A La Fecha De Registro', mtError, [mbOk], 0);
      Exit;
   End;

   If (Length(Trim(DtpFecPag.Text)) = 0) And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      MessageDlg('Debe ingresar la Fecha de Pago', mtError, [mbOk], 0);
      DtpFecPag.SetFocus;
      EXIT;
   End;

   If ((Dm1.vsCobranza = 'B') Or (Dm1.vsCobranza = 'P')) And (Length(Trim(EdtDocPag.Text)) = 0) And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      MessageDlg('Debe ingresar Numero de Documento', mtError, [mbOk], 0);
      EdtDocPag.SetFocus;
      EXIT;
   End;

   If dm1.Valores(edtmonpag.Text) = 0 Then
   Begin
      MessageDlg('Debe ingresar Importe a Pagar', mtError, [mbOk], 0);
      edtmonpag.SetFocus;
      EXIT;
   End;

   If Length(trim(mObsPag.Text)) < 10 Then
   Begin
      MessageDlg('Debe ingresar alguna observación ó observación mas detallada', mtError, [mbOk], 0);
      mObsPag.SetFocus;
      EXIT;
   End;

   If (DBLCTipCob.Text = '03') And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      If Length(Trim(ValidaIngresoBancos(xAsoId, Trim(EdtPreBco.Text + EdtDocPag.Text), DtpFecPag.Text))) > 0 Then
      Begin
         MessageDlg(' Esta Operación Ya Fue Registrada Por  :  ' + pChar(ValidaIngresoBancos(xAsoId, Trim(EdtPreBco.Text + EdtDocPag.Text), DtpFecPag.Text)), mtError, [mbOk], 0);
         Exit;
      End;
   End;


   Dm1.cdsGrupos.First;
   Dm1.cdsGrupos.DisableControls;
   vnNumero := 0;

   If DBLCTipCob.Text = '02' Then

   Begin
//Inicio CAJ_202301_HPC
     TRY
        xRecEfe := GnrCEfe;
        EdtDocPag.Text := xRecEfe;
        If Length(Trim(xRecEfe)) = 0 Then
        Begin
           Screen.Cursor := crDefault;
           MessageDlg(' <<<  A T E N C I O N  >>>  NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError, [mbOk], 0);
           DM1.DCOM1.AppServer.SolRollBack;
           Exit;
        End;
     Except
       On E: Exception do
       begin
       DM1.DCOM1.AppServer.SolRollBack;
       showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (0) '+chr(13)+chr(13)+e.Message);
       BitSalirClick(Self);
       exit;
       end;
     End;
//Final CAJ_202301_HPC
   End;

   If CDSXPUCHODESCARGO.RecordCount > 0 Then
   Begin
      CDSXPUCHODESCARGO.Filter := ' TIPO=''CUO'' ';
      CDSXPUCHODESCARGO.Filtered := True;
      CDSXPUCHODESCARGO.First;
      If CDSXPUCHODESCARGO.RecordCount > 0 Then
      Begin
         vpCrecuota := CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsString;
         vnNumero := 1;
         While Not CDSXPUCHODESCARGO.Eof Do
         Begin
            If Dm1.Valores(CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsString) > 0 Then
            Begin
               xSQL := 'BEGIN '
                  + '   SP_COB_PAGO_CUOTA_V2(' + quotedstr(xAsoid) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CREDID').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString) + ','
                  + CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsString + ','
                  + quotedstr(trim(EdtPreBco.Text) + CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsString) + ','
                  + quotedstr(DBLCBanco.Text) + ','
                  + quotedstr(DBLCuenta.Text) + ','
                  + quotedstr(DBLCTipCob.Text) + ','
                  + quotedstr(trim(mObsPag.Text)) + ','
                  + quotedstr(vsTipCont) + ','
                  + quotedstr(vsRcobid) + ','
                  + quotedstr(vsDetRcobid) + ','
                  + 'NULL,'
//Inicio CAJ_202301_HPC
                  + quotedstr(DM1.wUsuario) + ',NULL,NULL,''N''); '
                  + 'END;';
               Try
                 DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               Except
                 On E: Exception do
                 begin
                 DM1.DCOM1.AppServer.SolRollBack;
                 showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (1) '+chr(13)+chr(13)+e.Message);
                 BitSalirClick(Self);
                 exit;
                 end;
               End;
//Final CAJ_202301_HPC
            End;
            CDSXPUCHODESCARGO.Next;
            If vpCrecuota <> CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsString Then
            Begin
               vnNumero := vnNumero + 1;
               vpCrecuota := CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsString;
            End;
         End;
      End;
      CDSXPUCHODESCARGO.Filtered := False;
      BitSalirClick(Self);
   End
   Else
   Begin

      While Not Dm1.cdsGrupos.Eof Do
      Begin
        If (Dm1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) And (Dm1.cdsGrupos.FieldByName('PROCESADO').AsString <> 'X') And (Dm1.cdsGrupos.RecordCount>0) Then
         Begin
            xSQL := 'BEGIN '
               + '   SP_COB_PAGO_CUOTA_V2(' + quotedstr(xAsoid) + ','
               + quotedstr(Dm1.cdsGrupos.FieldByName('CREDID').AsString) + ','
               + quotedstr(Dm1.cdsGrupos.FieldByName('CUOTA').AsString) + ','
               + quotedstr(Dm1.cdsGrupos.FieldByName('CINTERES').AsString) + ','
               + Dm1.cdsGrupos.FieldByName('PAGO').AsString + ','
               + quotedstr(trim(EdtPreBco.Text) + trim(EdtDocPag.Text)) + ','
               + quotedstr(DtpFecPag.Text) + ','
               + quotedstr(DtpFecPag.Text) + ','
               + quotedstr(DBLCBanco.Text) + ','
               + quotedstr(DBLCuenta.Text) + ','
               + quotedstr(DBLCTipCob.Text) + ','
               + quotedstr(trim(mObsPag.Text)) + ','
               + quotedstr(vsTipCont) + ','
               + quotedstr(vsRcobid) + ','
               + quotedstr(vsDetRcobid) + ','
               + 'NULL,'
//Inicio CAJ_202301_HPC
               + quotedstr(DM1.wUsuario) + ',NULL,NULL,''N''); '
               + 'END;';
               Try
                 DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               Except
                 On E: Exception do
                 begin
                 DM1.DCOM1.AppServer.SolRollBack;
                 showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (2) '+chr(13)+chr(13)+e.Message);
                 BitSalirClick(Self);
                 exit;
                 end;
               End;

            Dm1.cdsGrupos.Edit;
            Dm1.cdsGrupos.FieldByName('PROCESADO').AsString := 'X';
            vnNumero := vnNumero + 1
         End;
        Dm1.cdsGrupos.Next;
//Final CAJ_202301_HPC
      End;
   End;
   If (Dm1.Valores(edtExcedente.Text) > 0) And (Chkexceso.Checked) And (CDSXPUCHODESCARGO.RecordCount = 0) Then
   Begin
      If Dm1.cdsGrupos.Locate('XId', VarArrayOf([vnNumero]), []) Then
      Begin
         vpCredid   := Dm1.cdsGrupos.FieldByName('CREDID').AsString;
         vpCrecuota := Dm1.cdsGrupos.FieldByName('CUOTA').AsString;
         vpInteres  := Dm1.cdsGrupos.FieldByName('CINTERES').AsString;
      End
      Else
      Begin
      //Si no encuentra  el exceso debe ir a la ultima cuota cancelada
         XSQL := 'SELECT ASOID,CREDID,CRECUOTA '
            + '  FROM (SELECT ASOID,CREDID,CRECUOTA,CREFPAG,ROWNUM '
            + '          FROM CRE302 '
            + '         WHERE ASOID=''' + xAsoid + ''' AND CREFPAG IS NOT NULL AND CREESTID NOT IN (''19'',''13'',''04'') '
            + '         ORDER BY CREFPAG DESC,CRECUOTA DESC ) '
            + ' WHERE ROWNUM=1';
         DM1.cdsDFam.Close;
         DM1.cdsDFam.DataRequest(XSQL);
         DM1.cdsDFam.Open;
         vpCredid := Dm1.cdsDFam.FieldByname('CREDID').AsString;
         vpCrecuota := Dm1.cdsDFam.FieldByname('CRECUOTA').AsString;
         vpInteres := '';
      End;

      //CONSISTENCIA QUE EXISTA UN REGISTRO PARA DESCARGAR EXCESO
      If Length(Trim(vpCrecuota)) > 0 Then
      Begin
         xSQL := 'BEGIN '
            + '   SP_COB_PAGO_CUOTA_V2('
            + quotedstr(xAsoid) + ','
            + quotedstr(vpCredid) + ','
            + quotedstr(vpCrecuota) + ','
            + quotedstr(vpInteres) + ','
            + CurrToStr(DM1.Valores(edtExcedente.Text)) + ','
            + quotedstr(trim(EdtPreBco.Text) + trim(EdtDocPag.Text)) + ','
            + quotedstr(DtpFecPag.Text) + ','
            + quotedstr(DtpFecPag.Text) + ','
            + quotedstr(DBLCBanco.Text) + ','
            + quotedstr(DBLCuenta.Text) + ','
            + quotedstr(DBLCTipCob.Text) + ','
            + quotedstr(trim(mObsPag.Text)) + ','
            + quotedstr(vsTipCont) + ','
            + quotedstr(vsRcobid) + ','
            + quotedstr(vsDetRcobid) + ','
            + 'NULL,'
//Inicio CAJ_202301_HPC
            + quotedstr(DM1.wUsuario) + ',NULL,NULL,''N''); '
            + 'END;';
            Try
              DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            Except
              On E: Exception do
              begin
              DM1.DCOM1.AppServer.SolRollBack;
              showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (3) '+chr(13)+chr(13)+e.Message);
              BitSalirClick(Self);
              exit;
              end;
            End;
//Final CAJ_202301_HPC
      End;
   End;
   If (Dm1.Valores(edtExcedente.Text) > 0) And (Chkexceso.Checked) And (CDSXPUCHODESCARGO.RecordCount > 0) Then
   Begin
      CDSXPUCHODESCARGO.Filter := ' TIPO=''EXC'' ';
      CDSXPUCHODESCARGO.Filtered := True;
      CDSXPUCHODESCARGO.First;
      If CDSXPUCHODESCARGO.RecordCount > 0 Then
      Begin
         While Not CDSXPUCHODESCARGO.Eof Do
         Begin
            If Dm1.Valores(CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsString) > 0 Then
            Begin
               xSQL := 'BEGIN '
                  + '   SP_COB_PAGO_CUOTA_V2(' + quotedstr(xAsoid) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CREDID').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString) + ','
                  + CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsString + ','
                  + quotedstr(trim(EdtPreBco.Text) + CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsString) + ','
                  + quotedstr(CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsString) + ','
                  + quotedstr(DBLCBanco.Text) + ','
                  + quotedstr(DBLCuenta.Text) + ','
                  + quotedstr(DBLCTipCob.Text) + ','
                  + quotedstr(trim(mObsPag.Text)) + ','
                  + quotedstr(vsTipCont) + ','
                  + quotedstr(vsRcobid) + ','
                  + quotedstr(vsDetRcobid) + ','
                  + 'NULL,'
//Inicio CAJ_202301_HPC
                  + quotedstr(DM1.wUsuario) + ',NULL,NULL,''N''); '
                  + 'END;';
                  Try
                    DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                  Except
                    On E: Exception do
                    begin
                    DM1.DCOM1.AppServer.SolRollBack;
                    showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (4) '+chr(13)+chr(13)+e.Message);
                    BitSalirClick(Self);
                    exit;
                    end;
                  End;
//Final CAJ_202301_HPC
            End;
            CDSXPUCHODESCARGO.Next;
         End;
      End;

   End;
   Dm1.cdsGrupos.First;
   Dm1.cdsGrupos.EnableControls;


 //si es inconsistencia de planilla tengo que anular la inconsistencia luego de descargarlo
   If Dm1.vsCobranza = 'P' Then //Planilla
   Begin

      //VERIFICAR SI LA INCONSISTENCIA SE DESCARGO TOTALMENTE
      xsql := 'Select A.asoid,max(A.importe)importe,A.rcobid,A.detrcobid,sum(nvl(B.cremtocob,0))cremtocob '
         + 'From COB340 A,CRE310 B '
         + 'Where A.asoid=''' + xAsoid + ''' and A.rcobid=''' + vsRcobid + ''' and A.detrcobid=''' + vsDetRcobid + ''' and '
         + '      A.asoid=B.asoid(+) and a.rcobid=b.rcobid(+) and a.detrcobid=b.detrcobid(+) '
         + '  and b.usercobid(+) is null and b.creestid(+) not in (''13'',''04'') '
         + 'Group by A.asoid,A.rcobid,A.detrcobid ';
      Dm1.cdsResol.Close;
      Dm1.cdsResol.DataRequest(xsql);
      Dm1.cdsResol.Open;
      If (Dm1.cdsResol.FieldByName('importe').AsCurrency = Dm1.cdsResol.FieldByName('cremtocob').AsCurrency) Or
         (Dm1.cdsResol.FieldByName('importe').AsCurrency < Dm1.cdsResol.FieldByName('cremtocob').AsCurrency) Then
      Begin
         xSQL := 'Delete Cob340 '
            + 'Where asoid=''' + xAsoid + ''' and rcobid=''' + vsRcobid + ''' and detrcobid=''' + vsDetRcobid + ''' ';
//Inicio CAJ_202301_HPC
         Try
           DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         Except
           On E: Exception do
           begin
           DM1.DCOM1.AppServer.SolRollBack;
           showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (5) '+chr(13)+chr(13)+e.Message);
           BitSalirClick(Self);
           exit;
           end;
          End;
//Final CAJ_202301_HPC
      End
      Else
      Begin
         xSQL := 'Update Cob340 '
            + '   Set importe=' + CurrToStr(Dm1.cdsResol.FieldByName('importe').AsCurrency - Dm1.cdsResol.FieldByName('cremtocob').AsCurrency)
            + ' Where asoid=''' + xAsoid + ''' and rcobid=''' + vsRcobid + ''' and detrcobid=''' + vsDetRcobid + ''' ';
//Inicio CAJ_202301_HPC
         Try
           DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         Except
           On E: Exception do
           begin
           DM1.DCOM1.AppServer.SolRollBack;
           showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (5) '+chr(13)+chr(13)+e.Message);
           BitSalirClick(Self);
           exit;
           end;
          End;
//Final CAJ_202301_HPC
         ShowMessage('EL EXCESOS NO SE HA DESCARGADO EN SU TOTALIDAD, VERIFIQUE');
      End;
//Inicio CAJ_202301_HPC
   End;

 //Se carga nuevamente los datos
   If Dm1.vsCobranza = 'B' Then //Banco
   Begin
      DM1.CrgDatos;
   End;
//Final CAJ_202301_HPC

//Inicio CAJ_202301_HPC
   Try
     DM1.DCOM1.AppServer.SolCommit;
     ShowMessage('Se Aplicó a ' + IntToStr(vnNumero) + ' CUOTAS');
     BitSalirClick(Self);
   Except
     On E: Exception do
     begin
     DM1.DCOM1.AppServer.SolRollBack;
     showmessage('¡Ocurrió un error!, revise la operación e inténtelo nuevamente. (6) '+chr(13)+chr(13)+e.Message);
     BitSalirClick(Self);
     exit;
     end;
   End;
//Final CAJ_202301_HPC

//Inicio CAJ_202301_HPC
 //Imprime recibo de pago en efectivo
   If Dm1.vsCobranza = 'E' Then //Efectivo
   Begin
      ImpReciboEfe(xAsoId, EdtDocPag.Text, DBLCTipCob.Text, 'S');
   End;

Except
 On E: Exception do
  begin
    DM1.DCOM1.AppServer.SolRollBack;
    showmessage('¡Ocurrió un error¡, revise la operación e inténtelo nuevamente. (6) '+chr(13)+chr(13)+e.Message);
    BitSalirClick(Self);
    exit;
  end;
 End;
//Final CAJ_202301_HPC
End;

Procedure TFNuevoPago.DBLCBancoChange(Sender: TObject);
Begin

   EdtDocPag.Text := '';
   If DM1.cdsCBcos.Locate('BANCOID', VarArrayof([DBLCBanco.text]), []) Then
   Begin
      EdtDesBan.Text := DM1.cdsCBcos.fieldbyname('BANCONOM').AsString;
      If Dm1.vsCobranza = 'B' Then
      Begin
         DBLCuenta.SetFocus;
         DBLCuenta.DropDown;
      End;
   End
   Else
   Begin
      If Length(DBLCBanco.Text) <> 2 Then
      Begin
         Beep;
         EdtDesBan.Text := '';
      End;
   End
End;

Procedure TFNuevoPago.EdtDesBanChange(Sender: TObject);
Var
   XSQL: String;
Begin

   If Dm1.vsCobranza = 'B' Then //Banco
   Begin
      If DM1.xOfiDes = '01' Then
         xSQL := 'Select BANCOID,CCBCOID,CPTOID,LONGITUD '
            + '  from TGE106 '
            + ' where BANCOID=' + QuotedStr(Trim(DBLCBanco.Text))
            + '   and CIAID=''02'' AND TMONID=''N'' AND ACTIVO=''S'' '
            + '   and CPTOID IS NOT NULL '
            + ' order By CCBCOID'
      Else
         xSQL := 'Select BANCOID,CCBCOID,CPTOID,LONGITUD '
            + '  from TGE106 '
            + ' where BANCOID=' + QuotedStr(Trim(DBLCBanco.Text))
            + '   and CIAID=''02'' AND TMONID=''N'' AND ACTIVO=''S'' '
            + '   and CPTOID IS NOT NULL AND COBCONS=''1'' '
            + ' order By CCBCOID';
      DM1.cdsCtasBco.Close;
      DM1.cdsCtasBco.DataRequest(xSQL);
      DM1.cdsCtasBco.Open;
      DBLCuenta.LookupTable := Dm1.CdsCtasBco;

      If DM1.cdsCtasBco.RecordCount = 1 Then
      Begin
         DBLCuenta.Text := DM1.cdsCtasBco.fieldbyname('CCBCOID').AsString;
      End
      Else
         If DM1.cdsCtasBco.RecordCount > 1 Then
         Begin
            EdtPreBco.Text := DM1.cdsCtasBco.fieldbyname('CPTOID').AsString;
            DBLCuenta.SetFocus;
            DBLCuenta.DropDown;
         End;
   End;

End;

Procedure TFNuevoPago.edtmonpagKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
End;

Procedure TFNuevoPago.edtmonpagExit(Sender: TObject);
Begin
   If Length(Trim(EdtMonpag.Text)) = 0 Then
   Begin
      EdtMonpag.Text := '0.00';
   End;
   EdtMonpag.Text := FormatFloat('###,###.00', DM1.Valores(EdtMonpag.Text));
   Btnfiltra.SetFocus;
End;

Procedure TFNuevoPago.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   End
End;

Procedure TFNuevoPago.DBLCuentaChange(Sender: TObject);
Begin
   If (Length(Trim(DBLCuenta.Text)) > 0) And (Dm1.vsCobranza = 'B') Then
   Begin
      DtpFecPag.SetFocus;
      DtpFecPag.DropDown;
   End;
End;

Procedure TFNuevoPago.DBLCuentaExit(Sender: TObject);
Begin
   If Dm1.vsCobranza = 'B' Then
   Begin
      DtpFecPag.SetFocus;
      DtpFecPag.DropDown;
   End;
End;

Procedure TFNuevoPago.DBLCBancoExit(Sender: TObject);
Begin
   If Dm1.vsCobranza = 'B' Then
   Begin
      DBLCuenta.SetFocus;
      DBLCuenta.DropDown;
   End;
End;


Procedure TFNuevoPago.BtnfiltraClick(Sender: TObject);
var Xsql,xano,xmes,XCREDID,xMesPagVencido:string;
    xSumPago,xSumSaldo:Currency;
begin
{
psASOID          : CODIGO DE ASOCIADO
psCREDID         : NUMERO DE CREDITO  ESTA EN BLANCO UNO LOS CREDITOS
psMESPAGVENCIDO  : '1' Cuota de los meses de pago como vencida
                   '2' Cuota del mes anterior como Vencida
                   '0' Cuotas de los meses de pago van al final
psMETOPAGO       : '0' De la mas antigua a la mas a futuro
                   '1' De las ma a futuro a la mas antigua, pagos adelantados
pvMonpago        : Importe total a Pagar
XPER             : año y mes de periodo de pago
XPER2            : año y mes del periodo anterior de pago
}


 //Control es necesario ingresar la fecha de pago
 If Length(trim(DtpFecPag.Text))=0 Then
 Begin
   ShowMessage('Debe ingresar la FECHA DE PAGO');
   Exit;
 End;
 // Inicio HPC_201907_CAJ
 If Length(trim(edtmonpag.Text))=0 Then
 Begin
   ShowMessage('Debe ingresar el importe a pagar');
   Exit;
 End;
 // Fin HPC_201907_CAJ

 //Cuando se va ha aplicar a la cuota con pagos parciales (dos a mas recibos)
 If (CDSXPUCHOS.RecordCount>0) and (vsPorPuchos) Then
 Begin
   BtnFiltra2Click(Self);
   Exit;
 End;

 //Si es Banco el Periodo lo toma de la fecha de pago
 If Dm1.vsCobranza = 'B' Then xPer := FormatDateTime('YYYYMM', DtpFecPag.Date);
 vnMonpag:=dm1.Valores(edtmonpag.Text);
 //Se calcula el periodo anterior
 Xano := Copy(xPer,1,4);
 Xmes := Copy(xPer,5,2);
 Xmes := DM1.StrZero(Inttostr(Strtoint(Xmes)-1),2);
 If Xmes='00'then
 Begin
   Xmes := '12';
   Xano := Inttostr(Strtoint(Xano)-1);
 End;
 xPer2:= Xano+xMes;

 //vcuenta es un flag si es 0 el asociado esta al dia y para creditos paralelos puede amortizar a cualquiera de los creditos pendientes
 If (vcuenta=0) and (chkXCre.Checked) Then
    XCREDID:=DM1.cdsGradoI.Fieldbyname('CREDID').Asstring
 Else XCREDID:='';

 //Flag de seleccion de tomar los meses de pago como vencidas
 If chkCuoMesVencida.Checked Then
       xMesPagVencido:='1'
 Else
  If chkCuoMesanteriorVencida.Checked Then
       xMesPagVencido:='2'
  Else xMesPagVencido:='0';

 EdtMonpag.Text       := FormatFloat('###,###.00', DM1.Valores(EdtMonpag.Text));
 edtExcedente.Text    := '0.00';
 grbExcedente.Visible := False ;

 //Politica de descargo segun lo selecionado
 Xsql:='begin sp_cob_politica_amortizacion('''+XASOID+''','''+XCREDID+''','''+xMesPagVencido+''','''+IntToStr(rdgMetodoPagoaFuturo.ItemIndex)+''','+CurrToStr(dm1.Valores(edtmonpag.Text))+','''+xPer+''','''+xPer2+''',NULL); End;';
 DM1.DCOM1.AppServer.EjecutaSQL(Xsql);


// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket

// INICIO HPC_201923_CRE    Grabar Interes en Proceso en Cronograma
 xSQL:='SELECT REF,POS,INTERES,A.ASOID,A.ASOCODMOD,FLECHA,A.ASOAPENOM,A.ASOCODAUX,TIPCREDES,A.CREAMORT, '+
       'A.CREINTERES,A.CREFLAT,AMORTIZACION,A.CREMTOFLAT,A.CREMTO,A.CREDID,CREDITO,CUOTA,A.CREANO,  '+
       'A.CREMES,FVENCIMIENTO,A.TIPCREID,A.FORPAGOID,A.FORPAGOABR,A.CREESTID,A.CREESTADO,A.PERCOB, '+
       'CREFOTORG,SALDO,CINTERES,INTERESCRE310,MODO,ACUMULADO,PAGO,A.MONCOBDESGRAV,A.MONPACDESGRAV, '+
       'XID,PROCESADO,A.CRECAPITAL,A.CREMTOINT,CREMTOFLA,CREMTODESG,A.CREMTOEXC,TIPCREPAR, '+
       'FECVENORI,NUMCUOORI, NVL(B.int_fin_pac_ip,0) int_fin_pac_ip '+
       'FROM COB_POLITICA_CUO_GTT A, CRE302 B WHERE A.ASOID=B.ASOID AND A.CREDID=B.CREDID '+
       'AND A.CUOTA=B.CRECUOTA    '+
       'ORDER BY REF,POS,CREFOTORG ';
// FIN HPC_201923_CRE    Grabar Interes en Proceso en Cronograma

// Fin SPP_201401_CAJ  - Cambio a DBExpress y Socket

 Dm1.cdsGrupos.Close;
 Dm1.cdsGrupos.DataRequest(Xsql);
 Dm1.cdsGrupos.Open;
 dbgAbono.DataSource := Dm1.dsGrupos;

 DM1.cdsGrupos.DisableControls;
 DM1.cdsGrupos.First;
 xSumPago := 0;
 xSumSaldo:= 0;

 While Not DM1.cdsGrupos.Eof Do
 Begin

    //Casos que el es pagos a futuro parciales con interes
// INICIO HPC_201923_CRE    Grabar Interes en Proceso en Cronograma
    //If (DM1.cdsGrupos.FieldByName('CINTERES').AsString = 'N') And (DM1.cdsGrupos.FieldByName('INTERES').AsFloat > 0) Then
    If (DM1.cdsGrupos.FieldByName('CINTERES').AsString = 'N') And (DM1.cdsGrupos.FieldByName('INTERES').AsFloat > DM1.cdsGrupos.FieldByName('int_fin_pac_ip').AsFloat) Then
// FIN  HPC_201923_CRE    Grabar Interes en Proceso en Cronograma
    Begin
       If DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0 Then
       Begin
          MessageDlg('La CUOTA N°' + IntToStr(Dm1.cdsGrupos.FieldByName('CUOTA').AsInteger)
                   + ' debe ser sin INTERÉS, pero tiene un cobro de INTERÉS, CORRIJA antes de APLICAR', mtError, [mbOk], 0);
            Dm1.cdsGrupos.EmptyDataSet;
          grbExcedente.Visible := False;
          DM1.cdsGrupos.EnableControls;
          EXIT;
       End;
    End;

   //Casos que el INTERES NO SE REFLEJA EN EL CRONOGRAMA, PERO ESTA EN EL CRE310
   If (DM1.cdsGrupos.FieldByName('CINTERES').AsString = 'N') then
   Begin
     If DM1.cdsGrupos.FieldByName('INTERES').AsCurrency<>DM1.cdsGrupos.FieldByName('INTERESCRE310').AsCurrency Then
     Begin
        MessageDlg('La CUOTA N°' + IntToStr(DM1.cdsGrupos.FieldByName('CUOTA').AsInteger)
                 + ' debe ser sin INTERÉS, pero tiene un cobro de INTERÉS, el cual NO SE REFLEJA EN EL CRONOGRAMA, CORRIJA antes de APLICAR', mtError, [mbOk], 0);
        Dm1.cdsGrupos.EmptyDataSet;
        grbExcedente.Visible := False;
        DM1.cdsGrupos.EnableControls;
        EXIT;
     End;
   End;

   xSumSaldo := xSumSaldo + DM1.cdsGrupos.FieldByName('SALDO').AsFloat;
   If DM1.cdsGrupos.FieldByName('PAGO').AsFloat > 0 Then
   Begin
     xSumPago := xSumPago + DM1.cdsGrupos.FieldByName('PAGO').AsFloat;
   End;

   Dm1.cdsGrupos.Next;
 End;

 DM1.cdsGrupos.EnableControls;
 DM1.cdsGrupos.First;

 dbgAbono.ColumnByName('SALDO').FooterValue := FloatToStrF(xSumSaldo, ffNumber,10,2);
 dbgAbono.ColumnByName('PAGO').FooterValue  := FloatToStrF(xSumPago, ffNumber,10,2);
 // Inicio HPC_201907_CAJ
 BitGrabar.Enabled:=true;
 If Dm1.Valores(edtmonpag.Text)>=xSumSaldo then
 Begin
   xSQL:='SELECT ASOID FROM CRE302 WHERE ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' AND (TO_CHAR(CREFVEN,''YYYYMM'')<TO_CHAR(SYSDATE,''YYYYMM'') '+
         'OR (CREFVEN<>CREFVENINI)) AND CREESTID IN (''02'',''11'',''27'',''14'') ';
   If DM1.CountReg(xSQL)>0 Then
   Begin
      //MessageDlg('CUOTAS VENCIDAS / DIFERIDAS!! ', mtError, [mbOk], 0);
   End
   else
   begin
      xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
      +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
      +  ' and estado=''2'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
      If DM1.CountReg(xSQL)>0 Then
      Begin
        //MessageDlg('Tiene Solicitud de Documentos vigente y Entregada!! ', mtError, [mbOk], 0);
      End
      else
      begin
        xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
		    +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
		    +  ' and estado=''1'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
        If DM1.CountReg(xSQL)=0 Then
	      Begin
		       MessageDlg('NO PUEDE REALIZAR OPERACIÓN, NO TIENE SOLICITUD DE DOCUMENTACIÓN CREDITICIA VIGENTE!! ', mtError, [mbOk], 0);
		       BitGrabar.Enabled:=false;
	      End
        else
        begin
	         xSQL:='select numficha from DB2ADMIN.CRE_FICHA_SOL_DOC '
			     +' where ASOID='+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+' '
			     +  ' and estado=''1'' and to_date(sysdate)>=fecentrega and to_date(sysdate)<=feccaduca';
	         If DM1.CountReg(xSQL)>0 Then
		       Begin
			       MessageDlg('NO PUEDE REALIZAR OPERACIÓN, DEBE SOLICITAR DOCUMENTO TRAMITADO EN CRÉDITOS', mtError, [mbOk], 0);
			       BitGrabar.Enabled:=false;
		       End
      end;
    end;
   end;
 End;
 // Fin HPC_201907_CAJ
 If dm1.Valores(EdtMonPag.Text) - xSumPago > 0 Then
 Begin
   edtExcedente.Text := FormatFloat('###,###.00', dm1.Valores(EdtMonPag.Text) - xSumPago);
   XSQL:='SELECT ASOID,CREDID,CREESTADO FROM CRE302 WHERE ASOID='''+xAsoid+''' AND CREESTID IN (''19'',''04'',''13'') GROUP BY ASOID,CREDID,CREESTADO ';
   DM1.cdsResol.Close;
   DM1.cdsResol.DataRequest(XSQL);
   DM1.cdsResol.Open;
   If DM1.cdsResol.RecordCount>0 Then  ShowMessage('*** ALERTA ***, PRIMERO VERIFIQUE, EL ASOCIADO TIENE CREDITOS BLOQUEADOS ó ANULADOS ó EXTORNADOS');
   If (Dm1.vsCobranza = 'P') or (Dm1.vsCobranza = 'B') then Chkexceso.Checked := True else  Chkexceso.Checked := False;
   grbExcedente.Visible := True;
 End
 Else
 Begin
   grbExcedente.Visible := False;
   edtExcedente.Text    := '0.00';
 End;

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
 EdtMonCobrado.Caption     := Floattostr(DM1.FTrunc_ORA( xSumPago, 1 ));
 EdtMonCobrado.Caption     := FormatFloat('###,###.00', DM1.Valores(EdtMonCobrado.Caption));

 EdtMonRedon.Caption       := Floattostr(xSumPago-DM1.Valores(EdtMonCobrado.Caption));
 EdtMonRedon.Caption       := FormatFloat('###,##0.00', DM1.Valores(EdtMonRedon.Caption));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

End;

Procedure TFNuevoPago.BitSalirClick(Sender: TObject);
Begin
   close;
   Dm1.cdsRegCob.close;
   Dm1.cdsRegCob.IndexFieldNames := '';
   Dm1.cdsConvenio.Close;
   Dm1.cdsConvenio.IndexFieldNames := '';
End;

Procedure TFNuevoPago.EdtDocPagKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Trim(DBLCTipCob.text) = '03' Then
   Begin
      If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
         Key := #0;
   End;
End;

Procedure TFNuevoPago.EdtDocPagExit(Sender: TObject);
Begin
   If Trim(DBLCTipCob.Text) = '03' Then
   Begin
      If (Length(Trim(EdtDocPag.Text)) <> 0) And
         (Length(Trim(EdtDocPag.Text)) <> DM1.cdsCtasBco.fieldbyname('LONGITUD').AsInteger) Then
      Begin
         MessageDlg('Verifique, Operación tiene un número diferente de Caracteres', mtError, [mbOk], 0);
         EdtDocPag.Text := '';
         EdtDocPag.SetFocus;
      End
   End
   Else
   Begin
      If Length(Trim(EdtDocPag.Text)) > 10 Then
      Begin
         MessageDlg('Verifique, número de Operación tiene más de 10 caracteres', mtError, [mbOk], 0);
         EdtDocPag.SetFocus;
      End;
   End;
End;

Function TFNuevoPago.ValidaIngresoBancos(xAsoId, xCreDocPag,
   xCrefPag: String): String;
Var
   xSQL: String;
Begin
   xSQL := 'Select ASOID,CREFPAG,CREDOCPAG,USUARIO,HREG '
      + '  from CRE310 '
      + ' where ASOID=' + QuotedStr(xAsoId)
      + '   and CREDOCPAG=' + QuotedStr(xCreDocPag)
      + '   and CREFPAG=' + QuotedStr(xCrefPag)
      + '   and CREESTID not in (''04'',''13'') '
      + '   and FORPAGID=''03'' ';
   DM1.cdsConvenio.Close;
   DM1.cdsConvenio.DataRequest(xSQL);
   DM1.cdsConvenio.Open;
   If DM1.cdsConvenio.RecordCount > 0 Then
      Result := DM1.cdsConvenio.FieldByName('USUARIO').AsString
         + '  Fecha y Hora  :  ' + DM1.cdsConvenio.FieldByName('HREG').AsString
   Else
      Result := '';

   DM1.cdsConvenio.Close;
End;

Procedure TFNuevoPago.chkCuoMesVencidaClick(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   CDSXPUCHODESCARGO.EmptyDataSet;
   grbExcedente.Visible := False;
   edtExcedente.Text := '0.00';
   Chkexceso.Checked := False;
   If chkCuoMesanteriorVencida.Checked Then chkCuoMesanteriorVencida.Checked := False;
End;

Function TFNuevoPago.GnrCEfe: String;
Var
   xCorrAct: Integer;
   xCorrEfe, xSQL: String;
Begin
   xSQL := 'Select CREAREA,TIPO,CANCUO,CORREANO '
      + '  from CRE206 '
      + ' where CREAREA=''COB'' AND TIPO=''8'' '
      + '   and CORREANO=' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4))
      + '   and CANCUO is not null';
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

// Inicio SPP_201401_CAJ: Implementación de controles de caja
Procedure TFNuevoPago.ImpReciboEfe(xAsoId, xCreDocPag, xForpagId, xNuevo: String);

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
   mTexto03.Text := '';
   mTexto04.Text := '';

   pplFecPag.Visible := False;
   pplFecPag1.Visible := False;
   pplFecPag2.Visible := False;
   pplFecPag3.Visible := False;
   xImpCopia := 'N';
   If xNuevo = 'S' Then
      xFechaImp := DateToStr(DM1.FechaSys)
   Else
      xFechaImp := DM1.cdsDLabo.FieldByname('CREFPAG').AsString;

   xSQLr := 'Select ASOID,CREDID,CRECUOTA,CREDOCPAG,CREESTID,CREANO,CREMES,CREMTOCOB,USUARIO,HREG '
      + '  from CRE310 '
      + ' where ASOID=' + QuotedStr(Trim(xAsoId))
      + '   and CREDOCPAG=' + QuotedStr(Trim(xCreDocPag))
      + '   and FORPAGID=' + QuotedStr(Trim(xForpagId))
      + '   and CREESTID NOT IN (''04'',''13'') '
      + '   and CREFPAG=' + QuotedStr(xFechaImp)
      + ' order by CREDID,CRECUOTA';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQLr);
   DM1.cdsQry2.Open;
   TNumericField(DM1.cdsQry2.fieldbyname('CREMTOCOB')).DisplayFormat := '###,###.#0';

   If xNuevo = 'N' Then
   Begin
      If DateToStr(DM1.FechaSys) <> DM1.cdsDLabo.FieldByname('CREFPAG').AsString Then
      Begin
         pplFecPag.Visible := True;
         pplFecPag1.Visible := True;
         pplFecPag2.Visible := True;
         pplFecPag3.Visible := True;
         pplFecPag.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
         pplFecPag1.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
         pplFecPag2.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
         pplFecPag3.Caption := 'Fecha de Pago :' + datetostr(DM1.cdsQry2.FieldByname('HREG').AsDateTime);
      End;
   End;

   If DM1.cdsQry2.RecordCount > 0 Then
   Begin
      //Inicio: HPC_201701_CAJ
      //Modificacion Reporte de impresion de pago de credito por cuotas
      xLinTotPag := 38; // 45 pagos por Pagina
      //Fin: HPC_201701_CAJ
      xSQLr := 'Select 1 item, RPAD('' '',1200,'' '') cuotas from dual order by item';
      DM1.cdsQry6.close;
      DM1.cdsQry6.DataRequest(xSQLr);
      DM1.cdsQry6.Open;

      For icc := 1 To 5 Do
         xMeses[icc] := '';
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

         // Inicio HPC_201503_CAJ                 : En la impresión del Recibo se amplia el formato de impresión a 9,999.99
         If xLin < 2 Then
            xMeses[xPag] := xMeses[xPag] + copy(DM1.cdsQry2.FieldByname('CREDID').AsString, 9, 7) + '/' + DM1.StrZero(TRIM(DM1.cdsQry2.FieldByname('CRECUOTA').AsString), 3) + ' ' + DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('CREMES').AsString), 'S') + '.' + DM1.cdsQry2.FieldByname('CREANO').AsString + ' ' + DM1.StrSpace(FormatFloat('##,###.#0', DM1.cdsQry2.FieldByname('CREMTOCOB').AsFloat), 8) + ' |'
         Else
         Begin
            xLin := 0;
            xMeses[xPag] := xMeses[xPag] + copy(DM1.cdsQry2.FieldByname('CREDID').AsString, 9, 7) + '/' + DM1.StrZero(TRIM(DM1.cdsQry2.FieldByname('CRECUOTA').AsString), 3) + ' ' + DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('CREMES').AsString), 'S') + '.' + DM1.cdsQry2.FieldByname('CREANO').AsString + ' ' + DM1.StrSpace(FormatFloat('##,###.#0', DM1.cdsQry2.FieldByname('CREMTOCOB').AsFloat), 8) + #13;
         End;
         // Fin   HPC_201503_CAJ                 : En la impresión del Recibo se amplia el formato de impresión a 9,999.99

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

      Documento03.Caption := Documento01.Caption;
      Documento04.Caption := Documento01.Caption;


// Inicio HPC_201901_CAJ                 : Recibo de Ingresos en formato Laser
      DBMonto01.Caption := 'S/  ' + FormatFloat('###,###.#0', xCremToCob);
// Fin   HPC_201901_CAJ                 : Recibo de Ingresos en formato Laser
      DBMonto02.Caption := DBMonto01.Caption;

      DBMonto03.Caption := DBMonto01.Caption;
      DBMonto04.Caption := DBMonto01.Caption;

      Asoapenom01.Caption := Copy(Trim(DM1.cdsAso.FieldByname('ASOAPENOMDNI').AsString), 1, 40);
      Asoapenom02.Caption := Asoapenom01.Caption;

      Asoapenom03.Caption := Asoapenom01.Caption;
      Asoapenom04.Caption := Asoapenom01.Caption;

      xInt := Int(xCremToCob);
      NumLet01.Caption := '(' + Trim(DM1.xIntToLletras(StrToInt(FloatToStr(xInt)), DM1.Valores(FloatToStr(xCremToCob)))) + ')';
      NumLet02.Caption := NumLet01.Caption;

      NumLet03.Caption := NumLet01.Caption;
      NumLet04.Caption := NumLet01.Caption;

      mTexto01.Lines.Add('CRED./CUO  - MESES - IMPORTE |CRED./CUO  - MESES - IMPORTE');
      mTexto01.Lines.Add('----------------------------------------------------------');
      mTexto02.Lines.Add('CRED./CUO  - MESES - IMPORTE |CRED./CUO  - MESES - IMPORTE');
      mTexto02.Lines.Add('----------------------------------------------------------');

      mTexto03.Lines.Add('CRED./CUO  - MESES - IMPORTE |CRED./CUO  - MESES - IMPORTE');
      mTexto03.Lines.Add('----------------------------------------------------------');
      mTexto04.Lines.Add('CRED./CUO  - MESES - IMPORTE |CRED./CUO  - MESES - IMPORTE');
      mTexto04.Lines.Add('----------------------------------------------------------');


      Fecha01.Caption := 'Fecha de Impresión: ' + FormatDateTime('d "de" mmmm "del" yyyy', now) + ' - ' + TimeToStr(Time);
      Fecha02.Caption := Fecha01.Caption;

      Fecha03.Caption := Fecha01.Caption;
      Fecha04.Caption := Fecha01.Caption;

      Usuario01.Caption := Trim(DM1.CrgDescrip('USERID=' + QuotedStr(DM1.cdsQry2.FieldByname('USUARIO').AsString), 'TGE006', 'USERNOM'));
      Usuario02.Caption := Usuario01.Caption;

      Usuario03.Caption := Usuario01.Caption;
      Usuario04.Caption := Usuario01.Caption;

      ppdbCuotas.DataSource := DM1.dsQry6;
      If DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','TIPIMPCAJ')='M' Then
         Begin
           RpRecCuo.Print;
           RpRecCuo.Cancel;
         End
      Else
         Begin
           RpCuoLaser.Print;
           RpCuoLaser.Cancel;
         End;

      ppdbCuotas.DataSource := Nil;
   End;
   DM1.cdsQry2.Close;
End;
// Fin SPP_201401_CAJ: Implementación de controles de caja

Procedure TFNuevoPago.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
   Dm1.cdsCtasBco.Close;
   Dm1.cdsCtasBco.IndexFieldNames := '';
   Dm1.cdsFormaPago.Close;
   Dm1.cdsFormaPago.IndexFieldNames := '';
   Dm1.cdsCBcos.Close;
   Dm1.cdsCBcos.IndexFieldNames := '';
   Dm1.cdsDFam.Close;
   Dm1.cdsDFam.IndexFieldNames := '';
   Dm1.cdsRegCob.Close;
   Dm1.cdsRegCob.IndexFieldNames := '';
   Dm1.cdsConvenio.Close;
   Dm1.cdsConvenio.IndexFieldNames := '';
   Dm1.cdsQry.Close;
   Dm1.cdsQry.IndexFieldNames := '';
   Dm1.cdsQry2.Close;
   Dm1.cdsQry2.IndexFieldNames := '';
   Dm1.cdsQry6.Close;
   Dm1.cdsQry6.IndexFieldNames := '';
   DM1.cdsResol.Close;
   DM1.cdsResol.IndexFieldNames := '';
   DM1.cdsGrupos.Close;
   DM1.cdsGrupos.IndexFieldNames := '';
End;

Procedure TFNuevoPago.chkCuoMesanteriorVencidaClick(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   CDSXPUCHODESCARGO.EmptyDataSet;
   grbExcedente.Visible := False;
   edtExcedente.Text := '0.00';
   Chkexceso.Checked := False;
   If chkCuoMesVencida.Checked Then chkCuoMesVencida.Checked := False;
End;

Procedure TFNuevoPago.VerificaPrestParalelos(vsAsoid: String);
Var
   XSQL, vPer, vPer2, vAno, vMes: String;
Begin
   dbgCreditos.Selected.clear;
   dbgCreditos.Selected.Add('CREDITO'#9'7'#9'Crédito '#9'F');
   dbgCreditos.Selected.Add('CREFOTORG'#9'10'#9'F.Otorga'#9'F');
   dbgCreditos.Selected.Add('TIPCREDES'#9'27'#9'Tipo Crédito'#9#9);

   DtpFecReg.Date := Dm1.FechaSys;
   vPer := FormatDateTime('YYYYMM', DtpFecReg.Date);
   //Periodo anterior
   vAno := Copy(vPer, 1, 4);
   vMes := Copy(vPer, 5, 2);
   vMes := DM1.StrZero(Inttostr(Strtoint(vMes) - 1), 2);
   If vMes = '00' Then
   Begin
      vMes := '12';
      vAno := Inttostr(Strtoint(vAno) - 1);
   End;
   vPer2 := vAno + vMes;

   XSQL := 'SELECT REF,CREDID,CREDITO,MIN(CREFVEN)CREFVEN,CREFOTORG,SUM(NVL(SALDO,0)) SALDO '
      + 'FROM  '
      + '(SELECT ''1'' REF,A.CREDID,SUBSTR(A.CREDID,9,7) CREDITO,A.CREFVEN,B.CREFOTORG,(NVL(A.CREMTO,0)-NVL(A.CREMTOCOB,0)) SALDO '
      + ' FROM CRE302 A, CRE301 B '
      + ' WHERE A.ASOID = ''' + vsAsoid + ''' AND A.CREESTID in (''14'',''02'',''27'',''11'')  AND A.FORPAGOID = ''01'' '
      + '   AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID    AND B.CREESTID NOT IN (''13'',''04'',''99'') '
      + '   AND A.CREANO || A.CREMES < ''' + vPer2 + ''' '
      + ' UNION ALL '
      + 'SELECT ''2'' REF,A.CREDID,SUBSTR(A.CREDID,9,7) CREDITO,A.CREFVEN,B.CREFOTORG,(NVL(A.CREMTO,0)-NVL(A.CREMTOCOB,0))SALDO '
      + 'FROM CRE302 A, CRE301 B '
      + 'WHERE A.ASOID = ''' + vsAsoid + ''' AND A.CREESTID IN (''14'',''02'',''27'',''11'') AND A.FORPAGOID = ''01'' '
      + ' AND 0 < (SELECT COUNT(1) FROM CRE302 WHERE ASOID = ''' + vsAsoid + '''  AND CREDID = A.CREDID '
      + ' AND CREFVEN <> CREFVENINI AND CREFVENINI IS NOT NULL)    AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID '
      + ' AND B.CREESTID NOT IN (''13'',''04'',''99'')    AND A.CREFVEN <> A.CREFVENINI AND A.CREFVENINI IS NOT NULL '
      + ' AND A.CREANO || A.CREMES > ''' + vPer + ''' '
      + ' UNION ALL '
      + 'SELECT CASE WHEN A.CREESTID<>''14'' THEN ''1'' ELSE ''4'' END REF,A.CREDID,SUBSTR(A.CREDID,9,7) CREDITO,A.CREFVEN,B.CREFOTORG,(NVL(A.CREMTO,0)-NVL(A.CREMTOCOB,0)) SALDO '
      + 'FROM CRE302 A, CRE301 B '
      + 'WHERE A.ASOID = ''' + vsAsoid + ''' AND A.CREESTID in (''14'',''02'',''27'',''11'') AND A.FORPAGOID = ''01'' '
      + ' AND A.CREANO || A.CREMES = ''' + vPer + ''' AND (A.CREFVEN = A.CREFVENINI OR A.CREFVENINI IS NULL) '
      + ' AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID    AND B.CREESTID NOT IN (''13'',''04'',''99'') '
      + ' UNION ALL '
      + 'SELECT CASE WHEN A.CREESTID<>''14'' THEN ''1'' ELSE ''4'' END REF, A.CREDID,SUBSTR(A.CREDID,9,7) CREDITO,A.CREFVEN,B.CREFOTORG,(NVL(A.CREMTO,0)-NVL(A.CREMTOCOB,0)) SALDO  '
      + 'FROM CRE302 A, CRE301 B '
      + 'WHERE A.ASOID = ''' + vsAsoid + ''' AND A.CREESTID in (''14'',''02'',''27'',''11'') AND A.FORPAGOID =''01'' '
      + 'AND A.CREANO || A.CREMES = ''' + vPer2 + '''  AND (A.CREFVEN = A.CREFVENINI OR A.CREFVENINI IS NULL)  '
      + 'AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID AND B.CREESTID NOT IN (''13'',''04'',''99'') '
      + 'ORDER BY REF,CREFOTORG) '
      + 'GROUP BY REF,CREDID,CREDITO,CREFOTORG  ORDER BY REF';
   Dm1.cdsGradoI.Close;
   Dm1.cdsGradoI.DataRequest(XSQL);
   Dm1.cdsGradoI.Open;

   vcuenta := 0;
   While Not Dm1.cdsGradoI.Eof Do
   Begin
      If (Dm1.cdsGradoI.FieldByName('REF').AsString = '1') Or
         (Dm1.cdsGradoI.FieldByName('REF').AsString = '2') Then
      Begin
         vcuenta := vcuenta + 1;
      End;
      Dm1.cdsGradoI.Next;
   End;

   XSQL := 'SELECT '' ''CREDITO,'' ''CREFOTORG,'' ''TIPCREDES FROM DUAL ';
   Dm1.cdsGradoI.Close;
   Dm1.cdsGradoI.DataRequest(XSQL);
   Dm1.cdsGradoI.Open;
   dbgCreditos.Selected.clear;
   dbgCreditos.Selected.Add('CREDITO'#9'7'#9'Crédito '#9'F');
   dbgCreditos.Selected.Add('CREFOTORG'#9'10'#9'F.Otorga'#9'F');
   dbgCreditos.Selected.Add('TIPCREDES'#9'27'#9'Tipo Crédito'#9#9);
   dbgCreditos.DataSource := Dm1.dsGradoI;

   If vcuenta = 0 Then
   Begin
      XSQL := 'SELECT SUBSTR(A.CREDID,9,7) CREDITO,CREDID,CREFOTORG,TIPCREDES ' +
         'FROM CRE301 A WHERE ASOID=''' + vsAsoid + '''  AND CREESTID=''02'' ORDER BY CREFOTORG ASC ';
      Dm1.cdsGradoI.Close;
      Dm1.cdsGradoI.DataRequest(XSQL);
      Dm1.cdsGradoI.Open;
      dbgCreditos.DataSource := Dm1.dsGradoI;
      chkXcre.Enabled := True;
      chkXCre.Checked := True;
      GrbXCre.Enabled := True;
      rdgMetodoPagoaFuturo.ItemIndex := 1;
   End
   Else
   Begin
      chkXcre.Enabled := False;
      chkXCre.Checked := False;
      GrbXCre.Enabled := False;
      rdgMetodoPagoaFuturo.ItemIndex := 0;
   End;
End;


Procedure TFNuevoPago.chkXCreClick(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   CDSXPUCHODESCARGO.EmptyDataSet;
   grbExcedente.Visible := False;
   edtExcedente.Text := '0.00';
   dbgAbono.ColumnByName('SALDO').FooterValue := '0.00';
   dbgAbono.ColumnByName('PAGO').FooterValue := '0.00';
   Chkexceso.Checked := False;
   If chkXCre.Checked Then
      GrbXCre.Enabled := True
   Else
      GrbXCre.Enabled := False;
End;


Procedure TFNuevoPago.dbgCreditosRowChanged(Sender: TObject);
Begin
   Dm1.cdsGrupos.EmptyDataSet;
   grbExcedente.Visible := False;
   edtExcedente.Text := '0.00';
   dbgAbono.ColumnByName('SALDO').FooterValue := '0.00';
   dbgAbono.ColumnByName('PAGO').FooterValue := '0.00';
   Chkexceso.Checked := False;
End;


Function TFNuevoPago.VerificaInteresCre310(vsAsoid, vsCredid: String;
   VsCrecuota: Integer): currency;
Var
   Xsql: String;
Begin
   Xsql := 'Select nvl(Sum(nvl(Creinteres,0)),0) Creinteres From Cre310 ' +
      'Where Asoid=''' + vsAsoid + ''' And Credid=''' + vsCredid + ''' And  Crecuota=' + IntToStr(vsCrecuota) +
      'And Creestid not in (''13'',''04'',''99'') And Numdev is null ';
   Dm1.cdsGradoA.Close;
   Dm1.cdsGradoA.DataRequest(Xsql);
   Dm1.cdsGradoA.Open;
   If Dm1.cdsGradoA.RecordCount > 0 Then
      Result := Dm1.cdsGradoA.FieldByName('Creinteres').AsCurrency
   Else
      Result := 0.00;
End;


Procedure TFNuevoPago.dbgAbonoDblClick(Sender: TObject);
Var
   vssaldo, vstotal: currency;
Begin

   If (DM1.cdsGrupos.FieldByName('PAGO').AsCurrency > 0) And
      (DM1.cdsGrupos.FieldByName('PAGO').AsCurrency <> DM1.cdsGrupos.FieldByName('SALDO').AsCurrency) Then
   Begin
      vssaldo := DM1.cdsGrupos.FieldByName('SALDO').AsCurrency - DM1.cdsGrupos.FieldByName('PAGO').AsCurrency;
      vstotal := Dm1.Valores(edtmonpag.Text) + vssaldo;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
      ShowMessage('PARA CANCELAR ESTA CUOTA LE FALTA S/ ' + FormatCurr('###,###,###.00', vssaldo) + ' Y EL TOTAL SERIA S/ ' + FormatCurr('###,###,###.00', vstotal));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
   End;

   If (DM1.cdsGrupos.FieldByName('PAGO').AsCurrency > 0) And (CDSXPUCHODESCARGO.RecordCount > 0) Then
   Begin
      CDSXPUCHODESCARGO.Filter := 'CREDID=''' + DM1.cdsGrupos.Fieldbyname('CREDID').AsString + ''' AND CRECUOTA=''' + DM1.cdsGrupos.Fieldbyname('CUOTA').AsString + ''' AND TIPO=''CUO'' ';
      CDSXPUCHODESCARGO.Filtered := True;
      pnlDetBoletas.Left := 340;
      pnlDetBoletas.Top := 323;
      pnlDetBoletas.Visible := True;
      ActfootDetBoletas;
   End;

End;


Procedure TFNuevoPago.dbgxPuchoIButtonClick(Sender: TObject);
Begin
   CDSXPUCHOS.Insert;
End;


Procedure TFNuevoPago.edtDocPag2KeyPress(Sender: TObject; Var Key: Char);
Begin
   If Trim(DBLCTipCob.text) = '03' Then
   Begin
      If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
         Key := #0;
   End;
End;


Procedure TFNuevoPago.edtmonpag2KeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
End;


Procedure TFNuevoPago.edtDocPag2Exit(Sender: TObject);
Begin
   If (Length(Trim(EdtDocPag2.Text)) <> 0) And
      (Length(Trim(EdtDocPag2.Text)) <> DM1.cdsCtasBco.fieldbyname('LONGITUD').AsInteger) Then
   Begin
      MessageDlg('Verifique, Operación tiene un número diferente de Caracteres', mtError, [mbOk], 0);
      EdtDocPag2.Text := '';
      EdtDocPag2.SetFocus;
      exit;
   End;
   DtpFecPag2.SetFocus;
   DtpFecPag2.DropDown;
End;


Procedure TFNuevoPago.BtnadicionaClick(Sender: TObject);
Begin
   If Dm1.Valores(edtmonpag2.Text) = 0 Then
   Begin
      ShowMessage('Debe ingresar el importe del documento');
      edtmonpag2.SetFocus;
      Exit
   End;
   CDSXPUCHOS.Insert;
   CDSXPUCHOS.FieldByName('NROOPE').AsString := edtDocPag2.Text;
   CDSXPUCHOS.FieldByName('FOPERAC').AsDateTime := DtpFecPag2.Date;
   CDSXPUCHOS.FieldByName('IMPORTE').AsCurrency := Dm1.Valores(edtmonpag2.Text);
   CDSXPUCHOS.Post;
   ActfootBoletas;
   edtDocPag2.Text := '';
   edtmonpag2.Text := '0.00';
   edtDocPag2.SetFocus;
End;


Procedure TFNuevoPago.edtmonpag2Exit(Sender: TObject);
Begin
   Btnadiciona.SetFocus;
End;


Procedure TFNuevoPago.BtnFiltra2Click(Sender: TObject);
Var
   vntotal: currency;
   xperiodo: String;
Begin

   vsPorPuchos := False;
   If (CDSXPUCHOS.RecordCount = 0) And (Not vsReProcesa) Then
   Begin
      vsReProcesa := False;
      exit;
   End;

   If (CDSXPUCHOS.RecordCount = 0) And (vsReProcesa) Then
   Begin
      Dm1.cdsGrupos.EmptyDataSet;
      CDSXPUCHODESCARGO.EmptyDataSet;
      exit;
   End;

   CDSXPUCHOS.First;
   vntotal := 0.00;
   xperiodo := FormatDateTime('YYYYMM', CDSXPUCHOS.FieldByname('Foperac').AsDateTime);
   While Not CDSXPUCHOS.Eof Do
   Begin
      vntotal := vntotal + CDSXPUCHOS.FieldByname('Importe').AsCurrency;
      DtpFecPag.Date := CDSXPUCHOS.FieldByname('Foperac').AsDateTime;
      If FormatDateTime('YYYYMM', CDSXPUCHOS.FieldByname('Foperac').AsDateTime) <> xperiodo Then
      Begin
         ShowMessage('TODA LA INFORMACION DEBE SER DEL MISMO PERIODO');
         EXIT;
      End;
      CDSXPUCHOS.Next;
   End;

   edtmonpag.Text := CurrToStr(vntotal);
   BtnfiltraClick(Self);
   DistPagos;
   Btnfiltra.SetFocus;
   vsPorPuchos := True;
   pnlxPucho.Visible := False;
   Dm1.cdsGrupos.First;
   edtDocPag2.Text := '';
   edtmonpag2.Text := '0.00';
End;


Procedure TFNuevoPago.BtnPuchosClick(Sender: TObject);
Begin
   vsReProcesa := False;
   pnlxPucho.Left := 150;
   pnlxPucho.Top := 292;
   pnlxPucho.Visible := true;
End;


Procedure TFNuevoPago.dbgxPuchoKeyDown(Sender: TObject; Var Key: Word;
   Shift: TShiftState);
Begin
   If (key = VK_Delete) And (ssCtrl In Shift) Then
   Begin
      CDSXPUCHOS.Delete;
      ActfootBoletas;
      vsReProcesa := True;
   End;
End;


Function TFNuevoPago.DistPagos: String;
Var
   vnAbono, vnComoPago, vnExcedente: Currency;
   vsCredid, XSQL: String;
   vnCrecuota: integer;
Begin
   CDSXPUCHODESCARGO.EmptyDataSet;
   Dm1.cdsGrupos.DisableControls;
   Dm1.cdsGrupos.First;
   CDSXPUCHOS.First;
   vnAbono := Dm1.cdsGrupos.Fieldbyname('PAGO').AsCurrency;
   vnComoPago := CDSXPUCHOS.FieldByName('IMPORTE').AsCurrency;
   vnExcedente := Dm1.Valores(edtExcedente.Text);
   While Not Dm1.cdsGrupos.Eof Do
   Begin
      If ((Dm1.cdsGrupos.FieldByName('PAGO').AsFloat > 0) And (Dm1.cdsGrupos.FieldByName('PROCESADO').AsString <> 'X') And (Dm1.cdsGrupos.RecordCount > 0)) Or (Chkexceso.Checked) Then
      Begin
         While (vnComoPago > 0) Or (Not Dm1.cdsGrupos.eof) Do
         Begin
            If vnAbono >= vnComoPago Then
            Begin
               CDSXPUCHODESCARGO.Insert;
               CDSXPUCHODESCARGO.FieldByName('TIPO').AsString := 'CUO';
               CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString := CDSXPUCHOS.FieldByName('NROOPE').AsString;
               CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsDateTime := CDSXPUCHOS.FieldByName('FOPERAC').AsDateTime;
               CDSXPUCHODESCARGO.FieldByName('CREDID').AsString := Dm1.cdsGrupos.FieldByName('CREDID').AsString;
               CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsInteger := Dm1.cdsGrupos.FieldByName('CUOTA').AsInteger;
               CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString := Dm1.cdsGrupos.FieldByName('CINTERES').AsString;
               vsCredid := Dm1.cdsGrupos.FieldByName('CREDID').AsString;
               vnCrecuota := Dm1.cdsGrupos.FieldByName('CUOTA').AsInteger;
               CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsCurrency := vnComoPago;
               CDSXPUCHODESCARGO.Post;
               vnAbono := vnAbono - vnComoPago;
               vnComoPago := 0;
               CDSXPUCHOS.Next;
               vnComoPago := CDSXPUCHOS.FieldByName('IMPORTE').AsCurrency;
            End
            Else
            Begin
               If vnAbono > 0 Then
               Begin
                  CDSXPUCHODESCARGO.Insert;
                  CDSXPUCHODESCARGO.FieldByName('TIPO').AsString := 'CUO';
                  CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString := CDSXPUCHOS.FieldByName('NROOPE').AsString;
                  CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsDateTime := CDSXPUCHOS.FieldByName('FOPERAC').AsDateTime;
                  CDSXPUCHODESCARGO.FieldByName('CREDID').AsString    := Dm1.cdsGrupos.FieldByName('CREDID').AsString;
                  CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsInteger := Dm1.cdsGrupos.FieldByName('CUOTA').AsInteger;
                  CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString  := Dm1.cdsGrupos.FieldByName('CINTERES').AsString;
                  vsCredid   := Dm1.cdsGrupos.FieldByName('CREDID').AsString;
                  vnCrecuota := Dm1.cdsGrupos.FieldByName('CUOTA').AsInteger;
                  CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsCurrency := vnAbono;
                  CDSXPUCHODESCARGO.Post;
                  vnComoPago := vnComoPago - vnAbono;
                  vnAbono := 0;
               End
               Else
               Begin
                  If Dm1.cdsGrupos.Eof Then
                  Begin
                     If Chkexceso.Checked Then
                     Begin
              //Si es excesos y no tiene cuotas aplicadas lo aplica a la ultima cuota cancelada
                        If Length(trim(vsCredid)) = 0 Then
                        Begin
                           XSQL := 'SELECT ASOID,CREDID,CRECUOTA '
                              + '  FROM (SELECT ASOID,CREDID,CRECUOTA,CREFPAG,ROWNUM '
                              + '        FROM CRE302 '
                              + '       WHERE ASOID=''' + xAsoid + ''' AND CREFPAG IS NOT NULL AND CREESTID NOT IN (''19'',''13'',''04'') '
                              + '       ORDER BY CREFPAG DESC,CRECUOTA DESC ) '
                              + ' WHERE ROWNUM=1';
                           DM1.cdsDFam.Close;
                           DM1.cdsDFam.DataRequest(XSQL);
                           DM1.cdsDFam.Open;
                           vsCredid := Dm1.cdsDFam.FieldByname('Credid').AsString;
                           vnCrecuota := Dm1.cdsDFam.FieldByname('Crecuota').AsInteger;
                        End;

                        If vnExcedente >= vnComoPago Then
                        Begin
                           CDSXPUCHODESCARGO.Insert;
                           CDSXPUCHODESCARGO.FieldByName('TIPO').AsString := 'EXC';
                           CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString := CDSXPUCHOS.FieldByName('NROOPE').AsString;
                           CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsDateTime := CDSXPUCHOS.FieldByName('FOPERAC').AsDateTime;
                           CDSXPUCHODESCARGO.FieldByName('CREDID').AsString := vsCredid;
                           CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsInteger := vnCrecuota;
                           CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsCurrency := vnComoPago;
                           CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString := '';
                           CDSXPUCHODESCARGO.Post;
                           vnExcedente := vnExcedente - vnComoPago;
                           vnComoPago := 0;
                           CDSXPUCHOS.Next;
                           If CDSXPUCHOS.Eof Then Break;
                           vnComoPago := CDSXPUCHOS.FieldByName('IMPORTE').AsCurrency;
                        End
                        Else
                           If vnExcedente > 0 Then
                           Begin
                              CDSXPUCHODESCARGO.Insert;
                              CDSXPUCHODESCARGO.FieldByName('TIPO').AsString := 'EXC';
                              CDSXPUCHODESCARGO.FieldByName('NROOPE').AsString := CDSXPUCHOS.FieldByName('NROOPE').AsString;
                              CDSXPUCHODESCARGO.FieldByName('FOPERAC').AsDateTime := CDSXPUCHOS.FieldByName('FOPERAC').AsDateTime;
                              CDSXPUCHODESCARGO.FieldByName('CREDID').AsString := vsCredid;
                              CDSXPUCHODESCARGO.FieldByName('CRECUOTA').AsInteger := vnCrecuota;
                              CDSXPUCHODESCARGO.FieldByName('IMPORTE').AsCurrency := vnAbono;
                              CDSXPUCHODESCARGO.FieldByName('CINTERES').AsString := '';
                              CDSXPUCHODESCARGO.Post;
                              vnComoPago := vnComoPago - vnExcedente;
                              vnExcedente := 0;
                           End
                           Else
                              Break;
                     End
                     Else
                        Break;
                  End;
                  Dm1.cdsGrupos.Next;
                  vnAbono := Dm1.cdsGrupos.Fieldbyname('PAGO').AsCurrency;
               End;
            End;

         End;
      End;

   End;
   Dm1.cdsGrupos.EnableControls;
End;


Procedure TFNuevoPago.Button1Click(Sender: TObject);
Begin
   If (CDSXPUCHOS.RecordCount > 0) Or (vsReProcesa) Then
   Begin
      BtnFiltra2Click(Self);
   End;
   pnlxPucho.Visible := False;
   edtDocPag2.Text := '';
   edtmonpag2.Text := '0.00';
End;


Procedure TFNuevoPago.Button2Click(Sender: TObject);
Begin
   pnlDetBoletas.Visible := False;
   CDSXPUCHODESCARGO.Filtered := False;
End;


Procedure TFNuevoPago.grbExcedenteDblClick(Sender: TObject);
Begin
   If (Dm1.Valores(edtExcedente.Text) > 0) And (CDSXPUCHODESCARGO.RecordCount > 0) Then
   Begin
      CDSXPUCHODESCARGO.Filter := 'CREDID=''' + Dm1.cdsGrupos.Fieldbyname('CREDID').AsString + ''' AND TIPO=''EXC'' ';
      CDSXPUCHODESCARGO.Filtered := True;
      pnlDetBoletas.Left := 176;
      pnlDetBoletas.Top := 360;
      pnlDetBoletas.Visible := True;
      ActfootDetBoletas;
   End;
End;


Procedure TFNuevoPago.ActfootDetBoletas;
Var
   vnTotal: currency;
Begin
   CDSXPUCHODESCARGO.DisableControls;
   CDSXPUCHODESCARGO.First;
   vnTotal := 0;
   While Not CDSXPUCHODESCARGO.Eof Do
   Begin
      vnTotal := vnTotal + CDSXPUCHODESCARGO.FieldByname('Importe').AsCurrency;
      CDSXPUCHODESCARGO.Next;
   End;
   dbgDetBoletas.ColumnByName('Importe').FooterValue := FormatCurr('###,###.#0', vnTotal);
   CDSXPUCHODESCARGO.EnableControls;
End;


Procedure TFNuevoPago.ActfootBoletas;
Var
   vnTotal: currency;
Begin
   CDSXPUCHOS.DisableControls;
   CDSXPUCHOS.First;
   vnTotal := 0;
   While Not CDSXPUCHOS.Eof Do
   Begin
      vnTotal := vnTotal + CDSXPUCHOS.FieldByname('Importe').AsCurrency;
      CDSXPUCHOS.Next;
   End;
   dbgxPucho.ColumnByName('Importe').FooterValue := FormatCurr('###,###.#0', vnTotal);
   CDSXPUCHOS.EnableControls;
End;

// Inicio SPP_201401_CAJ   : Implementación de controles de caja

procedure TFNuevoPago.dbgAbonoMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

begin
      dbgAbono.ShowHint := False;
      HintWindowClass := THintConFont;
      dbgAbono.ShowHint := False;
      dbgAbono.Hint :='Fecha de vencimiento : '+#13+'Original : '+DM1.cdsGrupos.FieldByName('FECVENORI').AsString+'   '+#13+'Actual   : '+DM1.cdsGrupos.FieldByName('FVENCIMIENTO').AsString+'  ';
      dbgAbono.ShowHint := True;
      Timer1.Enabled := True;
end;

procedure TFNuevoPago.Timer1Timer(Sender: TObject);
begin
   dbgAbono.ShowHint := False;
   Timer1.Enabled := False;
end;

// Fin SPP_201401_CAJ   : Implementación de controles de caja

End.


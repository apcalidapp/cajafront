unit CAJ204;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : v.pas
// Formulario              : FEditaPago
// Fecha de Creación       : 29/10/2021
// Autor                   : Hugo Noriega
// Objetivo                : Actualiza Pago de Compra de Deuda
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// CAJ_202103_HPC : 29/10/2021 - Opción Compra de Deuda
// CAJ_202104_HPC : Opción Compra de Deuda - Contabilidad
// HPC_202202_CAJ : Cambios de agendamiento

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ExtCtrls, Buttons, wwdbdatetimepicker, wwdblook,
  Wwdbdlg, DB, Wwdatsrc, DBClient, wwclient;

type
  TFEditaPago = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    meDoc: TMaskEdit;
    Label2: TLabel;
    meDNI: TMaskEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    meBanco: TMaskEdit;
    meCre: TMaskEdit;
    meMonto: TMaskEdit;
    pnlReg: TPanel;
    BitSalir: TBitBtn;
    Label10: TLabel;
    mObsPag: TMemo;
    rgPago: TRadioGroup;
    pnlPago: TPanel;
    Label16: TLabel;
    EdtMonto: TEdit;
    EdtComprob: TEdit;
    Label6: TLabel;
    Label14: TLabel;
    dtpFecha: TwwDBDateTimePicker;
    BitGrabar: TBitBtn;
    pnlMotivo: TPanel;
    Label8: TLabel;
    dblcMotivo: TwwDBLookupComboDlg;
    edtMotRec: TMaskEdit;
    cdsMotRec: TwwClientDataSet;
    dsMotRec: TwwDataSource;
    Label7: TLabel;
    edtPagoEfe: TEdit;
    Label9: TLabel;
    edtPagoEnt: TEdit;
    Bevel1: TBevel;
    sbRegSaldo: TSpeedButton;
    Label11: TLabel;
    edtDevBov: TEdit;
    cbPorExcepcion: TCheckBox;
    lblMax: TLabel;
    procedure BitSalirClick(Sender: TObject);
    procedure EdtMontoKeyPress(Sender: TObject; var Key: Char);
    procedure rgPagoClick(Sender: TObject);
    procedure BitGrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dblcMotivoExit(Sender: TObject);
    procedure sbRegSaldoClick(Sender: TObject);
    procedure edtPagoEntExit(Sender: TObject);
    procedure cbPorExcepcionClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    xASOID, xASODNI, xASOAPENOM,  xABRENTBAN, xNROCREENT, xMONCOMDEU, xMotivo : String;
    xNumDet, xNumPlan : Integer;
    vn_MonMax : Double;
    vn_ExcBovExc, sEstado : String;
    procedure Motivos;
  end;

var
  FEditaPago: TFEditaPago;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFEditaPago.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFEditaPago.EdtMontoKeyPress(Sender: TObject; var Key: Char);
begin
  If Not (key In [#8, '0'..'9', DecimalSeparator, '+', '-']) Then key := #0;
end;

procedure TFEditaPago.rgPagoClick(Sender: TObject);
var
   xSQL : String;
begin
   cbPorExcepcion.Visible := False;
   cbPorExcepcion.Checked := False;
   if rgPago.ItemIndex=0 then
   begin
      pnlPago.Enabled:=True;
      dtpFecha.Date   := DM1.FechaSys;
      dtpFecha.MaxDate:= DM1.FechaSys;
      dtpFecha.MinDate:= DM1.FechaSys-7;
      pnlMotivo.Enabled:=False;
      dblcMotivo.Text:='';
      edtMotRec.Text:='';
   end
   else
   begin
      pnlPago.Enabled:=False;
      EdtMonto.Text:='0.00';
      edtPagoEnt.Text:='0.00';
      edtPagoEfe.Text:='0.00';
      edtDevBov.Text :='0.00';
      EdtComprob.Text:='';
      dtpFecha.Date := 0;
      pnlMotivo.Enabled:=True;
   end;

end;

procedure TFEditaPago.Motivos;
var
   xSQL : String;
Begin
      dblcMotivo.Selected.Clear;
      dblcMotivo.Selected.Add('MOTNOPAGCOD'#9'4'#9'Código'#9#9);
      dblcMotivo.Selected.Add('MOTNOPAGDES'#9'40'#9'Descripción'#9#9);
      xSQL:='SELECT MOTNOPAGCOD, MOTNOPAGDES FROM DB2ADMIN.CAJ_MOTIVOS_NO_PAGO '
           +' WHERE ACTIVO=''S'' ORDER BY MOTNOPAGCOD';
      cdsMotRec.Close;
      cdsMotRec.DataRequest(xSQL);
      cdsMotRec.Open;
End;

procedure TFEditaPago.BitGrabarClick(Sender: TObject);
var
   xSQL  : String;
   xPago : String;
begin
  IF rgPago.ItemIndex=0 THEN
  BEGIN
      if DM1.Valores(EdtMonto.Text)<=0 then
      begin
         MessageDlg(' Total Pagado debe ser mayor a cero (0)...', mtError, [mbOk], 0);
         Exit;
      end;
      if DM1.Valores(edtPagoEfe.Text)<0 then
      begin
         MessageDlg(' "Excedente entregado al Docente" debe ser mayor o igual a cero (0)...', mtError, [mbOk], 0);
         Exit;
      end;
      if DM1.Valores(edtPagoEnt.Text)<=0 then
      begin
         MessageDlg(' "Pagado a Entidad Finaciera" debe ser mayor a cero (0)...', mtError, [mbOk], 0);
         Exit;
      end;
      if DM1.Valores(EdtMonto.Text)>DM1.Valores(meMonto.Text) then
      begin
         MessageDlg(' Total Pagado no debe ser Mayor a Monto de Deuda...', mtError, [mbOk], 0);
         Exit;
      end;
      if DM1.Valores(edtPagoEfe.Text)>0 then
      begin
          if DM1.Valores(EdtMonto.Text)<DM1.Valores(meMonto.Text) then
          begin
             MessageDlg(' Total Pagado no debe ser menor al Monto de Deuda...', mtError, [mbOk], 0);
             Exit;
          end;
      end;
      if trim(EdtComprob.Text)='' then
      begin
         MessageDlg(' Debe registrar el comprobante...', mtError, [mbOk], 0);
         Exit;
      end;
      if trim(EdtComprob.Text)='' then
      begin
         MessageDlg(' Debe registrar el comprobante...', mtError, [mbOk], 0);
         Exit;
      end;
      If dtpFecha.Date =0 Then
      Begin
          MessageDlg('Debe registrar la Fecha de Pago...', mtError, [mbOk], 0);
          Exit;
      End;
      If dtpFecha.Date > DM1.FechaSys Then
      Begin
          MessageDlg('La Fecha de Pago No Puede Ser Mayor A La Fecha De Registro', mtError, [mbOk], 0);
          Exit;
      End;
  END
  else
  begin
      If Length(Trim(edtMotRec.Text)) = 0 Then
      Begin
         MessageDlg('Debe ingresar el Motivo de No Pago !!!', mtError, [mbOk], 0);
         dblcMotivo.SetFocus;
         Exit;
      End;
  end;

  if trim(mObsPag.Text)='' then
  begin
     MessageDlg(' Debe registrar la Observación...', mtError, [mbOk], 0);
     Exit;
  end;

  If MessageDlg('¿Está Seguro De Grabar?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin

      IF rgPago.ItemIndex=0 THEN xPago:='S' ELSE xPago:='N';
      IF DM1.Valores(edtDevBov.Text) > 0 THEN vn_ExcBovExc:='S' ELSE vn_ExcBovExc:='N';

      xSQL:='Begin '
           + '   DB2ADMIN.SP_CAJ_ACT_DET_COMPRA_DEUDA('
           +        quotedstr(xASOID) + ', '
           +        InttoStr(xNumPlan) + ', '
           +        InttoStr(xNumDet)  + ', '
           +        QuotedStr(xPago) + ', '
           +        FloatToStr(DM1.Valores(EdtMonto.Text)) + ', '
           +        FloatToStr(DM1.Valores(edtPagoEnt.Text)) + ', '
           +        FloatToStr(DM1.Valores(edtPagoEfe.Text)) + ', '
           +        QuotedStr(mObsPag.Text) + ', '
           +        QuotedStr(EdtComprob.Text) + ', '
           +        QuotedStr(DateToStr(dtpFecha.Date)) + ', '
           +        QuotedStr(dblcMotivo.Text) + ', '
           +        quotedstr(DM1.wUsuario) + ', '
           +        quotedstr(vn_ExcBovExc) + ');'
           + '   End;';
      Try
         DM1.DCOM1.APPSERVER.EjecutaSQL(xSQL);
      Except
          On E: Exception do
          Begin
             Screen.Cursor := crDefault;
             MessageDlg('Error al Grabar: '+E.Message, mtError, [mbOk], 0);
             Exit;
          End;
       End;
      {
      xSQL:='update DB2ADMIN.CAJ_PLAN_COM_DEU_DET '
           +  ' SET PAGADO='+QuotedStr(xPago)+', '
           +  '     MONPAG='+FloatToStr(DM1.Valores(EdtMonto.Text))+', '
           +  '     OBSERV='+QuotedStr(mObsPag.Text)+', '
           +  '     NUMCOM='+QuotedStr(EdtComprob.Text)+', '
           +  '     FECCOM='+QuotedStr(DateToStr(dtpFecha.Date))+', '
           +  '     FECREG=SYSDATE, '
           +  '     USUREG='+QuotedStr(DM1.wUsuario)+', '
           +  '     MOTNOPAGCOD='+QuotedStr(dblcMotivo.Text)

           +' WHERE NUMPLAN='+InttoStr(xNumPlan)
           +'  and CODCOMDEUDET='+InttoStr(xNumDet)
           +'  and ASOID='+QuotedStr(xASOID);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSQL);
         DM1.cdsQry.Execute;
       }
         MessageDlg(' REGISTRO GRABADO ', mtInformation, [mbOk], 0);
         Close;
  End;
end;

procedure TFEditaPago.FormActivate(Sender: TObject);
var
    xSQL : String;
begin
    meDoc.Text  :=xASOAPENOM;
    meDNI.Text  :=xASODNI;
    meBanco.Text:=xABRENTBAN;
    meCre.Text  :=xNROCREENT;
    meMonto.Text:=xMONCOMDEU;

    xSQL:='select ROUND(NVL(MAX(VALNUM1),0),2) MONMAX from DB2ADMIN.CRE_TABLA_PARAMETRO '
         +' WHERE CODTAB='+QuotedStr('CAJA')+' AND CODDET='+QuotedStr('MAX_DEV_CD')+' AND CODEST=1';
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSQL);
    DM1.cdsQry.Open;
    vn_MonMax := DM1.cdsQry.FieldByName('MONMAX').AsFloat;

    lblMax.Caption := '( Hasta '+FloatToStrF( vn_MonMax ,ffNumber, 10, 2)+' )';

    if sEstado<>'C' then
    begin
       if rgPago.ItemIndex>0 then
          mObsPag.SetFocus
       else
          rgPago.SetFocus;
    end;
end;

procedure TFEditaPago.dblcMotivoExit(Sender: TObject);
begin
   edtMotRec.Text:=DM1.CrgDescrip('MOTNOPAGCOD='+QuotedStr(dblcMotivo.Text)+' AND ACTIVO=''S'' ', 'db2admin.CAJ_MOTIVOS_NO_PAGO', 'MOTNOPAGDES')
end;

procedure TFEditaPago.sbRegSaldoClick(Sender: TObject);
begin
   edtPagoEfe.Text := FloatToStrF( (StrToFloat(StringReplace(meMonto.Text, ',', '', [rfReplaceAll] ))
                    - StrToFloat(StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] ))),ffNumber, 10, 2);
   EdtMonto.Text:= FloatToStrF( (StrToFloat(StringReplace(edtPagoEfe.Text, ',', '', [rfReplaceAll] ) )
                     +  StrToFloat( StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] ))),ffNumber, 10, 2);
end;

procedure TFEditaPago.edtPagoEntExit(Sender: TObject);
var
   vn_Deuda, vn_Pagado, vn_Saldo : double;
begin
   if edtPagoEnt.Text='' then
      edtPagoEnt.Text:='0.00';

   edtPagoEnt.Text  := FloatToStrF( StrToFloat( StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] ) ), ffNumber, 10, 2);

   vn_Deuda  := StrToFloat(StringReplace(meMonto.Text, ',', '', [rfReplaceAll] ));
   vn_Pagado := StrToFloat(StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] ));
   vn_Saldo  := vn_Deuda - vn_Pagado;

   cbPorExcepcion.Visible := False;
   cbPorExcepcion.Checked := False;
   if vn_Saldo <= vn_MonMax then
   begin
      edtPagoEfe.Text:= FloatToStrF( vn_Saldo, ffNumber, 10, 2 );
      edtDevBov.Text := FloatToStrF( 0, ffNumber, 10, 2);
      cbPorExcepcion.Visible := True;
   end
   else
   begin
      edtDevBov.Text := FloatToStrF( vn_Saldo, ffNumber, 10, 2 );
      edtPagoEfe.Text:= FloatToStrF( 0, ffNumber, 10, 2);
   end;

   EdtMonto.Text:= FloatToStrF( (
                        StrToFloat( StringReplace(edtPagoEfe.Text, ',', '', [rfReplaceAll] ))
                     +  StrToFloat( StringReplace(edtDevBov.Text, ',', '',  [rfReplaceAll] ))
                     +  StrToFloat( StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] )) ) , ffNumber, 10, 2);


end;

procedure TFEditaPago.cbPorExcepcionClick(Sender: TObject);
var
   vn_Deuda, vn_Pagado, vn_Saldo : double;
begin
   vn_Deuda  := StrToFloat(StringReplace(meMonto.Text, ',', '', [rfReplaceAll] ));
   vn_Pagado := StrToFloat(StringReplace(edtPagoEnt.Text, ',', '', [rfReplaceAll] ));
   vn_Saldo  := vn_Deuda - vn_Pagado;

   if cbPorExcepcion.Checked then
   begin
      edtDevBov.Text := FloatToStrF( vn_Saldo, ffNumber, 10, 2 );
      edtPagoEfe.Text:= FloatToStrF( 0, ffNumber, 10, 2);
   end
   else
   begin
      edtPagoEfe.Text := FloatToStrF( vn_Saldo, ffNumber, 10, 2 );
      edtDevBov.Text:= FloatToStrF( 0, ffNumber, 10, 2);
   end;
end;

end.

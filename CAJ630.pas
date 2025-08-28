Unit CAJ630;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ310.pas
// Formulario              : FIngxSobFisico
// Fecha de Creación	      : 30/06/2011
// Autor                   : Área de Desarrollo
// Objetivo                : Ingreso de Sobrantes de Caja
////////////////////////////////////////////////////////////////////////
// Actualizaciones :
// HPC_201117_CAJ  : SAR-2011000538  O.AT:2011000755   26/12/2012     Ingreso de Sobrante Físico
// DPP_201201_CAJ  : Se realiza el pase a producción a partir del pase HPC_201117_CAJ
// HPC_201210_CAJ  : 18/09/2012 : Solo Nivel 3 puede registrar faltante fisico
// DPP_201210_CAJ  : Se realiza el pase a producción a partir del HPC_201210_CAJ
////////////////////////////////////////////////////////////////////////

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, ppBands, ppStrtch, ppMemo, ppCtrls, ppPrnabl,
   ppClass, ppCache, ppComm, ppRelatv, ppProd, ppReport, ComCtrls;

Type
   TFEgrxFaltFisico = Class(TForm)
      Label1: TLabel;
      Label8: TLabel;
      DtpFecAct: TDateTimePicker;
      edtImporte: TEdit;
      Label2: TLabel;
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
      BitGrabar: TBitBtn;
      BitSalir: TBitBtn;
      grbObservacion: TGroupBox;
      mObsPag: TMemo;
      edtDocPag: TEdit;
      Procedure FormShow(Sender: TObject);
      Procedure BitGrabarClick(Sender: TObject);
      Function GnrCorrEfe(): String;
      Procedure FormActivate(Sender: TObject);
      Procedure BitSalirClick(Sender: TObject);
   Private
    { Private declarations }
   Public
    { Public declarations }
   End;

Var
   FEgrxFaltFisico: TFEgrxFaltFisico;

Implementation

Uses CAJDM1, CAJ401c;

{$R *.dfm}

Procedure TFEgrxFaltFisico.FormShow(Sender: TObject);
Var
   xSQL: String;
Begin
   edtImporte.Enabled := True;
   BitGrabar.Enabled := True;
   mObsPag.Text := 'Egreso por Faltante Físico';
End;

Procedure TFEgrxFaltFisico.BitGrabarClick(Sender: TObject);
Var
   xRecEfe, xSQL: String;
Begin

   If DM1.Valores(edtImporte.Text) <= 0 Then
   Begin
      MessageDlg(' No Se Puede Registrar Montos Menores o Iguales a Cero ', mtError, [mbOk], 0);
      Exit;
   End;

   xRecEfe := GnrCorrEfe;
   EdtDocPag.Text := xRecEfe;
   If Length(Trim(xRecEfe)) = 0 Then
   Begin
      Screen.Cursor := crDefault;
      MessageDlg(' <<<  A T E N C I Ó N  >>>   NO SE GENERÓ CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError, [mbOk], 0);
      Exit;
   End;

   // Inicio: DPP_201210_CAJ - Solo Nivel 3 puede registrar faltante fisico
   xSQL := 'insert into CAJ_REG_DEP_REM( TIP_TRAN, USUARIO, FECHA, OFDESID, '
      + 'ITEM, IMPORTE, FECREG, VOUCHER, USUCREA ) '
      + 'Select ''EFF'', ' + QuotedStr(fConcDes.DBLUsuarios.Text) + ', '
      + QuotedStr(fConcDes.dpkFecOpe.Text) + ', ' + QuotedStr(fConcDes.DBLkOfiDes.Text) + ', '
      + 'nvl(max(ITEM),0)+1, '
      + FLOATTOSTR(DM1.Valores(edtImporte.Text)) + ', SYSDATE, ''' + EdtDocPag.Text + ''', '
      + QuotedStr(DM1.wUsuario) + ' '
      + 'from CAJ_REG_DEP_REM '
      + 'WHERE TIP_TRAN=''EFF'' '
      + ' AND USUARIO=' + QuotedStr(fConcDes.DBLUsuarios.Text)
      + ' AND FECHA=' + QuotedStr(fConcDes.dpkFecOpe.Text)
      + ' AND OFDESID=' + QuotedStr(fConcDes.DBLkOfiDes.Text);
   DM1.DCOM1.AppServer.EjecutaSql(xSQL);

   BitGrabar.Enabled := False;
   ShowMessage('Ok');
   Close;
   // Fin: DPP_201210_CAJ - Solo Nivel 3 puede registrar faltante fisico

End;

Function TFEgrxFaltFisico.GnrCorrEfe: String;
Var
   xCorrAct: Integer;
   xCorrEfe, xSQL: String;
Begin
   xSQL := 'select CREAREA,TIPO,CANCUO,CORREANO '
      + '  from CRE206 '
      + ' where CREAREA=''CAJ'' and TIPO=''E'' '
      + '   and CORREANO=' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4))
      + '   and CANCUO is not null';
   DM1.cdsDfam.Close;
   DM1.cdsDfam.DataRequest(xSQL);
   DM1.cdsDfam.Open;

   If DM1.cdsDfam.RecordCount = 1 Then
   Begin
      xCorrAct := StrToInt(DM1.cdsDfam.fieldbyname('CANCUO').AsString) + 1;
      xCorrEfe := Format('%.10d', [xCorrAct]);
      XSQL := 'UPDATE CRE206 SET  CANCUO=''' + xCorrEfe + ''' WHERE ' +
         'CREAREA=''CAJ'' AND TIPO=''E'' AND CORREANO=' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4));
      DM1.DCOM1.AppServer.EjecutaSql(XSQL);
   End
   Else
   Begin
      xCorrAct := 1;
      xCorrEfe := Format('%.10d', [xCorrAct]);
      XSQL := 'INSERT INTO CRE206(CREAREA,CORREANO,TIPO,CANCUO) VALUES(''CAJ'',' + QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)), 7, 4)) + ',''E'',''' + xCorrEfe + ''')';
      DM1.DCOM1.AppServer.EjecutaSql(XSQL);
   End;

   Result := xCorrEfe;
   DM1.cdsDfam.Close;
End;

Procedure TFEgrxFaltFisico.FormActivate(Sender: TObject);
Begin
   BitGrabar.Enabled := True;
End;

Procedure TFEgrxFaltFisico.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

End.


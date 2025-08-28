unit CAJ401d;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401d.pas
// Formulario              : frDesEfe
// Fecha de Creación       :
// Autor                   : Hugo Noriega
// Objetivo                : Reportes de egresos de caja
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :

// HPC_201304_CAJ : Incluye criterios para reporte de egresos de caja en deposito en cuenta.
// SPP_201304_CAJ : Se realiza el pase a producción a partir del documento HPC_201304_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, wwdblook, Buttons, ppBands, ppClass,
  ppCtrls, ppVar, ppPrnabl, ppCache, ppProd, ppReport, ppComm, ppRelatv,
  ppDB, ppDBPipe, ppDBBDE, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls,
  wwdbdatetimepicker, db, ppStrtch, ppSubRpt, DBGrids;

type
  TfRDesEfe = class(TForm)
    gbCtrlOto: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    LblUsuarios: TLabel;
    Label3: TLabel;
    DBLUsuarios: TwwDBLookupCombo;
    DBLkOfiDes: TwwDBLookupCombo;
    ppDBDesEfe: TppBDEPipeline;
    ppRepDesEfe: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLblTitulo: TppLabel;
    ppLblCalif: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine3: TppLine;
    ppLine5: TppLine;
    ppLine4: TppLine;
    ppLine6: TppLine;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText9: TppDBText;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppDBCalc1: TppDBCalc;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppDBText1: TppDBText;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppDBText10: TppDBText;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    rgtipegr: TRadioGroup;
    rgtipaso: TRadioGroup;
    dbgreporte: TwwDBGrid;
    BitSalir: TBitBtn;
    btnprocesar: TBitBtn;
    BitPrint: TBitBtn;
    Panel1: TPanel;
    EdtOfiDes: TEdit;
    DtpFecIni: TwwDBDateTimePicker;
    DtpFecFin: TwwDBDateTimePicker;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppDetailBand2: TppDetailBand;
    ppBDEPAnulados: TppBDEPipeline;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppLabel23: TppLabel;
    ppShape1: TppShape;
    ppLabel24: TppLabel;
    ppShape2: TppShape;
    ppLabel25: TppLabel;
    ppShape3: TppShape;
    ppLabel26: TppLabel;
    ppShape4: TppShape;
    ppLabel27: TppLabel;
    ppShape5: TppShape;
    ppLabel28: TppLabel;
    rgtipdes: TRadioGroup;
    BitExporta: TBitBtn;
    DBGrid: TDBGrid;
    ppRepSDepCta: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppDetailBand3: TppDetailBand;
    ppLabel29: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppDBText16: TppDBText;
    ppShape6: TppShape;
    ppLabel36: TppLabel;
    ppShape7: TppShape;
    ppLabel37: TppLabel;
    ppShape8: TppShape;
    ppLabel38: TppLabel;
    ppShape9: TppShape;
    ppLabel39: TppLabel;
    ppShape10: TppShape;
    ppLabel40: TppLabel;
    ppShape11: TppShape;
    ppLabel41: TppLabel;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLabel42: TppLabel;
    ppDBCalc5: TppDBCalc;
    ppDBText22: TppDBText;
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BitPrintClick(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
    procedure rgtipdesClick(Sender: TObject);
    procedure rgtipegrClick(Sender: TObject);
    procedure rgtipasoClick(Sender: TObject);
    procedure DBLUsuariosChange(Sender: TObject);
    procedure DtpFecFinChange(Sender: TObject);
    procedure DtpFecIniChange(Sender: TObject);
  private
    procedure  limpiarDxs();
    procedure pintarGridPrincipal;


  public
    { Public declarations }
  end;

var
  fRDesEfe: TfRDesEfe;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfRDesEfe.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfRDesEfe.FormActivate(Sender: TObject);
var xSQL:String;
begin
  BitPrint.Enabled:=false;
  BitExporta.Enabled:=false;
  If DM1.cdsReporte.Active = True Then DM1.cdsReporte.Close;
  DtpFecIni.Date := DM1.FechaSys;
  DtpFecFin.Date := DM1.FechaSys;

  // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
  If (((DM1.NivelUsuario(DM1.wUsuario) = 2) And (DM1.xOfiDes='01'))
      or (DM1.NivelUsuario(DM1.wUsuario) = 3))  Then
  Begin
    DBLUsuarios.Enabled := True;
    DM1.cdsOfdes.Close;
    xSQL:='SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
    DM1.cdsOfdes.DataRequest(xSQL);
    DM1.cdsOfdes.Open;
    EdtOfiDes.Enabled := False;
    DBLkOfiDes.Text := DM1.xOfiDes;
    DBLkOfiDes.Enabled := True;
  End
  Else
  Begin
    DM1.cdsOfdes.Close;
    xSQL:='SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M''  AND OFDESID='+QuotedStr(DM1.xOfiDes)+' ORDER BY OFDESID';
    DM1.cdsOfdes.DataRequest(xSQL);
    DM1.cdsOfdes.Open;
    DBLUsuarios.Text:=DM1.wUsuario;
    DBLUsuarios.Enabled := (DM1.NivelUsuario(DM1.wUsuario) > 1);
    EdtOfiDes.Enabled := False;
    DBLkOfiDes.Text := DM1.xOfiDes;
  End;
  DtpFecIni.SetFocus;
  limpiarDxs();
End;

procedure TfRDesEfe.DBLkOfiDesChange(Sender: TObject);
var xSQL:String;
begin
  limpiarDxs();
  If DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]) Then
  Begin
    EdtOfiDes.Text  := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString ;
    DM1.cdsCtasBco.Close;
    // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
    If (DM1.NivelUsuario(DM1.wUsuario) >= 2) Then
      xSQL:='SELECT A.USERID USERID '
           +'  FROM CAJ_NIV_AUT_USU A,TGE006 B '
           +' WHERE A.USERID=B.USERID '
           +'   AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))
           +' ORDER BY USERID'
    else
      xSQL:='SELECT '+QuotedStr(DM1.wUsuario)+' USERID '
           +'  FROM DUAL ';
    DM1.cdsCtasBco.DataRequest(xSQL);
    DM1.cdsCtasBco.Open;
    If DM1.cdsCtasBco.RecordCount = 1 Then
       DBLUsuarios.Text:=DM1.cdsCtasBco.fieldbyname('USERID').AsString;
  End
  Else
  Begin
    if Length(DBLkOfiDes.Text) <> 2 then
    Begin
      Beep;
      EdtOfiDes.Text  :='';
    End;
  End;
  If DM1.NivelUsuario(DM1.wUsuario) < 2 Then
  Begin
    DBLkOfiDes.Enabled := False;
    DBLUsuarios.Text:=DM1.wUsuario;
    DBLUsuarios.Enabled := False;
  End;
end;

PROCEDURE TfRDesEfe.pintarGridPrincipal();
BEGIN
    dbgreporte.Selected.Clear;
    if rgtipdes.ItemIndex=0 then
    begin
      dbgreporte.Selected.Add('CREDEV'#9'35'#9'Descripción'#9#9);
      dbgreporte.Selected.Add('FECPAGO'#9'10'#9'Fecha~de pago'#9#9);
      dbgreporte.Selected.Add('USEID'#9'2'#9'Unidad~gestión'#9#9);
      dbgreporte.Selected.Add('ASOTIPID'#9'2'#9'Tipo~asociado'#9#9);
      dbgreporte.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
      dbgreporte.Selected.Add('ASOAPENOM'#9'42'#9'Apellidos y~nombre(s)'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'D.N.I.'#9#9);
      dbgreporte.Selected.Add('DOCUMENTO'#9'6'#9'Documento'#9#9);
      dbgreporte.Selected.Add('MONTOSOL'#9'10'#9'Monto~desembolsado'#9#9);
      dbgreporte.Selected.Add('HORPAGO'#9'10'#9'Hora~pago'#9#9);
    end
    else
    begin
      dbgreporte.Selected.Add('USEID'#9'3'#9'Ugel'#9#9);
      dbgreporte.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
      dbgreporte.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos~y nombres'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI'#9#9);
      dbgreporte.Selected.Add('MONTO'#9'14'#9'Monto~depositado'#9#9);
      dbgreporte.Selected.Add('DOCDEPCTA'#9'7'#9'Documento~deposito'#9#9);
      dbgreporte.Selected.Add('FLGFSC'#9'4'#9'FSC'#9#9);
    end;
    dbgreporte.ApplySelected;
END;


procedure TfRDesEfe.btnprocesarClick(Sender: TObject);
Var xSql, xSql1, xasotipid: String;
  xmonsol:Double;
begin
  If Trim(DtpFecIni.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha inicial...!', mtError, [mbOk], 0);
    DtpFecIni.SetFocus;
    Exit;
  End;
  If Trim(DtpFecFin.Text) = '' Then
  Begin
    MessageDlg('Ingrese fecha final...!', mtError, [mbOk], 0);
    DtpFecFin.SetFocus;
    Exit;
  End;
  If rgtipegr.ItemIndex = -1 Then
  Begin
    MessageDlg('Ingrese tipo de desembolso...!!', mtError, [mbOk], 0);
    rgtipegr.SetFocus;
    Exit;
  End;
  If rgtipaso.ItemIndex = -1 Then
  Begin
    MessageDlg('!Ingrese tipo de asociado...!', mtError, [mbOk], 0);
    rgtipaso.SetFocus;
    Exit;
  End;

  If rgtipdes.ItemIndex = -1 Then
  Begin
    MessageDlg('!Ingrese tipo de egreso...!', mtError, [mbOk], 0);
    rgtipegr.SetFocus;
    Exit;
  End;

  Screen.Cursor := crHourGlass;
  // procesar

  If rgtipaso.ItemIndex = 0 Then xasotipid := '''DO'',''CE'',''CO'',''AD'''
  Else If rgtipaso.ItemIndex = 1 Then xasotipid := '''DO'''
  Else If rgtipaso.ItemIndex = 2 Then xasotipid := '''CE'''
  Else If rgtipaso.ItemIndex = 3 Then xasotipid := '''CO'''
  Else If rgtipaso.ItemIndex = 4 Then xasotipid := '''AD''';

  // Desembolso efectivo
  If rgtipdes.ItemIndex = 0 Then
  Begin
    If rgtipegr.ItemIndex = 0 Then
    Begin
      xSql := 'SELECT ''DESEMBOLSO DE CREDITOS'' CREDEV, FECPAGO,USEID,ASOTIPID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MONTOSOL,HORPAGO FROM DESEFE'
             +' WHERE FECPAGO BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'')'
             +'   AND USUARIO='+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID  IN ('+xasotipid+') AND ANULADO <> ''S'' '
             +' ORDER BY DOCUMENTO';

      xSql1 := 'SELECT ASOCODMOD, ASOAPENOM, ASODNI, MONTOSOL, MOTANUL FROM DESEFE'
              +' WHERE FECPAGO BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'')'
              +'   AND USUARIO='+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID  IN ('+xasotipid+') AND ANULADO = ''S''';
    End
    Else If rgtipegr.ItemIndex = 1 Then
    Begin
      xSql := 'SELECT ''DESEMBOLSO DE DEVOLUCIONES'' CREDEV, FECPAGO,USEID,ASOTIPID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MONTOSOL,HORPAGO FROM DES_DEV_EFE WHERE FECPAGO BETWEEN'
             +'       To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid +') AND ANULADO <> ''S'' '
             +' UNION ALL'
             +' SELECT ''DESEMBOLSO DE DEVOLUCIONES APORTES'' CREDEV, FECPAGO,USEID,ASOTIPID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MONTOSOL,HORPAGO FROM DES_DEV_APO_EFE'
             +'  WHERE FECPAGO BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'')'
             +'    AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid+') AND NVL(ANULADO,''X'') <> ''S'' '
             +' UNION ALL'
             +' SELECT ''DESEMBOLSO DE DEVOLUCIONES EXCESOS FSC'' CREDEV, FECPAGO,USEID,ASOTIPID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MONTOSOL,HORPAGO FROM COB_DEV_EXC_FSC'
             +'  WHERE FECPAGO BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'')'
             +'    AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid+') AND NVL(ANULADO,''X'') <> ''S'' Order By DOCUMENTO, FECPAGO,HORPAGO';

      xSql1 := 'SELECT ASOCODMOD, ASOAPENOM, ASODNI, MONTOSOL, MOTANUL, FECPAGO, HORPAGO FROM DES_DEV_EFE WHERE FECPAGO BETWEEN'
              +'       To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid +') AND ANULADO = ''S'''
              +' UNION ALL'
              +' SELECT ASOCODMOD, ASOAPENOM, ASODNI, MONTOSOL, MOTANUL, FECPAGO, HORPAGO FROM DES_DEV_APO_EFE'
              +'  WHERE FECPAGO BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'')'
              +'    AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid+') AND NVL(ANULADO,''X'') = ''S'' '
              +' UNION ALL'
              +' SELECT ASOCODMOD, ASOAPENOM, ASODNI, MONTOSOL, MOTANUL, FECPAGO, HORPAGO FROM COB_DEV_EXC_FSC'
              +'  WHERE FECPAGO  BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'')'
              +'    AND  To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') AND USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text))+' AND ASOTIPID IN ('+xasotipid+') AND NVL(ANULADO,''X'') = ''S'' Order By FECPAGO,HORPAGO';


    End
  End
  // Desembolso deposito en cuenta
  Else If rgtipdes.ItemIndex = 1 Then
  Begin

    // Inicio: SPP_201304_CAJ
    If rgtipegr.ItemIndex = 0 Then
    Begin
      xSql := 'SELECT C.USEID, C.ASOCODMOD, C.ASOAPENOMDNI, C.ASODNI, B.MONTO, B.DOCDEPCTA, FLGFSC'
             +'  FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B, APO201 C'
             +' WHERE A.USERID = '+QuotedStr(DBLUsuarios.Text)
             +'   AND A.FECASIG >= '+QuotedStr(DtpFecIni.Text)+' AND A.FECASIG <= '+QuotedStr(DtpFecFin.Text)
             +'   AND A.NROFICIO = B.NROFICIO AND A.ORDPAGO = B.NUMORDPAG AND B.ASOID = C.ASOID'
             +'   AND ASOTIPID IN ('+xasotipid+') AND LENGTH(TRIM(B.CREDID)) = 15'
             +' AND TO_CHAR(B.CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') ';
      xSql1 := '';
    End
    Else If rgtipegr.ItemIndex = 1 Then
    Begin
      xSql := 'SELECT C.USEID, C.ASOCODMOD, C.ASOAPENOMDNI, C.ASODNI, B.MONTO, B.DOCDEPCTA,CASE WHEN FLGFSC=''S'' THEN ''FSC'' ELSE '' '' END FLGFSC '
             +'  FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B, APO201 C WHERE A.USERID = '+QuotedStr(DBLUsuarios.Text)
             +'   AND A.FECASIG >= '+QuotedStr(DtpFecIni.Text)+' AND A.FECASIG <= '+QuotedStr(DtpFecFin.Text)
             +'   AND A.NROFICIO = B.NROFICIO AND A.ORDPAGO = B.NUMORDPAG AND B.ASOID = C.ASOID'
             +'   AND ASOTIPID IN ('+xasotipid+') AND LENGTH(TRIM(B.CREDID)) <> 15'
             +'   AND TO_CHAR(B.CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') ';
      xSql1 := '';
   End;
     // Fin: SPP_201304_CAJ  

  End;

  DM1.cdsReporte.Close;
  DM1.cdsReporte.DataRequest(xSql);
  DM1.cdsReporte.Open;
  If Trim(xSql1) <> '' Then
  Begin
    DM1.cdsReporte1.Close;
    DM1.cdsReporte1.DataRequest(xSql1);
    DM1.cdsReporte1.Open;
  End;

  Screen.Cursor:= crDefault;

  If DM1.cdsReporte.RecordCount = 0 Then
  Begin
    MessageDlg('No existe información para este Usuario, Verifique...!', mtError,[mbOk],0);
    Exit;
  End;

  If rgtipdes.ItemIndex = 0 Then
  Begin
    xmonsol := 0;
    DM1.cdsReporte.First;
    While Not DM1.cdsReporte.Eof Do
    Begin
      xmonsol := xmonsol + DM1.cdsReporte.FieldByName('MONTOSOL').AsFloat;
      DM1.cdsReporte.Next;
    End;
    pintarGridPrincipal();
    TNumericField(DM1.cdsReporte.FieldByName('MONTOSOL')).DisplayFormat := '###,###,##0.00';
    dbgreporte.ColumnByName('MONTOSOL').FooterValue := FloatToStrF(xmonsol, ffNumber, 15, 2);
  End
  Else
  Begin
    xmonsol := 0;
    DM1.cdsReporte.First;
    While Not DM1.cdsReporte.Eof Do
    Begin
      xmonsol := xmonsol + DM1.cdsReporte.FieldByName('MONTO').AsFloat;
      DM1.cdsReporte.Next;
    End;
    pintarGridPrincipal();
    TNumericField(DM1.cdsReporte.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
    dbgreporte.ColumnByName('MONTO').FooterValue := FloatToStrF(xmonsol, ffNumber, 15, 2);
  End;

  BitPrint.Enabled:=(DM1.cdsReporte.RecordCount>0);
  BitExporta.Enabled:=(DM1.cdsReporte.RecordCount>0);

end;

procedure TfRDesEfe.FormKeyPress(Sender: TObject; var Key: Char);
begin
 If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  End;
end;

procedure TfRDesEfe.BitPrintClick(Sender: TObject);
Var xTip_Cli:String;
begin
  If rgtipaso.ItemIndex = 0 Then xTip_Cli:= 'General'
  Else If rgtipaso.ItemIndex = 1 Then xTip_Cli:= 'Activos'
  Else If rgtipaso.ItemIndex = 2 Then xTip_Cli:= 'Cesantes'
  Else If rgtipaso.ItemIndex = 3 Then xTip_Cli:= 'Contratados'
  Else If rgtipaso.ItemIndex = 4 Then xTip_Cli:= 'Administrativos';
  If rgtipdes.ItemIndex = 0 Then
  Begin
    ppLblTitulo.Caption := 'DESEMBOLSO EN EFECTIVO DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date) ;
   ppLblCalif.Caption :='Desembolsado Por : '+Trim(DBLUsuarios.Text)+'-'+DM1.RecuperaDatos('USERTABLE','USERID',Trim(DBLUsuarios.Text),'USERNOM')+'         (Situación : '+xTip_Cli+')';
   ppRepDesEfe.Print;
  End;
  If rgtipdes.ItemIndex = 1 Then
  Begin
    ppLabel34.Caption := ' DESPOSITO EN CUENTA DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date) ;
   ppLabel35.Caption  := ' Desembolsado Por : '+Trim(DBLUsuarios.Text)+'-'+DM1.RecuperaDatos('USERTABLE','USERID',Trim(DBLUsuarios.Text),'USERNOM')+'         (Situación : '+xTip_Cli+')';
   ppRepSDepCta.Print;
  End;

end;

procedure TfRDesEfe.BitExportaClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  DM1.HojaExcel('REPORTE', DM1.dsReporte, DBGrid);
  Screen.Cursor := crDefault;
end;

procedure  TfRDesEfe.limpiarDxs();
VAR xSql:string;
begin
   BitExporta.enabled:=false;
   BitPrint.enabled:=false;
  if rgtipdes.ItemIndex=0 then
    xSql := 'SELECT ''DESEMBOLSO DE CREDITOS'' CREDEV, FECPAGO,USEID,ASOTIPID,ASOCODMOD,ASOAPENOM,ASODNI,DOCUMENTO,MONTOSOL,HORPAGO '
           +'  FROM DESEFE'
           +' WHERE 1=2'
  else
    xSql := 'SELECT C.USEID, C.ASOCODMOD, C.ASOAPENOMDNI, C.ASODNI, B.MONTO, B.DOCDEPCTA'
           +'  FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B, APO201 C'
           +' WHERE 1=2';
  DM1.cdsReporte.Close;
  DM1.cdsReporte.DataRequest(xSql);
  DM1.cdsReporte.Open;
  pintarGridPrincipal();
end;

procedure TfRDesEfe.rgtipdesClick(Sender: TObject);
begin
  limpiarDxs();
end;

procedure TfRDesEfe.rgtipegrClick(Sender: TObject);
begin
  limpiarDxs();
end;

procedure TfRDesEfe.rgtipasoClick(Sender: TObject);
begin
  limpiarDxs();
end;

procedure TfRDesEfe.DBLUsuariosChange(Sender: TObject);
begin
  limpiarDxs();
end;

procedure TfRDesEfe.DtpFecFinChange(Sender: TObject);
begin
  limpiarDxs();
end;

procedure TfRDesEfe.DtpFecIniChange(Sender: TObject);
begin
  limpiarDxs();
end;

end.

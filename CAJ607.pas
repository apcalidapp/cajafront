unit CAJ607;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ607.pas
// Formulario              : fRenDepCta
// Fecha de Creación       : 01/01/2010
// Autor                   : Hugo Noriega
// Objetivo                : Rendición de Depositos en Cuenta
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPC_201301_CAJ  : 07/01/2012 - comparación adicional por cambio de año.
// SPP_201301_CAJ  : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// HPC_201502_CAJ  : Rendición de depósitos en cuenta: Reportes
// CAJ_202301_HPC    : Adicion de Comisión y redondeo en la conciliación
interface
// Inicio HPC_201502_CAJ
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, fcButton, fcImgBtn, fcShapeBtn,
  StdCtrls, Buttons, Db, ExtCtrls, ComCtrls, ppBands, ppClass, ppCtrls,
  ppVar, ppPrnabl, ppCache, ppProd, ppReport, ppDB, ppComm, ppRelatv,
  ppDBPipe;
// Fin HPC_201502_CAJ
type
  TfRenDepCta = class(TForm)
    dtgDetOfi: TwwDBGrid;
    z2bbtnSalir: TfcShapeBtn;
    BitDetalle: TBitBtn;
// Inicio HPC_201502_CAJ
    Panel1: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    DtpFecIni: TDateTimePicker;
    DtpFecFin: TDateTimePicker;
    BitMostrar: TBitBtn;
    Shape1: TShape;
    rdbDetalle: TRadioButton;
    rdbResumen: TRadioButton;
    BitPrint: TBitBtn;
// Fin HPC_201502_CAJ
    rdbSeleccion: TRadioGroup;
// Inicio HPC_201502_CAJ
    lblRegistros: TLabel;
    Shape2: TShape;
    dbResDep: TppDBPipeline;
    dbResDepppField1: TppField;
    dbResDepppField2: TppField;
    dbResDepppField3: TppField;
    dbResDepppField4: TppField;
    dbResDepppField5: TppField;
    dbResDepppField6: TppField;
    dbResDepppField7: TppField;
    dbResDepppField8: TppField;
    rpResDep: TppReport;
    ppHeaderBand10: TppHeaderBand;
    ppLabel109: TppLabel;
    Titulos01: TppLabel;
    ppLabel112: TppLabel;
    ppLabel165: TppLabel;
    ppLabel168: TppLabel;
    ppSystemVariable28: TppSystemVariable;
    ppSystemVariable29: TppSystemVariable;
    ppSystemVariable30: TppSystemVariable;
    ppLabel169: TppLabel;
    ppLabel170: TppLabel;
    ppLabel172: TppLabel;
    Titulos02: TppLabel;
    ppLabel5: TppLabel;
    ppDetailBand10: TppDetailBand;
    ppDBText59: TppDBText;
    ppDBText61: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText57: TppDBText;
    ppDBText5: TppDBText;
    ppFooterBand10: TppFooterBand;
    ppSummaryBand10: TppSummaryBand;
    ppLine2: TppLine;
    ppLine1: TppLine;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppLabel4: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText1: TppDBText;
    ppLabel1: TppLabel;
    ppLabel11: TppLabel;
    ppLabel10: TppLabel;
    ppLabel13: TppLabel;
    ppLabel12: TppLabel;
    ppLabel15: TppLabel;
    ppLabel14: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel16: TppLabel;
    ppLabel20: TppLabel;
    ppLabel8: TppLabel;
    ppLabel2: TppLabel;
    ppLine51: TppLine;
    ppLine3: TppLine;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLabel3: TppLabel;
    dbDetDep: TppDBPipeline;
    rpDetDep: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel6: TppLabel;
    Titulo03: TppLabel;
    ppLabel9: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    Titulo04: TppLabel;
    ppLabel27: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText9: TppDBText;
    ppDBText12: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppLabel28: TppLabel;
    ppLabel35: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppDBText13: TppDBText;
    ppLabel29: TppLabel;
    ppLabel42: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLabel43: TppLabel;
    ppLabel34: TppLabel;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLabel30: TppLabel;
    ppLabel32: TppLabel;
    ppLabel38: TppLabel;
    ppLabel40: TppLabel;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLabel41: TppLabel;
    ppDBText6: TppDBText;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLabel31: TppLabel;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppLabel33: TppLabel;
    ppLine12: TppLine;
    ppLine13: TppLine;
// Fin HPC_201502_CAJ
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure BitDetalleClick(Sender: TObject);
    procedure dtgDetOfiDblClick(Sender: TObject);
    procedure dtgDetOfiDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure FormActivate(Sender: TObject);
    procedure rdbSeleccionClick(Sender: TObject);
// Inicio HPC_201502_CAJ
    procedure BitMostrarClick(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
    procedure DtpFecIniChange(Sender: TObject);
    procedure DtpFecFinChange(Sender: TObject);
// Fin HPC_201502_CAJ
  private
    { Private declarations }
    // Inicio HPC_201502_CAJ
    procedure LimpiaGrid();
    // Fin HPC_201502_CAJ
  public
    { Public declarations }
  end;

var
  fRenDepCta: TfRenDepCta;

implementation

uses CAJDM1, CAJ608, CAJ609;

{$R *.dfm}

procedure TfRenDepCta.z2bbtnSalirClick(Sender: TObject);
begin
    Close;
end;

// Inicio HPC_201502_CAJ
procedure TfRenDepCta.BitDetalleClick(Sender: TObject);
var xSQL:String;
begin

   If dtgDetOfi.DataSource.DataSet.RecordCount=0 Then Exit;
//Inicio CAJ_202301_HPC
   xSQL:='SELECT A.USERID,A.USUASIG,A.FECASIG,A.NROFICIO,A.ORDPAGO,A.DOCDEP,A.OBSDEP,B.FECORDPAG,B.ASOID,B.ASONCTA,B.ASODNI,B.ASOAPENOM,B.MONTO,B.REDONDEO,B.COMISION '+
   'FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
   'WHERE A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND '+
   'A.ORDPAGO=B.NUMORDPAG AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' '+
   'AND B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString);
//Fin CAJ_202301_HPC
   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;
   TNumericField(DM1.cdsHijo.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
   Try
     fDetDepCta := TfDetDepCta.create(self);
     BitDetalle.Enabled:=False;
     z2bbtnSalir.Enabled:=False;
     fDetDepCta.lblNroOficio.Caption:=DM1.cdsPadre.FieldByName('NROFICIO').AsString;
     fDetDepCta.pnlDatos.Enabled:=False;
     fDetDepCta.lblRegistros.Caption:='Registros : '+IntToStr(DM1.cdsHijo.RecordCount);
     fDetDepCta.Showmodal;
   Finally
     fDetDepCta.Free;
   End;
end;
// Fin HPC_201502_CAJ

// Inicio HPC_201502_CAJ
procedure TfRenDepCta.dtgDetOfiDblClick(Sender: TObject);
var xSQL:String;
begin
   If dtgDetOfi.DataSource.DataSet.RecordCount=0 Then Exit;
   Try
     fConDep := TfConDep.create(self);
     BitDetalle.Enabled:=False;
     z2bbtnSalir.Enabled:=False;
     fConDep.lblNroOficio.Caption:=DM1.cdsPadre.FieldByName('NROFICIO').AsString;
     fConDep.lblNroOrdPag.Caption:=DM1.cdsPadre.FieldByName('ORDPAGO').AsString;

     fConDep.edtOrigen.Text:=Trim(DM1.CrgDescrip('NOFID='+QuotedStr(DM1.cdsPadre.FieldByName('NROFICIO').AsString)+' AND '+QuotedStr(Copy(DM1.cdsPadre.FieldByName('FECORDPAG').AsString,7,4)+Copy(DM1.cdsPadre.FieldByName('FECORDPAG').AsString,4,2))+' BETWEEN TO_CHAR(FECINIC,''YYYYMM'') AND TO_CHAR(FECFIN,''YYYYMM'') ','CAJ_TRA_DEP','MODULOID'));

     fConDep.mObsDep.Text:=Trim(DM1.CrgDescrip('USERID='+QuotedStr(DM1.wUsuario)+' AND  NROFICIO='+QuotedStr(DM1.cdsPadre.FieldByName('NROFICIO').AsString)+' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString) ,'CAJ_ASI_DEP_USU','OBSDEP'));
     fConDep.mObsDep.ReadOnly:=True; fConDep.pnlDatos.Enabled:=False;
//Inicio CAJ_202301_HPC
     xSQL:='SELECT A.USERID,A.USUASIG,A.FECASIG,A.NROFICIO,A.ORDPAGO,A.DOCDEP,A.OBSDEP,B.DOCDEPCTA,B.USURES,B.FECORDPAG,B.ASOID,B.ASONCTA,B.ASODNI,B.ASOAPENOM,B.MONTO,'
     +' CASE WHEN ROUND(B.MONTO,1)-B.MONTO > 0 THEN ROUND(B.MONTO,1)-B.MONTO WHEN ROUND(B.MONTO,1)-B.MONTO = 0 THEN 0 WHEN ROUND(B.MONTO,1)-B.MONTO < 0 THEN TRUNC(B.MONTO,1)+.1-B.MONTO END REDONDEO,'
     +'NVL(COMISION,0.00) COMISION '
     +' FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B'
     +' WHERE A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND'
     +' A.ORDPAGO=B.NUMORDPAG AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)
     +' AND B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString);
//Fin CAJ_202301_HPC
     DM1.cdsHijo.Close;
     DM1.cdsHijo.DataRequest(xSQL);
     DM1.cdsHijo.Open;
     TNumericField(DM1.cdsHijo.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
     fConDep.lblRegistros.Caption:='Registros : '+IntToStr(DM1.cdsHijo.RecordCount);
     fConDep.Showmodal;
   Finally
     fConDep.Free;
   End;

end;

procedure TfRenDepCta.dtgDetOfiDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
If Length(Trim(DM1.cdsPadre.FieldByName('DOCDEP').AsString)) > 0  Then
      begin
        dtgDetOfi.Canvas.Font.Color := clTeal;
        dtgDetOfi.DefaultDrawDataCell(rect,Field,State);
      end;
end;

procedure TfRenDepCta.FormActivate(Sender: TObject);
begin
  DtpFecIni.Date:= StrToDate('01/'+Copy(DateToStr(DM1.FechaSys),4,7));
  DtpFecFin.Date:=DM1.FechaSys;
  lblRegistros.Caption:='Registros : '+IntToStr(DM1.cdsPadre.RecordCount);
  If DM1.NivelUsuario(DM1.wUsuario) >= 2 Then
     Begin
         rdbDetalle.Enabled:=True;
         rdbResumen.Enabled:=True;
         BitPrint.Enabled:=True;
     End;
end;

procedure TfRenDepCta.rdbSeleccionClick(Sender: TObject);
var xSQL:String;
begin
LimpiaGrid;
end;

procedure TfRenDepCta.BitMostrarClick(Sender: TObject);
var xSQL,xUser:String;
begin
    If DM1.NivelUsuario(DM1.wUsuario)> 1 Then xUser:=' ' Else xUser:=' AND USERID='+QuotedStr(DM1.wUsuario);
    Case rdbSeleccion.ItemIndex Of
       -1:Begin
             MessageDlg('DEBE SELECCIONAR EL ESTADO DEL DEPÓSITO !!!', mtError, [mbOk], 0);
             Exit;
          End;
        0:Begin
             xSQL:='SELECT NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,COUNT(*) NUMASO,SUM(NVL(MONTO,0)) MONTO,USERID '+
                    'FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,OBSDEP,FECORDPAG,ASOID, '+
                    'ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
                    'WHERE FECASIG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND '+
                    'A.ORDPAGO=B.NUMORDPAG AND A.NROFICIO=B.NROFICIO '+xUser+') WHERE DOCDEP IS NULL '+
                    'GROUP BY NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,USERID ORDER BY FECASIG,NROFICIO ';
          End;
        1:Begin
             xSQL:='SELECT NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,COUNT(*) NUMASO,SUM(NVL(MONTO,0)) MONTO,USERID '+
                    'FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,OBSDEP,FECORDPAG,ASOID, '+
                    'ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
                    'WHERE FECASIG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND '+
                    'A.ORDPAGO=B.NUMORDPAG AND A.NROFICIO=B.NROFICIO '+xUser+') WHERE DOCDEP IS NOT NULL '+
                    'GROUP BY NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,USERID ORDER BY FECASIG,NROFICIO ';
          End;
        2:Begin
             xSQL:='SELECT NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,COUNT(*) NUMASO,SUM(NVL(MONTO,0)) MONTO,USERID '+
                    'FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,OBSDEP,FECORDPAG,ASOID, '+
                    'ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
                    'WHERE FECASIG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND '+
                    'A.ORDPAGO=B.NUMORDPAG AND A.NROFICIO=B.NROFICIO '+xUser+')  '+
                    'GROUP BY NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,USERID ORDER BY FECASIG,NROFICIO ';
          End;
    End;
    DM1.cdsPadre.Close;
    DM1.cdsPadre.DataRequest(xSQL);
    DM1.cdsPadre.Open;
    lblRegistros.Caption:='Registros : '+IntToStr(DM1.cdsPadre.RecordCount);
    TNumericField(DM1.cdsPadre.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsPadre.fieldbyname('NUMASO')).DisplayFormat:='###,##0';

end;
// Fin HPC_201502_CAJ

// Inicio HPC_201502_CAJ
procedure TfRenDepCta.BitPrintClick(Sender: TObject);
var xSQL:String;
begin
   If dtgDetOfi.DataSource.DataSet.RecordCount=0 Then Exit;
   If rdbResumen.Checked Then
   Begin
      Titulos02.Caption:='Del '+DateToStr(DtpFecIni.Date)+' al '+DateToStr(DtpFecFin.Date);
      rpResDep.Print;
      rpResDep.Stop;
   End;
   If rdbDetalle.Checked Then
   Begin
      xSQL:='SELECT A.USERID,A.USUASIG,A.FECASIG,A.NROFICIO,A.ORDPAGO,A.DOCDEP,A.OBSDEP, '+
            'B.FECORDPAG,B.ASOID,B.ASONCTA,B.ASODNI,B.ASOAPENOM,B.MONTO '+
            'FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B WHERE '+
            'FECASIG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' '+
            'AND A.NROFICIO=B.NROFICIO AND A.ORDPAGO=B.NUMORDPAG '+
            'ORDER BY A.FECASIG,A.NROFICIO ';
      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(xSQL);
      DM1.cdsQry6.Open;
      If DM1.cdsQry6.RecordCount > 0 Then
         Begin
            Titulo04.Caption:='Del '+DateToStr(DtpFecIni.Date)+' al '+DateToStr(DtpFecFin.Date);
            rpDetDep.Print;
            rpDetDep.Stop;
         End;
   End;
end;
// Fin HPC_201502_CAJ

// Inicio HPC_201502_CAJ
procedure TfRenDepCta.LimpiaGrid;
var xSQL:String;
begin
    xSQL:='SELECT NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,COUNT(*) NUMASO,SUM(NVL(MONTO,0)) MONTO,USERID '
         +'FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,DOCDEPCTA,OBSDEP,FECORDPAG,ASOID, '
         +'             ASONCTA,ASODNI,ASOAPENOM,MONTO,FLGFSC '
         +'      FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '
         +'      WHERE USERID=''XXXXXXX'' AND A.ORDPAGO=B.NUMORDPAG '
         +'        AND FECASIG IS NULL '
         +'      )'
         +'GROUP BY NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,USERID ORDER BY FECASIG,ORDPAGO ';
    DM1.cdsPadre.Close;
    DM1.cdsPadre.DataRequest(xSQL);
    DM1.cdsPadre.Open;
    TNumericField(DM1.cdsPadre.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsPadre.fieldbyname('NUMASO')).DisplayFormat:='###,##0';
end;

procedure TfRenDepCta.DtpFecIniChange(Sender: TObject);
begin
LimpiaGrid;
end;

procedure TfRenDepCta.DtpFecFinChange(Sender: TObject);
begin
LimpiaGrid;
end;
// Fin HPC_201502_CAJ
end.

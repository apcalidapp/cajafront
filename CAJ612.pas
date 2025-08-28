unit CAJ612;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ610.pas
// Formulario              : FDepProsegur
// Fecha de Creación       : 30/06/2011
// Autor                   : Hugo Noriega
// Objetivo                : Movimientos de Caja
////////////////////////////////////////////////////////////////////////
// Actualizaciones:
// HPP_200909_CAJ por JDCRUZ
//    Memorándum 042-2009-DM-CB - SAR2009-0793 - DAD-JD-2009-0153
//    Reporte Excel de operaciones efectivo por dia y Origen.
// HPP_200912_CAJ POR JDCRUZ
// HPC_2011_001_CAJ
//   ADICIONA A LA CONSULTA LOS DATOS DE PAGOS POR DEVOLUCION AL FSC
// HPP_201108_CAJ
// HPP_201111_CAJ
// HPP_201117_CAJ	28/12/2011  -  Agregar Depositos en Boveda, Faltante y Sobrantes
// DPP_201201_CAJ   : Se realiza el pase a producción a partir del pase HPC_201117_CAJ
// HPC_201209_CAJ   : 1. Anadir en Reporte de Resumen : Sobrante Fisico y Faltante fisico
//                    2. En Reporte de Detalle : Modificar Columnas al Exportar a Excel
// DPP_201209_CAJ   : El pase se realiza a partir del pase HPC_201209_CAJ
// HPC_201704_CAJ    : Modificar opción movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
//                     Modificar opción informes de movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
// HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
// HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, Buttons, ExtCtrls,
  ComCtrls, wwdblook, ppDB, ppDBPipe, ppBands, ppClass, ppCtrls, ppVar,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, Grids, DBGrids,
  Wwdbigrd, Wwdbgrid,
  db, ppParameter, ppEndUsr; // DPP_201209_CAJ

type
  TfImpMovCja = class(TForm)
    BitImprimir: TBitBtn;
    z2bbtnSalir: TfcShapeBtn;
    Panel1: TPanel;
    rdbDetalle: TRadioButton;
    rdbResumen: TRadioButton;
    DtpFecIni: TDateTimePicker;
    DtpFecFin: TDateTimePicker;
    Label2: TLabel;
    Label1: TLabel;
    DBLkOfiDes: TwwDBLookupCombo;
    lblTit: TLabel;
    pnlOfiDes: TPanel;
    EdtOfiDes: TEdit;
    Detalles: TppReport;
    ppHeaderBand13: TppHeaderBand;
    ppShape16: TppShape;
    ppLabel237: TppLabel;
    ppLabel238: TppLabel;
    ppLabel239: TppLabel;
    xTit01: TppLabel;
    ppLabel262: TppLabel;
    ppLabel240: TppLabel;
    ppLabel241: TppLabel;
    ppLabel242: TppLabel;
    ppSystemVariable37: TppSystemVariable;
    ppSystemVariable38: TppSystemVariable;
    ppSystemVariable39: TppSystemVariable;
    ppLabel243: TppLabel;
    ppLabel244: TppLabel;
    ppLabel245: TppLabel;
    ppDetailBand13: TppDetailBand;
    ppShape19: TppShape;
    ppShape18: TppShape;
    ppDBText87: TppDBText;
    ppDBText88: TppDBText;
    ppDBText91: TppDBText;
    ppDBText92: TppDBText;
    ppDBText93: TppDBText;
    ppDBText94: TppDBText;
    ppDBText95: TppDBText;
    ppDBText96: TppDBText;
    ppDBText97: TppDBText;
    ppDBText99: TppDBText;
    ppDBText100: TppDBText;
    ppLabel250: TppLabel;
    ppLabel249: TppLabel;
    ppLabel248: TppLabel;
    ppLabel247: TppLabel;
    ppLabel252: TppLabel;
    ppLabel251: TppLabel;
    ppLabel257: TppLabel;
    ppLabel264: TppLabel;
    ppLabel265: TppLabel;
    ppLabel266: TppLabel;
    ppLabel267: TppLabel;
    ppLabel268: TppLabel;
    ppLabel269: TppLabel;
    ppFooterBand13: TppFooterBand;
    ppSummaryBand13: TppSummaryBand;
    ppShape21: TppShape;
    ppShape20: TppShape;
    ppLabel263: TppLabel;
    ppDBCalc51: TppDBCalc;
    ppDBCalc55: TppDBCalc;
    ppDBCalc61: TppDBCalc;
    ppDBCalc63: TppDBCalc;
    ppDBCalc67: TppDBCalc;
    ppDBCalc68: TppDBCalc;
    ppDBCalc69: TppDBCalc;
    ppDBCalc70: TppDBCalc;
    ppDBCalc72: TppDBCalc;
    ppDBCalc80: TppDBCalc;
    ppDBCalc82: TppDBCalc;
    ppDBCalc83: TppDBCalc;
    ppLabel253: TppLabel;
    ppLabel254: TppLabel;
    ppLabel255: TppLabel;
    ppLabel256: TppLabel;
    ppLabel258: TppLabel;
    ppLabel259: TppLabel;
    ppLabel260: TppLabel;
    ppLabel261: TppLabel;
    ppLabel272: TppLabel;
    ppLabel273: TppLabel;
    ppLabel274: TppLabel;
    ppLabel275: TppLabel;
    ppLabel276: TppLabel;
    ppLabel277: TppLabel;
    ppGroup10: TppGroup;
    ppGroupHeaderBand10: TppGroupHeaderBand;
    ppDBText90: TppDBText;
    ppGroupFooterBand10: TppGroupFooterBand;
    ppShape22: TppShape;
    ppShape23: TppShape;
    ppLabel278: TppLabel;
    ppDBCalc84: TppDBCalc;
    ppDBCalc85: TppDBCalc;
    ppDBCalc86: TppDBCalc;
    ppDBCalc87: TppDBCalc;
    ppDBCalc88: TppDBCalc;
    ppDBCalc89: TppDBCalc;
    ppDBCalc90: TppDBCalc;
    ppDBCalc91: TppDBCalc;
    ppDBCalc92: TppDBCalc;
    ppDBCalc93: TppDBCalc;
    ppDBCalc94: TppDBCalc;
    ppDBCalc95: TppDBCalc;
    ppLabel279: TppLabel;
    ppLabel280: TppLabel;
    ppLabel281: TppLabel;
    ppLabel282: TppLabel;
    ppLabel283: TppLabel;
    ppLabel284: TppLabel;
    ppLabel285: TppLabel;
    ppLabel286: TppLabel;
    ppLabel287: TppLabel;
    ppLabel288: TppLabel;
    ppLabel289: TppLabel;
    ppLabel290: TppLabel;
    ppLabel291: TppLabel;
    ppLabel292: TppLabel;
    ppDBText101: TppDBText;
    ppGroup12: TppGroup;
    ppGroupHeaderBand12: TppGroupHeaderBand;
    ppDBText98: TppDBText;
    ppDBText89: TppDBText;
    ppLabel270: TppLabel;
    ppLabel271: TppLabel;
    ppGroupFooterBand12: TppGroupFooterBand;
    ppDBPipeline2: TppDBPipeline;
    ppDBPipeline3: TppDBPipeline;
    //Inicio HPC_201704_CAJ: objetos eliminados por nuevo concepto de egreso.
    //ppDBPipeline3ppField1: TppField;
    //ppDBPipeline3ppField2: TppField;
    //ppDBPipeline3ppField3: TppField;
    //ppDBPipeline3ppField4: TppField;
    //ppDBPipeline3ppField5: TppField;
    //ppDBPipeline3ppField6: TppField;
    //ppDBPipeline3ppField7: TppField;
    //ppDBPipeline3ppField8: TppField;
    //ppDBPipeline3ppField9: TppField;
    //ppDBPipeline3ppField10: TppField;
    //ppDBPipeline3ppField11: TppField;
    //ppDBPipeline3ppField12: TppField;
    //ppDBPipeline3ppField13: TppField;
    //ppDBPipeline3ppField14: TppField;
    //ppDBPipeline3ppField15: TppField;
    //ppDBPipeline3ppField16: TppField;
    //ppDBPipeline3ppField17: TppField;
    //Fin HPC_201704_CAJ
    Resumen: TppReport;
    ppHeaderBand14: TppHeaderBand;
    ppShape24: TppShape;
    ppLabel293: TppLabel;
    ppLabel294: TppLabel;
    ppLabel295: TppLabel;
    ppLabel296: TppLabel;
    ppLabel297: TppLabel;
    ppLabel298: TppLabel;
    ppSystemVariable40: TppSystemVariable;
    ppSystemVariable41: TppSystemVariable;
    ppSystemVariable42: TppSystemVariable;
    ppLabel299: TppLabel;
    ppLabel300: TppLabel;
    ppLabel301: TppLabel;
    xTit02: TppLabel;
    ppLabel303: TppLabel;
    ppLabel306: TppLabel;
    ppLabel307: TppLabel;
    ppLabel308: TppLabel;
    ppLabel318: TppLabel;
    ppLabel309: TppLabel;
    ppLabel310: TppLabel;
    ppLabel311: TppLabel;
    ppLabel312: TppLabel;
    ppLabel314: TppLabel;
    ppLabel315: TppLabel;
    ppLabel316: TppLabel;
    ppLabel317: TppLabel;
    ppLabel321: TppLabel;
    ppLabel322: TppLabel;
    ppLabel313: TppLabel;
    ppDetailBand14: TppDetailBand;
    ppDBText102: TppDBText;
    ppDBText103: TppDBText;
    ppDBText104: TppDBText;
    ppDBText105: TppDBText;
    ppDBText106: TppDBText;
    ppDBText107: TppDBText;
    ppDBText108: TppDBText;
    ppDBText109: TppDBText;
    ppDBText110: TppDBText;
    ppDBText111: TppDBText;
    ppDBText112: TppDBText;
    ppDBText113: TppDBText;
    ppDBText114: TppDBText;
    ppDBText115: TppDBText;
    ppFooterBand14: TppFooterBand;
    ppSummaryBand14: TppSummaryBand;
    ppLabel319: TppLabel;
    ppDBCalc96: TppDBCalc;
    ppDBCalc97: TppDBCalc;
    ppDBCalc98: TppDBCalc;
    ppDBCalc99: TppDBCalc;
    ppDBCalc100: TppDBCalc;
    ppDBCalc101: TppDBCalc;
    ppDBCalc102: TppDBCalc;
    ppDBCalc103: TppDBCalc;
    ppDBCalc104: TppDBCalc;
    ppDBCalc105: TppDBCalc;
    ppDBCalc106: TppDBCalc;
    ppDBCalc107: TppDBCalc;
    BitExporta: TBitBtn;
    dbgReporte: TwwDBGrid;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLine4: TppLine;
    ppLine6: TppLine;
    ppLine5: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLine15: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppLine20: TppLine;
    ppLine21: TppLine;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLine25: TppLine;
    ppLine26: TppLine;
    ppLine27: TppLine;
    ppLine28: TppLine;
    ppLine29: TppLine;
    ppLine30: TppLine;
    ppLabel1: TppLabel;
    ppDBText1: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppLabel7: TppLabel;
    ppDBText2: TppDBText;
    ppDBCalc2: TppDBCalc;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppDBCalc3: TppDBCalc;
    ppLabel69: TppLabel;
    ppDBText19: TppDBText;
    ppLabel70: TppLabel;
    ppDBCalc30: TppDBCalc;
    ppLabel71: TppLabel;
    ppDBCalc31: TppDBCalc;
    ppLine32: TppLine;
    ppLine33: TppLine;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppDBText3: TppDBText;
    ppLine34: TppLine;

    ppLabel12: TppLabel;
    ppDBText4: TppDBText;
    ppDBCalc5: TppDBCalc;
    ppLabel13: TppLabel;
    ppDBText5: TppDBText;
    ppLabel14: TppLabel;
    ppDBCalc6: TppDBCalc;
    ppLabel15: TppLabel;
    ppDBCalc7: TppDBCalc;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppDBCalc8: TppDBCalc;
    ppLabel18: TppLabel;
    ppDBText6: TppDBText;
    ppLabel19: TppLabel;
    ppDBCalc9: TppDBCalc;
    ppLabel20: TppLabel;
    ppDBCalc10: TppDBCalc;
    ppLabel21: TppLabel;
    ppDBText7: TppDBText;
    ppLabel22: TppLabel;
    ppDBText8: TppDBText;
    ppLabel23: TppLabel;
    ppDBText9: TppDBText;
    ppLabel24: TppLabel;
    ppDBCalc11: TppDBCalc;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppLabel27: TppLabel;
    ppDBCalc14: TppDBCalc;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppDBCalc15: TppDBCalc;
    ppDBCalc16: TppDBCalc;
// Inicio: DPP_201209_CAJ
    ppParameterList1: TppParameterList;
    ppLabel30: TppLabel;
    ppLine35: TppLine;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLine38: TppLine;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLine36: TppLine;
    ppLine37: TppLine;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppShape1: TppShape;
    ppDBCalc4: TppDBCalc;
    ppDBCalc17: TppDBCalc;
    ppLine39: TppLine;
    ppLine40: TppLine;
    ppDBCalc18: TppDBCalc;
// Fin: DPP_201209_CAJ
//
    //Inicio HPC_201704_CAJ: Nuevos objetos por nuevo concepto de egreso.
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine16: TppLine;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppDBText12: TppDBText;
    ppDBCalc19: TppDBCalc;
    ppLabel37: TppLabel;
    ppDBText13: TppDBText;
    ppLabel38: TppLabel;
    ppDBCalc20: TppDBCalc;
    ppLabel39: TppLabel;
    ppDBCalc21: TppDBCalc;
    //Fin HPC_201704_CAJ
   // Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
    ppLabel40: TppLabel;
    ppDBText14: TppDBText;
    ppLabel41: TppLabel;
    ppDBCalc22: TppDBCalc;
    ppLabel42: TppLabel;
    ppDBCalc23: TppDBCalc;
    ppLine31: TppLine;
    ppLine41: TppLine;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppDBText15: TppDBText;
    ppDBCalc24: TppDBCalc;
    ppLine42: TppLine;
   // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo

    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure BitImprimirClick(Sender: TObject);
    procedure rdbResumenClick(Sender: TObject);
    procedure rdbDetalleClick(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
    procedure DtpFecIniExit(Sender: TObject);
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

  private
    function isDxsValidos: boolean;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  fImpMovCja: TfImpMovCja;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfImpMovCja.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfImpMovCja.FormActivate(Sender: TObject);
var xSQL:String;
begin
  xSQL:='SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
  DM1.cdsOfdes.Close;
  DM1.cdsOfdes.DataRequest(xSQL);
  DM1.cdsOfdes.Open;
// Inicio: DPP_201209_CAJ
  DtpFecIni.Date:=DM1.FechaSys-1;
  DtpFecFin.Date:=DM1.FechaSys-1;
// Fin: DPP_201209_CAJ
  BitExporta.Enabled:=rdbDetalle.Checked;
end;

procedure TfImpMovCja.DBLkOfiDesChange(Sender: TObject);
begin
   If DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]) Then
      Begin
        EdtOfiDes.Text  := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString ;
      End
   Else
      Begin
        if Length(DBLkOfiDes.Text) <> 2 then
           Begin
              Beep;
              EdtOfiDes.Text  :='';
           End;
      End;
end;

// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
function TfImpMovCja.isDxsValidos(): boolean;
var
  Dia, Mes, Anio : Word;
  Diaf, Mesf, Aniof : Word;
begin
   If DtpFecIni.Date>=DM1.FechaSys Then
      Begin
         MessageDlg('Solo Se Puede Emitir Reporte Para Fechas Anteriores Al Día De Hoy!!', mtInformation,[mbOk],0);
         isDxsValidos:=false;
         exit;
      End;

   If DtpFecFin.Date>=DM1.FechaSys Then
      Begin
         MessageDlg('Solo Se Puede Emitir Reporte Para Fechas Anteriores Al Día De Hoy!!', mtInformation,[mbOk],0);
         isDxsValidos:=false;
         exit;
      End;

// Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
   If DtpFecIni.Date>DtpFecFin.Date Then
      Begin
         MessageDlg('Fecha de Inicio NO puede ser mayor a la Fecha de Fin!!', mtInformation,[mbOk],0);
         isDxsValidos:=false;
         exit;
      End;
// Fin   HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo

   DecodeDate(DtpFecIni.Date, Anio, Mes, Dia);
   DecodeDate(DtpFecFin.Date, Aniof, Mesf, Diaf);

   If not ((Anio=Aniof) and (Mes=Mesf)) Then
      Begin
         MessageDlg('Solo se puede solicitar información del mismo mes y año!!', mtInformation,[mbOk],0);
         isDxsValidos:=false;
         exit;
      End;

   isDxsValidos:=true;
end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

procedure TfImpMovCja.BitImprimirClick(Sender: TObject);
var xSQL:String;
begin
   if not isDxsValidos() then exit;

   If rdbDetalle.Checked Then
      Begin
        If Length(Trim(EdtOfiDes.Text))>0 Then
           Begin
              //Inicio HPC_201704_CAJ
              //Modificar opción informes de movimientos de caja por nuevo concepto de egreso
   // Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
              xSQL:='SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,UPPER(C.USERNOM) USERNOM,MAX(''INGRESOS'') ING, '+
                    'SUM(NVL(MONASIGN,0)) MONASIGN,SUM(NVL(MONASIGN_BOV,0)) MONASIGN_BOV,SUM(NVL(MONASIGN_REM,0)) MONASIGN_REM,SUM(NVL(MONDEVFSC,0)) MONDEVFSC, '
                    +' SUM(NVL(MONCUOT,0)) MONCUOT,SUM(NVL(MONAPOR,0)) MONAPOR,SUM(NVL(MONSER,0)) MONSER, '+
                    'MAX(''EGRESOS'') EGR,SUM(NVL(MONDEPCTA,0)) MONDEPCTA,SUM(NVL(MONDESEM,0)) MONDESEM,SUM(NVL(MONDEVOL,0)) MONDEVOL, '+
                    'SUM(NVL(MONDEVAPO,0)) MONDEVAPO,SUM(NVL(MONDEVEXCFSC,0)) MONDEVEXCFSC,SUM(NVL(MONOTROS,0))+SUM(NVL(MONMOVI,0)) MONOTROS,(SUM(NVL(MONASIGN,0)+NVL(MONCUOT,0)+NVL(MONAPOR,0)+NVL(MONSER,0)+NVL(MONDEVFSC,0)+NVL(INGSOB,0) )) MONING, '+
                    //'(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0) +NVL(MONOTROS,0)+NVL(MONMOVI,0)+NVL(DEPREM,0)+NVL(DEPEFE,0)+NVL(DEVBOV,0)+NVL(EGRFAL,0) ) ) MONEGR, '+
                    '(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0) +NVL(MONOTROS,0)+NVL(MONMOVI,0)+NVL(DEPREM,0)+NVL(DEPEFE,0)+NVL(DEVBOV,0)+NVL(EGRFAL,0)+NVL(A.MONDEPBNGF,0) +NVL(A.MONREDREC, 0) ) ) MONEGR, '+
                    '(SUM(NVL(MONASIGN,0)+NVL(MONCUOT,0)+NVL(MONAPOR,0)+NVL(MONSER,0)+NVL(MONDEVFSC,0)) )-(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0)+NVL(MONDEVEXCFSC,0) +NVL(MONOTROS,0)) ) SALFINAL, '+
                    ' SUM(NVL(DEPEFE,0)) DEPEFE, SUM(NVL(DEPREM,0)) DEPREM, '+
                    ' SUM(NVL(DEVBOV, 0)) DEVBOV, '+
                    ' SUM(NVL(INGSOB, 0)) INGSOB, '+
                    ' SUM(NVL(EGRFAL, 0)) EGRFAL '+
                    ', SUM(NVL(A.MONDEPBNGF, 0)) MONDEPBNGF '+
                    ', SUM(NVL(A.MONREDREC, 0)) MONREDREC '+
                    'FROM CAJA902 A,APO110 B,TGE006 C WHERE FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND A.OFDESID=B.OFDESID(+) '+
                    'AND A.USUARIO=C.USERID(+) AND A.OFDESID='+QuotedStr(DBLkOfiDes.Text)+' GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,C.USERNOM ORDER BY A.OFDESID,B.OFDESNOM,A.USUARIO,C.USERNOM ';
   // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
              //Fin HPC_201704_CAJ
              DM1.cdsQry.Close;
              DM1.cdsQry.DataRequest(xSQL); Screen.Cursor := crHourglass;
              DM1.cdsQry.Open;

              If DM1.cdsQry.RecordCount > 0 Then
                 Begin
                   xTit01.Caption:='OPERACIONES REALIZADAS DEL '+DateToStr(DtpFecIni.Date) +' AL  '+DateToStr(DtpFecFin.Date);
                   Detalles.Print;
                   Detalles.Cancel;
                 End
              else
                 showmessage('No existen Datos para los parametros ingresados!');
              DM1.cdsQry.Close;
              Screen.Cursor := crDefault;
           End
        Else
           Begin

              //Inicio HPC_201704_CAJ
              //Modificar opción informes de movimientos de caja por nuevo concepto de egreso
   // Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
              xSQL:='SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,UPPER(C.USERNOM) USERNOM,MAX(''INGRESOS'') ING, '+
                    ' SUM(NVL(MONASIGN,0)) MONASIGN, SUM(NVL(MONASIGN_BOV,0)) MONASIGN_BOV, SUM(NVL(MONASIGN_REM,0)) MONASIGN_REM,SUM(NVL(MONDEVFSC,0)) MONDEVFSC,'
                    +' SUM(NVL(MONCUOT,0)) MONCUOT,SUM(NVL(MONAPOR,0)) MONAPOR,SUM(NVL(MONSER,0)) MONSER, '+
                    'MAX(''EGRESOS'') EGR,SUM(NVL(MONDEPCTA,0)) MONDEPCTA,SUM(NVL(MONDESEM,0)) MONDESEM,SUM(NVL(MONDEVOL,0)) MONDEVOL, '+
                    'SUM(NVL(MONDEVAPO,0)) MONDEVAPO,SUM(NVL(MONDEVEXCFSC,0)) MONDEVEXCFSC, SUM(NVL(MONOTROS,0))+SUM(NVL(MONMOVI,0)) MONOTROS,(SUM(NVL(MONASIGN,0)+NVL(MONCUOT,0)+NVL(MONAPOR,0)+NVL(MONSER,0)+NVL(MONDEVFSC,0)+NVL(INGSOB,0) )) MONING, '+
                    //'(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0) +NVL(MONOTROS,0) +NVL(MONMOVI,0)+NVL(DEPREM,0)+NVL(DEPEFE,0)+NVL(DEVBOV,0)+NVL(EGRFAL,0) ) ) MONEGR, '+
                    '(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0) +NVL(MONOTROS,0)+NVL(MONMOVI,0)+NVL(DEPREM,0)+NVL(DEPEFE,0)+NVL(DEVBOV,0)+NVL(EGRFAL,0)+NVL(A.MONDEPBNGF,0) +NVL(A.MONREDREC, 0) ) ) MONEGR, '+
                    '(SUM(NVL(MONASIGN,0)+NVL(MONCUOT,0)+NVL(MONAPOR,0)+NVL(MONSER,0)+NVL(MONDEVFSC,0)) )-(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0)+NVL(MONOTROS,0)) ) SALFINAL, '+
                    ' SUM(NVL(DEPEFE,0)) DEPEFE, SUM(NVL(DEPREM,0)) DEPREM, '+
                    ' SUM(NVL(DEVBOV, 0)) DEVBOV, '+
                    ' SUM(NVL(INGSOB, 0)) INGSOB, '+
                    ' SUM(NVL(EGRFAL, 0)) EGRFAL '+
                    ', SUM(NVL(A.MONDEPBNGF, 0)) MONDEPBNGF '+
                    ', SUM(NVL(A.MONREDREC, 0)) MONREDREC '+
                    'FROM CAJA902 A,APO110 B,TGE006 C WHERE FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND A.OFDESID=B.OFDESID(+) '+
                    'AND A.USUARIO=C.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,C.USERNOM ORDER BY A.OFDESID,B.OFDESNOM,A.USUARIO,C.USERNOM ';
   // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
              //Fin HPC_201704_CAJ
              DM1.cdsQry.Close;
              DM1.cdsQry.DataRequest(xSQL); Screen.Cursor := crHourglass;
              DM1.cdsQry.Open;
              If DM1.cdsQry.RecordCount > 0 Then
                 Begin
                   xTit01.Caption:='OPERACIONES REALIZADAS DEL '+DateToStr(DtpFecIni.Date) +' AL  '+DateToStr(DtpFecFin.Date);
                   Detalles.Print;
                   Detalles.Cancel;
                 End
              else
                 showmessage('No existen Datos para los parametros ingresados!');
              DM1.cdsQry.Close;
              Screen.Cursor := crDefault;
           End;
      End;

    If rdbResumen.Checked Then
      Begin
          xSQL:='SELECT A.OFDESID,B.OFDESNOM,MAX(''INGRESOS'') ING, '
                + ' SUM(NVL(MONASIGN,0)) MONASIGN,SUM(NVL(MONASIGN_BOV,0)) MONASIGN_BOV,SUM(NVL(MONASIGN_REM,0)) MONASIGN_REM,'
                +' SUM(NVL(MONCUOT,0)) MONCUOT,SUM(NVL(MONDEVFSC,0)) MONDEVFSC, '+
                'NVL(MAX(E.MOVIM),0) CUOMOV,SUM(NVL(MONAPOR,0)) MONAPOR,NVL(MAX(F.MOVIM),0) APOMOV,SUM(NVL(MONSER,0)) MONSER, '+
                'MAX(''EGRESOS'') EGR,SUM(NVL(MONDEPCTA,0)) MONDEPCTA,SUM(NVL(MONDESEM,0)) MONDESEM,NVL(MAX(D.MOVIM),0) DESMOV, '+
                //SE ADICONA EN LA SUMATORIA EL CAMPO DE DEVOLUCIONES DE EXCESOS DEL FSC
                'SUM(NVL(MONDEVOL,0)) MONDEVOL,SUM(NVL(MONDEVAPO,0)) MONDEVAPO,SUM(NVL(MONDEVEXCFSC,0)) MONDEVEXCFSC,SUM(NVL(MONOTROS,0))+SUM(NVL(MONMOVI,0)) MONOTROS,  '+
                '(SUM(NVL(MONASIGN,0)+NVL(MONCUOT,0)+NVL(MONAPOR,0)+NVL(MONSER,0)+NVL(MONDEVFSC,0)) )-(SUM(NVL(MONDEPCTA,0)+NVL(MONDESEM,0)+NVL(MONDEVOL,0) +NVL(MONDEVAPO,0) +NVL(MONDEVEXCFSC,0)+NVL(MONOTROS,0)) ) SALFINAL '+

                // Inicio: DPP_201209_CAJ   : Anadir en Reporte de Resumen : Sobrante Fisico y Faltante fisico
                ', sum(ingsob) ingsob, sum(egrfal) egrfal '+
                // Fin: DPP_201209_CAJ
                //Inicio HPC_201704_CAJ: Modificar opción informes de movimientos de caja por nuevo concepto de egreso
                ', SUM(NVL(MONDEPBNGF,0)) MONDEPBNGF ' +
                //Fin HPC_201704_CAJ
   // Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
                ', SUM(NVL(A.MONREDREC, 0)) MONREDREC '+
   // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
                'FROM CAJA902 A,APO110 B,TGE006 C, (SELECT CODOFI,COUNT(*) MOVIM FROM DESEFE WHERE FECPAGO BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND ANULADO=''N'' AND FLGDES=''S'' '+
                'GROUP BY CODOFI) D, (SELECT OFDESID,COUNT(*) MOVIM FROM (SELECT OFDESID,ASOID,CREFPAG,CREDOCPAG FROM CRE310 WHERE '+
                'CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' GROUP BY OFDESID,ASOID,CREFPAG,CREDOCPAG) GROUP BY OFDESID) E, '+
                '(SELECT OFDESID,COUNT(*) MOVIM FROM (SELECT OFDESID,ASOID,TRANSFOPE,TRANSNOPE FROM APO301 WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND TRANSINTID=''APO'' '+
                'AND FORPAGOID=''02'' GROUP BY OFDESID,ASOID,TRANSFOPE,TRANSNOPE) GROUP BY OFDESID) F WHERE FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND A.OFDESID=B.OFDESID(+) '+
                'AND A.USUARIO=C.USERID(+) AND A.OFDESID=D.CODOFI(+) AND A.OFDESID=E.OFDESID(+) AND A.OFDESID=F.OFDESID(+) GROUP BY A.OFDESID,B.OFDESNOM ORDER BY A.OFDESID,B.OFDESNOM ';
                DM1.cdsQry.Close;
                DM1.cdsQry.DataRequest(xSQL); Screen.Cursor := crHourglass;
                DM1.cdsQry.Open;
                If DM1.cdsQry.RecordCount > 0 Then
                   Begin
                     xTit02.Caption:='OPERACIONES REALIZADAS DEL '+DateToStr(DtpFecIni.Date) +' AL  '+DateToStr(DtpFecFin.Date);
                     Resumen.Print;
                     Resumen.Cancel;
                   End
                else
                   showmessage('No existen Datos para los parametros ingresados!');
                DM1.cdsQry.Close;
                Screen.Cursor := crDefault;
      End;
end;

procedure TfImpMovCja.rdbResumenClick(Sender: TObject);
begin
    DBLkOfiDes.Text:=''; DBLkOfiDes.Enabled:=False;
    BitExporta.Enabled:=rdbDetalle.Checked;
end;

procedure TfImpMovCja.rdbDetalleClick(Sender: TObject);
begin
     DBLkOfiDes.Enabled:=True;
    BitExporta.Enabled:=rdbDetalle.Checked;
end;


// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
procedure TfImpMovCja.BitExportaClick(Sender: TObject);
VAR xSQL, xSQL1, xSQL2, xSQL3 : String;
   xArchivo : String;
   xAno, xMes, xDia : word;
   sWhere : String;
   nMontoBov : Double;
begin
  if not isDxsValidos() then exit;
  {
    If Length(Trim(EdtOfiDes.Text))<=0 Then
    begin
      showmessage('Seleccione un Origen de Operaciones');
      exit;
    end;
    }
  sWhere:='';
  If Length(Trim(EdtOfiDes.Text))>0 Then
     sWhere := '    AND A.OFDESID = '+QuotedStr(DBLkOfiDes.Text);


//ADICIONA A LA CONSULTA LOS DATOS DE PAGOS POR DEVOLUCION AL FSC
  xSQL1:=' SELECT * FROM ( '
       +' SELECT 1 ORDEN_REP, A.OFDESID, MAX(B.OFDESNOM) OFICINA, '
           +'        CASE WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 1 THEN ''DOM'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 2 THEN ''LUN'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 3 THEN ''MAR'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 4 THEN ''MIE'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 5 THEN ''JUE'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 6 THEN ''VIE'' '
           +'             WHEN TO_CHAR(FECTRANS,''D'', ''NLS_DATE_LANGUAGE=SPANISH'') = 7 THEN ''SAB'' '
           +'        END DIA, '
           +'        TO_CHAR(TRUNC(FECTRANS),''DD/MM/YYYY'') FECHA, '
           +'        SUM(NVL(MONASIGN_BOV, 0)) MONTO_ASIGNADO_BOV, '
           +'        SUM(NVL(MONASIGN_REM, 0)) MONTO_ASIGNADO_REM, '
           +'        SUM(NVL(MONCUOT, 0)) "COBRADO_PRESTAMO", '
           +'        SUM(NVL(MONAPOR, 0)) "COBRADO_APORTES", '
           +'        SUM(NVL(MONSER, 0)) "COBRANZA_SERVICIOS_SOLES", ' // S/.
           +'        SUM(NVL(MONDEVFSC,0)) "DEVOLUCION_AL_FSC", ' // S/.
           +'        ''   '' "COBRANZA_SERVICIOS_DOLARES", ' // $
           +'        SUM(NVL(MONDEPCTA, 0)) "DEPOSITO_CTA", '
           +'        SUM(NVL(MONDESEM, 0)) "DESEMBOLSO_EFECTIVO", '
           +'        SUM(NVL(MONDEVOL, 0)) "DEVOLUCION_CUOTAS", '
           +'        SUM(NVL(MONDEVAPO, 0)) "DEVOLUCION_APORTES", '
           +'        SUM(NVL(MONDEVEXCFSC, 0)) "DEVOLUCION_EXCESOS_FSC", '
           +'        SUM(NVL(MONOTROS, 0))+SUM(NVL(MONMOVI, 0)) "OTROS_EGRESOS", '
           +'        SUM(NVL(MONDEPBNGF, 0)) "DEPOSITOS_BN_GESFON", '
           +'        SUM(NVL(MONREDREC, 0)) "REDONDEO_DINERARIO", '
           +'        ((SUM(NVL(MONASIGN_BOV, 0)) '
           +'          +SUM(NVL(MONASIGN_REM, 0)) '
           +'          +SUM(NVL(MONCUOT, 0)) '
           +'          +SUM(NVL(MONAPOR, 0)) '
           +'          +SUM(NVL(MONSER, 0)) '
           +'          +SUM(NVL(MONDEVFSC, 0))) '
           +'        -(SUM(NVL(MONDEPCTA, 0)) '
           +'          +SUM(NVL(MONDESEM, 0)) '
           +'          +SUM(NVL(MONDEVOL, 0)) '
           +'          +SUM(NVL(MONDEVAPO, 0)) '
           +'          +SUM(NVL(MONDEVEXCFSC,0)) '
           +'          +SUM(NVL(MONOTROS, 0)) '
           +'          +SUM(NVL(MONMOVI, 0)) '
           +'          +SUM(NVL(MONREDREC, 0)) '
           +'          +SUM(NVL(MONDEPBNGF, 0))) ) SALDO, '
           +'        SUM(NVL(DEPREM, 0))  "DEVUELTO_PROSEGUR", '
           +'        SUM(NVL(DEPEFE, 0))  "DEPOSITO_BANCO_SOLES", '

           +'        SUM(NVL(MONSERDOL, 0)) "DEPOSITO_BANCO_DOLARES", '

           +'        SUM(NVL(DEVBOV, 0))  "DEVOLUCION_BOVEDA", '
           +'        SUM(NVL(INGSOB, 0))  "SOBRANTE_FISICO", '
           +'        SUM(NVL(EGRFAL, 0))  "FALTANTE_FISICO", '

           +'        ((SUM(NVL(MONASIGN_BOV, 0)) '
           +'          +SUM(NVL(MONASIGN_REM, 0)) '
           +'          +SUM(NVL(MONCUOT, 0)) '
           +'          +SUM(NVL(MONAPOR, 0)) '
           +'          +SUM(NVL(MONSER, 0)) '
           +'          +SUM(NVL(MONDEVFSC, 0))) '
           +'        -(SUM(NVL(MONDEPCTA, 0)) '
           +'          +SUM(NVL(MONDESEM, 0)) '
           +'          +SUM(NVL(MONDEVOL, 0)) '
           +'          +SUM(NVL(MONDEVAPO, 0)) '
           +'          +SUM(NVL(MONDEVEXCFSC,0)) '
           +'          +SUM(NVL(MONOTROS, 0)) '
           +'          +SUM(NVL(MONMOVI, 0)) '
           +'          +SUM(NVL(MONREDREC, 0)) '
           +'          +SUM(NVL(MONDEPBNGF, 0))) ) - ( SUM(NVL(DEPREM, 0)) + SUM(NVL(DEPEFE, 0)) ) RED, '
           +'        0.00  MONTO_ASIGNADO_DIA_SIG,  0.00 SALDO_FINAL '

           +'   FROM CAJA902 A, APO110 B '
           +'  WHERE A.FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))
           + sWhere
           +' AND A.OFDESID=B.OFDESID(+) '
           +'  GROUP BY A.OFDESID, FECTRANS '

           +' union all ';

    xSQL2:=' SELECT 2 ORDEN_REP, A.OFDESID, MAX(B.OFDESNOM) OFICINA, ''TOTAL'' DIA, '
           +'        null FECHA, '
           +'        SUM(NVL(MONASIGN_BOV, 0)) MONTO_ASIGNADO_BOV, '
           +'        SUM(NVL(MONASIGN_REM, 0)) MONTO_ASIGNADO_REM, '
           +'        SUM(NVL(MONCUOT, 0)) "COBRADO_PRESTAMO", '
           +'        SUM(NVL(MONAPOR, 0)) "COBRADO_APORTES", '
           +'        SUM(NVL(MONSER, 0)) "COBRANZA_SERVICIOS_SOLES", ' // S/.
           +'        SUM(NVL(MONDEVFSC,0)) "DEVOLUCION_AL_FSC", ' // S/.
           +'        ''   '' "COBRANZA_SERVICIOS_DOLARES", ' // $
           +'        SUM(NVL(MONDEPCTA, 0)) "DEPOSITO_CTA", '
           +'        SUM(NVL(MONDESEM, 0)) "DESEMBOLSO_EFECTIVO", '
           +'        SUM(NVL(MONDEVOL, 0)) "DEVOLUCION_CUOTAS", '
           +'        SUM(NVL(MONDEVAPO, 0)) "DEVOLUCION_APORTES", '
           +'        SUM(NVL(MONDEVEXCFSC, 0)) "DEVOLUCION_EXCESOS_FSC", '
           +'        SUM(NVL(MONOTROS, 0))+SUM(NVL(MONMOVI, 0)) "OTROS_EGRESOS", '
           +'        SUM(NVL(MONDEPBNGF, 0)) "DEPOSITOS_BN_GESFON", '
           +'        SUM(NVL(MONREDREC, 0)) "REDONDEO_DINERARIO", '
           +'        ((SUM(NVL(MONASIGN_BOV, 0)) '
           +'          +SUM(NVL(MONASIGN_REM, 0)) '
           +'          +SUM(NVL(MONCUOT, 0)) '
           +'          +SUM(NVL(MONAPOR, 0)) '
           +'          +SUM(NVL(MONSER, 0)) '
           +'          +SUM(NVL(MONDEVFSC, 0))) '
           +'        -(SUM(NVL(MONDEPCTA, 0)) '
           +'          +SUM(NVL(MONDESEM, 0)) '
           +'          +SUM(NVL(MONDEVOL, 0)) '
           +'          +SUM(NVL(MONDEVAPO, 0)) '
           +'          +SUM(NVL(MONDEVEXCFSC,0)) '
           +'          +SUM(NVL(MONOTROS, 0)) '
           +'          +SUM(NVL(MONMOVI, 0)) '
           +'          +SUM(NVL(MONREDREC, 0)) '
           +'          +SUM(NVL(MONDEPBNGF, 0))) ) SALDO, '
           +'        SUM(NVL(DEPREM, 0))  DEVUELTO_PROSEGUR, '
           +'        SUM(NVL(DEPEFE, 0))  DEPOSITO_BANCO_SOLES, '
           +'        SUM(NVL(MONSERDOL, 0)) DEPOSITO_BANCO_DOLARES, '
           +'        SUM(NVL(DEVBOV, 0))  DEVOLUCION_BOVEDA, '
           +'        SUM(NVL(INGSOB, 0))  SOBRANTE_FISICO, '
           +'        SUM(NVL(EGRFAL, 0))  FALTANTE_FISICO, '
           +'        ((SUM(NVL(MONASIGN_BOV, 0)) '
           +'          +SUM(NVL(MONASIGN_REM, 0)) '
           +'          +SUM(NVL(MONCUOT, 0)) '
           +'          +SUM(NVL(MONAPOR, 0)) '
           +'          +SUM(NVL(MONSER, 0)) '
           +'          +SUM(NVL(MONDEVFSC, 0))) '
           +'        -(SUM(NVL(MONDEPCTA, 0)) '
           +'          +SUM(NVL(MONDESEM, 0)) '
           +'          +SUM(NVL(MONDEVOL, 0)) '
           +'          +SUM(NVL(MONDEVAPO, 0)) '
           +'          +SUM(NVL(MONDEVEXCFSC,0)) '
           +'          +SUM(NVL(MONOTROS, 0)) '
           +'          +SUM(NVL(MONMOVI, 0)) '
           +'          +SUM(NVL(MONREDREC, 0)) '
           +'          +SUM(NVL(MONDEPBNGF, 0))) ) - ( SUM(NVL(DEPREM, 0)) + SUM(NVL(DEPEFE, 0)) ) RED, '
           +'        0.00  MONTO_ASIGNADO_DIA_SIG,  0.00 SALDO_FINAL '
           +'   FROM CAJA902 A, APO110 B '
           +'  WHERE A.FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))
           + sWhere
           +' AND A.OFDESID=B.OFDESID(+) '
           +'  GROUP BY A.OFDESID '
           +' UNION ALL ';

    xSQL3:=' SELECT 3 ORDEN_REP, A.OFDESID, null OFICINA, null DIA, '
           +'        null FECHA, '
           +'        NULL MONTO_ASIGNADO_BOV, '
           +'        NULL  MONTO_ASIGNADO_REM, '
           +'        NULL COBRADO_PRESTAMO, '
           +'        NULL COBRADO_APORTES, '
           +'        NULL COBRANZA_SERVICIOS_SOLES, ' // S/.
           +'        NULL DEVOLUCION_AL_FSC, ' // S/.
           +'        ''   '' COBRANZA_SERVICIOS_DOLARES, ' // $
           +'        NULL DEPOSITO_CTA, '
           +'        NULL DESEMBOLSO_EFECTIVO, '
           +'        NULL DEVOLUCION_CUOTAS, '
           +'        NULL DEVOLUCION_APORTES, '
           +'        NULL DEVOLUCION_EXCESOS_FSC, '
           +'        NULL OTROS_EGRESOS, '
           +'        NULL DEPOSITOS_BN_GESFON, '
           +'        NULL REDONDEO_DINERARIO, '
           +'        NULL SALDO, '
           +'        NULL DEVUELTO_PROSEGUR, '
           +'        NULL DEPOSITO_BANCO_SOLES, '
           +'        NULL DEPOSITO_BANCO_DOLARES, '
           +'        NULL DEVOLUCION_BOVEDA, '
           +'        NULL SOBRANTE_FISICO, '
           +'        NULL FALTANTE_FISICO, '
           +'        null RED, '
           +'        NULL MONTO_ASIGNADO_DIA_SIG,  NULL SALDO_FINAL '
          +'   FROM CAJA902 A, APO110 B '
           +'  WHERE A.FECTRANS BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))
           + sWhere
           +' AND A.OFDESID=B.OFDESID(+) '
           +'  GROUP BY A.OFDESID '

           +' ) ORDER BY OFDESID, ORDEN_REP, FECHA ';

   xSQL:=xSQL1+xSQL2+xSQL3;
   Screen.Cursor := crHourglass;
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   Screen.Cursor := crDefault;
   If DM1.cdsQry.RecordCount <= 0 Then
   BEGIN
       MessageDlg(' NO EXISTE INFORMACIÓN PARA ESTE RANGO!!! ', mtInformation, [mbOk], 0);
       exit;
   END;

   Screen.Cursor := crHourglass;
   DM1.cdsQry.Last;
   While not DM1.cdsQry.Bof do
   begin
      if (DM1.cdsQry.FieldByName('DIA').AsString='TOTAL') or (DM1.cdsQry.FieldByName('DIA').AsString='') then
         nMontoBov:=0
      else
         nMontoBov:=DM1.cdsQry.FieldByName('MONTO_ASIGNADO_BOV').AsFloat;

      DM1.cdsQry.Prior;
      if not DM1.cdsQry.Bof then
         if (DM1.cdsQry.FieldByName('DIA').AsString<>'TOTAL') and (DM1.cdsQry.FieldByName('DIA').AsString<>'') then
         begin
             DM1.cdsQry.Edit;
             DM1.cdsQry.FieldByName('MONTO_ASIGNADO_DIA_SIG').AsFloat:=nMontoBov;
         end
         else
         begin
             DM1.cdsQry.Edit;
             DM1.cdsQry.FieldByName('MONTO_ASIGNADO_DIA_SIG').AsString:='';
             DM1.cdsQry.FieldByName('SALDO_FINAL').AsString:='';
         end;
   end;

   DM1.cdsQry.First;
   While not DM1.cdsQry.Eof do
   begin
      if (DM1.cdsQry.FieldByName('DIA').AsString<>'TOTAL') and (DM1.cdsQry.FieldByName('DIA').AsString<>'') then
      begin
         DM1.cdsQry.Edit;
         DM1.cdsQry.FieldByName('SALDO_FINAL').AsFloat:=DM1.cdsQry.FieldByName('RED').AsFloat-DM1.cdsQry.FieldByName('MONTO_ASIGNADO_DIA_SIG').AsFloat;
      end;
      DM1.cdsQry.Next;
   end;
   Screen.Cursor := crDefault;


   dbgReporte.TitleAlignment:=taCenter;
   dbgReporte.Selected.Clear;
   dbgReporte.Selected.Add('OFICINA'#9'15'#9'OFICINA'#9);
   dbgReporte.Selected.Add('DIA'#9'5'#9'DÍA'#9);
   dbgReporte.Selected.Add('FECHA'#9'10'#9'FECHA'#9);
   dbgReporte.Selected.Add('MONTO_ASIGNADO_BOV'#9'10'#9'MONTO~ASIGNADO~BÓVEDA'#9);
   dbgReporte.Selected.Add('MONTO_ASIGNADO_REM'#9'10'#9'MONTO~ASIGNADO~REMESA'#9);

   // Inicio: DPP_201209_CAJ   : Modificar en Exportar a Excel - Eliminar Campo FONDO FIJO
   //dbgReporte.Selected.Add('FONDO_FIJO'#9'10'#9'FONDO~FIJO'#9);
   // Fin: DPP_201209_CAJ   : Modificar en Exportar a Excel - Eliminar Campo FONDO FIJO

   dbgReporte.Selected.Add('COBRADO_PRESTAMO'#9'10'#9'COBRADO~PRESTAMO'#9);
   dbgReporte.Selected.Add('COBRADO_APORTES'#9'10'#9'COBRADO~APORTES'#9);
   dbgReporte.Selected.Add('COBRANZA_SERVICIOS_SOLES'#9'10'#9'COBRANZA~SERVICIOS S/.'#9);
   dbgReporte.Selected.Add('COBRANZA_SERVICIOS_DOLARES'#9'10'#9'COBRANZA~SERVICIOS $'#9);
   dbgReporte.Selected.Add('DEVOLUCION_AL_FSC'#9'10'#9'COBRANZA~DEVOLUCION~AL FSC S/.'#9);
   dbgReporte.Selected.Add('DEPOSITO_CTA'#9'10'#9'DEPÓSITO~CTA'#9);
   dbgReporte.Selected.Add('DESEMBOLSO_EFECTIVO'#9'10'#9'DESEMBOLSO~EFECTIVO'#9);
   dbgReporte.Selected.Add('DEVOLUCION_CUOTAS'#9'10'#9'DEVOLUCIÓN~CUOTAS'#9);
   dbgReporte.Selected.Add('DEVOLUCION_APORTES'#9'10'#9'DEVOLUCIÓN~APORTES'#9);
   dbgReporte.Selected.Add('DEVOLUCION_EXCESOS_FSC'#9'10'#9'DEVOLUCIÓN~EXCESOS FSC'#9);
   dbgReporte.Selected.Add('OTROS_EGRESOS'#9'10'#9'OTROS~EGRESOS'#9);
   dbgReporte.Selected.Add('DEPOSITOS_BN_GESFON'#9'10'#9'DEPÓSITOS~BN~GESFON'#9);
   dbgReporte.Selected.Add('REDONDEO_DINERARIO'#9'10'#9'REDONDEO~DINERARIO'#9);
   dbgReporte.Selected.Add('SALDO'#9'10'#9'RESULTADO~OPERACIONES~DEL DÍA~(a)'#9);
   dbgReporte.Selected.Add('DEVUELTO_PROSEGUR'#9'10'#9'DEVUELTO~REMESA~ ~(b)'#9);
   dbgReporte.Selected.Add('DEPOSITO_BANCO_SOLES'#9'10'#9'DEPOSITO~BANCO S/.~ ~(c)'#9);

   //dbgReporte.Selected.Add('RED'#9'10'#9'RED'#9);
   dbgReporte.Selected.Add('RED'#9'10'#9'SALDO~(a)-(b+c)~ ~(d) '#9);
   dbgReporte.Selected.Add('MONTO_ASIGNADO_DIA_SIG'#9'10'#9'MONTO ASIG.~BÓVEDA~DÍA SIGUI.~(e)'#9);
   dbgReporte.Selected.Add('SALDO_FINAL'#9'10'#9'SALDO~FINAL~(d)-(e)'#9);
   dbgReporte.Selected.Add('DEPOSITO_BANCO_DOLARES'#9'10'#9'DEPÓSITO~BANCO $'#9);
   dbgReporte.Selected.Add('DEVOLUCION_BOVEDA'#9'10'#9'DEVUELTO~BÓVEDA'#9);
   dbgReporte.Selected.Add('SOBRANTE_FISICO'#9'10'#9'SOBRANTE~FÍSICO'#9);
   dbgReporte.Selected.Add('FALTANTE_FISICO'#9'10'#9'FALTANTE~FÍSICO'#9);

   dbgReporte.ApplySelected;
   // SIEMPRE DEJAR dbgReporte.VISIBLE:= TRUE; XQ SINO SALE ERROR A LA HORA DE GENERAR EL REPORTE EN EXCEL

   TNumericField(DM1.cdsQry.FieldByName('MONTO_ASIGNADO_BOV')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('MONTO_ASIGNADO_REM')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('COBRADO_PRESTAMO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('COBRADO_APORTES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('COBRANZA_SERVICIOS_SOLES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEPOSITO_CTA')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVOLUCION_AL_FSC')).DisplayFormat := '###,###,##0.00';

   TNumericField(DM1.cdsQry.FieldByName('REDONDEO_DINERARIO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DESEMBOLSO_EFECTIVO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVOLUCION_CUOTAS')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVOLUCION_APORTES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVOLUCION_EXCESOS_FSC')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('OTROS_EGRESOS')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEPOSITOS_BN_GESFON')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('SALDO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVUELTO_PROSEGUR')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEPOSITO_BANCO_SOLES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('RED')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('MONTO_ASIGNADO_DIA_SIG')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('SALDO_FINAL')).DisplayFormat := '###,###,##0.00';

   TNumericField(DM1.cdsQry.FieldByName('DEPOSITO_BANCO_DOLARES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('DEVOLUCION_BOVEDA')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('SOBRANTE_FISICO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsQry.FieldByName('FALTANTE_FISICO')).DisplayFormat := '###,###,##0.00';

   dbgReporte.RefreshDisplay;
   dbgReporte.DataSource := dm1.dsQry;

   xArchivo := 'MOV_CAJA_';
   decodedate(DM1.FechaSys,xAno,xMes,xDia);
   xArchivo:=xArchivo+inttostr(xAno)+DM1.StrZero(inttostr(xMes),2)+DM1.StrZero(inttostr(xDia),2);
   xArchivo:=xArchivo+copy(timetostr(time),1,2)+copy(timetostr(time),4,2)+copy(timetostr(time),7,2);

   Screen.Cursor := crHourGlass;
   DM1.ExportaGridExcel(dbgReporte,xArchivo);
   Screen.Cursor := crDefault;

   DM1.cdsQry.Close;
end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja


procedure TfImpMovCja.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   DM1.cdsOfdes.Close;
   DM1.cdsOfdes.Filter:='';
   DM1.cdsOfdes.IndexFieldNames:='';

   DM1.cdsQry.Close;
   DM1.cdsQry.Filter:='';
   DM1.cdsQry.IndexFieldNames:='';

   Action:= caFree;
end;

// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
procedure TfImpMovCja.DtpFecIniExit(Sender: TObject);
var
  Dia, Mes, Anio : Word;
  Diaf, Mesf, Aniof : Word;
begin
   DecodeDate(DtpFecIni.Date, Anio, Mes, Dia);
   DecodeDate(DtpFecFin.Date, Aniof, Mesf, Diaf);

   If not ((Anio=Aniof) and (Mes=Mesf)) Then
      Begin
         DtpFecFin.Date:=DtpFecIni.Date;
      End;

end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

end.

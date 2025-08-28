unit CAJ601;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, ComCtrls, ExtCtrls,
  Buttons, Grids, Wwdbigrd, Wwdbgrid, Db, ppDB, ppDBPipe, ppBands, ppClass,
  ppCtrls, ppVar, ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport;

type
  TfEstaDisticas = class(TForm)
    z2bbtnSalir: TfcShapeBtn;
    Panel1: TPanel;
    DtpFecIni: TDateTimePicker;
    DtpFecFin: TDateTimePicker;
    Label2: TLabel;
    Label1: TLabel;
    BitMostrar: TBitBtn;
    dbgMovCaja: TwwDBGrid;
    BitPrint: TBitBtn;
    rdbResumen: TRadioButton;
    rdbDetalle: TRadioButton;
    Shape1: TShape;
    RepDeta: TppReport;
    ppHeaderBand6: TppHeaderBand;
    ppLabel92: TppLabel;
    ppLabel94: TppLabel;
    Titulo01: TppLabel;
    ppLabel102: TppLabel;
    ppLabel103: TppLabel;
    ppLabel104: TppLabel;
    ppSystemVariable16: TppSystemVariable;
    ppSystemVariable17: TppSystemVariable;
    ppSystemVariable18: TppSystemVariable;
    ppLabel105: TppLabel;
    ppLabel106: TppLabel;
    ppLabel107: TppLabel;
    Titulo02: TppLabel;
    ppDetailBand6: TppDetailBand;
    ppDBText33: TppDBText;
    ppDBText38: TppDBText;
    ppDBText39: TppDBText;
    ppDBText36: TppDBText;
    ppDBText37: TppDBText;
    ppDBText55: TppDBText;
    ppDBText56: TppDBText;
    ppFooterBand6: TppFooterBand;
    ppSummaryBand6: TppSummaryBand;
    ppLine31: TppLine;
    ppLine32: TppLine;
    ppLabel96: TppLabel;
    ppDBCalc44: TppDBCalc;
    ppDBCalc45: TppDBCalc;
    ppDBCalc46: TppDBCalc;
    ppDBCalc47: TppDBCalc;
    ppDBCalc48: TppDBCalc;
    ppDBCalc49: TppDBCalc;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppDBText40: TppDBText;
    ppLabel101: TppLabel;
    ppLabel110: TppLabel;
    ppLabel113: TppLabel;
    ppLabel157: TppLabel;
    ppLabel158: TppLabel;
    ppLabel100: TppLabel;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppLabel126: TppLabel;
    ppDBCalc38: TppDBCalc;
    ppDBCalc39: TppDBCalc;
    ppDBCalc40: TppDBCalc;
    ppDBCalc41: TppDBCalc;
    ppDBCalc42: TppDBCalc;
    ppDBCalc43: TppDBCalc;
    DataDet: TppDBPipeline;
    dbeResumen: TppDBPipeline;
    dbeResumenppField1: TppField;
    dbeResumenppField2: TppField;
    dbeResumenppField3: TppField;
    dbeResumenppField4: TppField;
    dbeResumenppField5: TppField;
    dbeResumenppField6: TppField;
    dbeResumenppField7: TppField;
    dbeResumenppField8: TppField;
    rpeResumen: TppReport;
    ppHeaderBand9: TppHeaderBand;
    ppLabel108: TppLabel;
    ppLabel109: TppLabel;
    Titulos01: TppLabel;
    ppLabel159: TppLabel;
    ppLabel160: TppLabel;
    ppLabel161: TppLabel;
    ppSystemVariable25: TppSystemVariable;
    ppSystemVariable26: TppSystemVariable;
    ppSystemVariable27: TppSystemVariable;
    ppLabel162: TppLabel;
    ppLabel163: TppLabel;
    ppLabel164: TppLabel;
    Titulos02: TppLabel;
    ppLabel168: TppLabel;
    ppLabel169: TppLabel;
    ppLabel170: TppLabel;
    ppLabel171: TppLabel;
    ppLabel172: TppLabel;
    ppLabel173: TppLabel;
    ppDetailBand9: TppDetailBand;
    ppDBText58: TppDBText;
    ppDBText59: TppDBText;
    ppDBText60: TppDBText;
    ppDBText61: TppDBText;
    ppDBText62: TppDBText;
    ppDBText63: TppDBText;
    ppDBText64: TppDBText;
    ppFooterBand9: TppFooterBand;
    ppSummaryBand9: TppSummaryBand;
    ppLabel166: TppLabel;
    ppDBCalc21: TppDBCalc;
    ppDBCalc50: TppDBCalc;
    ppDBCalc51: TppDBCalc;
    ppDBCalc52: TppDBCalc;
    ppDBCalc53: TppDBCalc;
    ppDBCalc54: TppDBCalc;
    BitDia: TBitBtn;
    RpDiario: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    zTitulo01: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    zTitulo02: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel9: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText8: TppDBText;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLabel16: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine5: TppLine;
    ppLabel17: TppLabel;
    ppLine6: TppLine;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    DbDiario: TppDBPipeline;
    DataDetppField1: TppField;
    DataDetppField2: TppField;
    DataDetppField3: TppField;
    DataDetppField4: TppField;
    DataDetppField5: TppField;
    DataDetppField6: TppField;
    DataDetppField7: TppField;
    DataDetppField8: TppField;
    DataDetppField9: TppField;
// Inicio: HPP_201101_CAJ por EALVA
    BitExporta: TBitBtn;
// Fin: HPP_201101_CAJ por EALVA
//INICIO HPC 2011-001_CAJ
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppShape1: TppShape;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppShape2: TppShape;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBCalc15: TppDBCalc;
    ppDBCalc16: TppDBCalc;
    ppShape3: TppShape;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppShape4: TppShape;
    ppLine20: TppLine;
    ppLine21: TppLine;
    ppLine22: TppLine;
    ppShape5: TppShape;
    ppDBCalc17: TppDBCalc;
    ppDBCalc18: TppDBCalc;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLine25: TppLine;
    ppLine26: TppLine;
    ppShape6: TppShape;
    ppLine29: TppLine;
    ppLine30: TppLine;
    ppDBCalc7: TppDBCalc;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppShape7: TppShape;
    ppLine27: TppLine;
    ppLine28: TppLine;
    ppDBCalc19: TppDBCalc;
    ppDBCalc20: TppDBCalc;
    ppShape8: TppShape;
    ppDBCalc22: TppDBCalc;
    ppDBCalc23: TppDBCalc;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
//FINAL HPC 2011-001_CAJ
//
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure BitMostrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DtpFecIniChange(Sender: TObject);
    procedure DtpFecFinChange(Sender: TObject);
    procedure dbgMovCajaDblClick(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
    procedure BitDiaClick(Sender: TObject);
// Inicio: HPP_201101_CAJ por EALVA
    procedure BitExportaClick(Sender: TObject);
// Fin: HPP_201101_CAJ por EALVA
  private
    { Private declarations }
    procedure SumFoot(xSQL:String);
    procedure CargaGrid;
  public
    { Public declarations }
    procedure LimpiaGrid;
  end;

var
  fEstaDisticas: TfEstaDisticas;

implementation

uses CAJDM1, CAJ602, CAJ603;

{$R *.dfm}

procedure TfEstaDisticas.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfEstaDisticas.BitMostrarClick(Sender: TObject);
var xSQL:String;
begin
// Inicio: HPP_201101_CAJ por EALVA
// Memorándum 013-2010-DM-CB - SAR2010-013 - DAD- ????
// Exportar estadisticas de ingresos
   If DtpFecIni.Date> DtpFecFin.Date Then
      Begin
         MessageDlg('LA FECHA DE INICIO, NO PUEDE SER MAYOR A LA FECHA DE FIN !!!', mtError, [mbOk], 0);
         Exit;
      End;
// Fin: HPP_201101_CAJ por EALVA

   Screen.Cursor := crHourglass;
   //INICIO HPC 2011-001_CAJ
   //SE ADICIONA LA CONSULTA DE LOS PAGOS DE DEVOLUCION AL FSC
   {xSQL:='SELECT OFDESID,OFDESNOM,SUM(ASOCUO) ASOCUO,SUM(CREMTOCOB) CREMTOCOB,SUM(ASOAPO) ASOAPO,SUM(TRANSMTO) TRANSMTO,SUM(REGTOT) REGTOT,SUM(TOTAL) TOTAL FROM ( '+
         'SELECT A.OFDESID,A.OFDESNOM,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB,NVL(ASOAPO,0) ASOAPO, NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL '+
         'FROM ( SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
         'ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, APO101 C,TGE006 D WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+'  '+
         'AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID, '+
         'A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,USERNOM ) A, (SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID, '+
         'A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
         'FROM APO301 A,APO110 B, APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
         'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,USERNOM) B '+
         'WHERE A.OFDESID=B.OFDESID(+) AND A.USERNOM=B.USERNOM(+) ) '+
         'GROUP BY OFDESID,OFDESNOM ORDER BY OFDESID'; }

     xSQL:='SELECT OFDESID,OFDESNOM,SUM(NVL(REGTOT,0)) REGTOT,SUM(NVL(TOTAL,0)) TOTAL,SUM(NVL(ASOCUO,0)) ASOCUO,SUM(NVL(CREMTOCOB,0)) CREMTOCOB,SUM(NVL(ASOAPO,0)) ASOAPO,SUM(NVL(TRANSMTO,0)) TRANSMTO,SUM(NVL(ASOFSC,0)) ASOFSC,SUM(NVL(IMP_COB_DEU,0))IMP_COB_DEU FROM  '+
           '(SELECT OFDESID,OFDESNOM,SUM(ASOPAG) REGTOT,SUM(COBRADO)TOTAL, '+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(ASOPAG)  END ASOCUO,'+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(COBRADO) END CREMTOCOB,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(ASOPAG)  END ASOAPO,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(COBRADO) END TRANSMTO,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(ASOPAG)  END ASOFSC,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(COBRADO) END IMP_COB_DEU '+
           'FROM( '+
                 'SELECT ''CUO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(CREMTOCOB) COBRADO ' +
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB '+
                        'FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) '+
                        'GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''APO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(TRANSMTO) COBRADO '+
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
                        'FROM APO301 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
                        'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''FSC'' TIPO,OFI_CREACION OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPÀG,SUM(IMP_COB_DEU) COBRADO '+
                 'FROM ( SELECT A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,A.FOPERAC,A.NROOPE,SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU '+
                        'FROM COB_FSC_PAGOS_AL_FSC A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE FOPERAC BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND EST_COB_COD NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFI_CREACION=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USU_COB_DEU=D.USERID(+) '+
                        'GROUP BY A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,A.ASOID,A.FOPERAC,A.NROOPE ) '+
                 'GROUP BY OFI_CREACION,OFDESNOM,USERNOM  ) '+
            'GROUP BY OFDESID,OFDESNOM,TIPO ORDER BY OFDESID) GROUP BY OFDESID,OFDESNOM ';
   //Final HPC 2011-001_CAJ
   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;Screen.Cursor := crDefault;
  //Inicio HPC 2011-001_CAJ
  //SE DA FORMATO A LOS NUEVOS CAMPOS DE CONSULA DE DEVOLUCION AL FSC
   TNumericField(DM1.cdsHijo.fieldbyname('ASOFSC')).DisplayFormat:='###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('IMP_COB_DEU')).DisplayFormat:='###,###,###.#0';
  //Final HPC 2011-001_CAJ  
   TNumericField(DM1.cdsHijo.fieldbyname('ASOCUO')).DisplayFormat:='###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('CREMTOCOB')).DisplayFormat:='###,###,###.#0';
   TNumericField(DM1.cdsHijo.fieldbyname('ASOAPO')).DisplayFormat:='###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('TRANSMTO')).DisplayFormat:='###,###,###.#0';
   TNumericField(DM1.cdsHijo.fieldbyname('REGTOT')).DisplayFormat:='###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('TOTAL')).DisplayFormat:='###,###,###.#0';
   SumFoot(xSQL);


end;

procedure TfEstaDisticas.FormActivate(Sender: TObject);
begin
  DtpFecIni.Date:=DM1.FechaSys;
  DtpFecFin.Date:=DM1.FechaSys;
//Inicial HPC 2011-001_CAJ
//SE ADICIONA LA FUNCION PARA LIMPIAR EL GRID AL ACTIVAR EL FORMULARIO
  LimpiaGrid;
//Final HPC 2011-001_CAJ
end;

procedure TfEstaDisticas.SumFoot(xSQL: String);
begin
  //Inicial HPC 2011-001_CAJ
  //a la actualizacion de foot se adiciona los campos de FSC
   xSQL:='SELECT SUM(ASOFSC)ASOFSC,SUM(IMP_COB_DEU)IMP_COB_DEU,SUM(ASOCUO) ASOCUO,SUM(CREMTOCOB) CREMTOCOB,SUM(ASOAPO) ASOAPO,SUM(TRANSMTO) TRANSMTO,SUM(REGTOT) REGTOT,SUM(TOTAL) TOTAL FROM ('+xSQL+')';
  //Final HPC 2011-001_CAJ
   DM1.cdsEjecuta.Close;
   DM1.cdsEjecuta.DataRequest(xSQL);
   DM1.cdsEjecuta.Open;
   If DM1.cdsEjecuta.RecordCount=1 Then
      Begin
        dbgMovCaja.ColumnByName('OFDESNOM').FooterValue :='Totales : ';

        //Inicial HPC 2011-001_CAJ
        //SE ADICIONA LOS CALCULO DE FOOT DE DEVOLUCION AL FSC
         dbgMovCaja.ColumnByName('ASOFSC').FooterValue :=DM1.StrSpace(FormatFloat('###,##0',DM1.cdsEjecuta.FieldByName('ASOFSC').AsFloat),10);
         dbgMovCaja.ColumnByName('IMP_COB_DEU').FooterValue :=FormatFloat('###,###.#0',DM1.cdsEjecuta.FieldByName('IMP_COB_DEU').AsFloat);
        //Final   HPC 2011-001_CAJ

        dbgMovCaja.ColumnByName('ASOCUO').FooterValue :=DM1.StrSpace(FormatFloat('###,##0',DM1.cdsEjecuta.FieldByName('ASOCUO').AsFloat),10);
        dbgMovCaja.ColumnByName('CREMTOCOB').FooterValue :=FormatFloat('###,###.#0',DM1.cdsEjecuta.FieldByName('CREMTOCOB').AsFloat);

        dbgMovCaja.ColumnByName('ASOAPO').FooterValue :=DM1.StrSpace(FormatFloat('###,##0',DM1.cdsEjecuta.FieldByName('ASOAPO').AsFloat),10);
        dbgMovCaja.ColumnByName('TRANSMTO').FooterValue :=FormatFloat('###,###.#0',DM1.cdsEjecuta.FieldByName('TRANSMTO').AsFloat);

        dbgMovCaja.ColumnByName('REGTOT').FooterValue :=DM1.StrSpace(FormatFloat('###,##0',DM1.cdsEjecuta.FieldByName('REGTOT').AsFloat),10);
        dbgMovCaja.ColumnByName('TOTAL').FooterValue :=FormatFloat('###,###.#0',DM1.cdsEjecuta.FieldByName('TOTAL').AsFloat);
      End
   Else
      Begin
        dbgMovCaja.ColumnByName('OFDESNOM').FooterValue :='Totales : ';

        //Inicial HPC 2011-001_CAJ
        //SE ADICIONA LOS CALCULO DE FOOT DE DEVOLUCION AL FSC
        dbgMovCaja.ColumnByName('ASOFSC').FooterValue := FormatFloat('###,##0',0);
        dbgMovCaja.ColumnByName('IMP_COB_DEU').FooterValue :=FormatFloat('###,###.#0',0);
        //Final   HPC 2011-001_CAJ
        
        dbgMovCaja.ColumnByName('ASOCUO').FooterValue := FormatFloat('###,##0',0);
        dbgMovCaja.ColumnByName('CREMTOCOB').FooterValue :=FormatFloat('###,###.#0',0);

        dbgMovCaja.ColumnByName('ASOAPO').FooterValue :=FormatFloat('###,##0',0);
        dbgMovCaja.ColumnByName('TRANSMTO').FooterValue :=FormatFloat('###,###.#0',0);

        dbgMovCaja.ColumnByName('REGTOT').FooterValue :=FormatFloat('###,##0',0);
        dbgMovCaja.ColumnByName('TOTAL').FooterValue :=FormatFloat('###,###.#0',0);
      End;

   DM1.cdsEjecuta.Close;


end;

procedure TfEstaDisticas.LimpiaGrid;
var xSQL:String;
begin

   Screen.Cursor := crHourglass;
  //Inicial HPC-2011-001_CAJ
  //CAMBIO POR UN SQL DUAL, ES MAS RAPIDO
  {xSQL:='SELECT OFDESID,OFDESNOM,SUM(ASOCUO) ASOCUO,SUM(CREMTOCOB) CREMTOCOB,SUM(ASOAPO) ASOAPO,SUM(TRANSMTO) TRANSMTO,SUM(REGTOT) REGTOT,SUM(TOTAL) TOTAL FROM ( '+
         'SELECT A.OFDESID,A.OFDESNOM,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB,NVL(ASOAPO,0) ASOAPO, NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL '+
         'FROM ( SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
         'ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, APO101 C,TGE006 D WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+'  '+
         'AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''XX'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID, '+
         'A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,USERNOM ) A, (SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID, '+
         'A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
         'FROM APO301 A,APO110 B, APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND FORPAGOID=''XX'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
         'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,USERNOM) B '+
         'WHERE A.OFDESID=B.OFDESID(+) AND A.USERNOM=B.USERNOM(+) ) '+
         'GROUP BY OFDESID,OFDESNOM ORDER BY OFDESID'; }
   xSQL:='SELECT ''  ''OFDESID,''           ''OFDESNOM,0 ASOFSC,0 IMP_COB_DEU, 0 ASOCUO,0 CREMTOCOB,0 ASOAPO,0 TRANSMTO,0 REGTOT,0 TOTAL FROM DUAL ' ;
   //Final HPC-2011-001_CAJ

   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;Screen.Cursor := crDefault;
  //Inicial HPC-2011-001_CAJ
  //ADICIONO FORMATO A LOS NUEVOS CAMPOS
   TNumericField(DM1.cdsHijo.fieldbyname('ASOFSC')).DisplayFormat      := '###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('IMP_COB_DEU')).DisplayFormat := '###,###,###.#0';
   TNumericField(DM1.cdsHijo.fieldbyname('ASOCUO')).DisplayFormat      := '###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('CREMTOCOB')).DisplayFormat   := '###,###,###.#0';
   TNumericField(DM1.cdsHijo.fieldbyname('ASOAPO')).DisplayFormat      := '###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('TRANSMTO')).DisplayFormat    := '###,###,###.#0';
   TNumericField(DM1.cdsHijo.fieldbyname('REGTOT')).DisplayFormat      := '###,##0';
   TNumericField(DM1.cdsHijo.fieldbyname('TOTAL')).DisplayFormat       := '###,###,###.#0';
   //Final HPC-2011-001_CAJ
   SumFoot(xSQL);


end;

procedure TfEstaDisticas.DtpFecIniChange(Sender: TObject);
begin
  LimpiaGrid;
end;

procedure TfEstaDisticas.DtpFecFinChange(Sender: TObject);
begin
  LimpiaGrid;
end;

procedure TfEstaDisticas.dbgMovCajaDblClick(Sender: TObject);
begin
  If dbgMovCaja.DataSource.DataSet.RecordCount=0 Then Exit;
  Try
    fEstOrigen := TfEstOrigen.create(self);
    fEstOrigen.Caption:='Estadisticas De Ingresos x Origin de Operacisn';
    fEstOrigen.lblOrigen.Caption:=DM1.cdsHijo.FieldByName('OFDESNOM').AsString;
    CargaGrid;
    fEstOrigen.Showmodal;
  Finally
    fEstOrigen.Free;
  End;
end;

procedure TfEstaDisticas.CargaGrid;
var xSQL:String;
begin

   Screen.Cursor := crHourglass;
   //Inicial HPC-2011-001_CAJ
   //CAMBIO LA CONSULTA POR OTRO QUE TOMA LA TABLA DE PAGOS POR DEVOLUCION AL FSC
   {
   xSQL:='SELECT OFDESID,OFDESNOM,USERNOM,ASOCUO,CREMTOCOB,ASOAPO,TRANSMTO,REGTOT,TOTAL FROM (SELECT A.OFDESID,A.OFDESNOM,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB, '+
         'NVL(ASOAPO,0) ASOAPO, NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL '+
         'FROM ( SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB FROM (SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
         'ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
         'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND '+
         'A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
         'ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,USERNOM ) A, (SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID, '+
         'A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO FROM APO301 A,APO110 B, '+
         'APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
         'ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,USERNOM) B WHERE A.OFDESID=B.OFDESID(+) AND A.USERNOM=B.USERNOM(+) ) WHERE OFDESID='+QuotedStr(DM1.cdsHijo.FieldByName('OFDESID').AsString);
    }

     xSQL:='SELECT OFDESID,OFDESNOM,USERNOM,SUM(NVL(REGTOT,0)) REGTOT,SUM(NVL(TOTAL,0)) TOTAL,SUM(NVL(ASOCUO,0)) ASOCUO,'+
           '       SUM(NVL(CREMTOCOB,0)) CREMTOCOB,SUM(NVL(ASOAPO,0)) ASOAPO,SUM(NVL(TRANSMTO,0)) TRANSMTO,SUM(NVL(ASOFSC,0)) ASOFSC,SUM(NVL(IMP_COB_DEU,0))IMP_COB_DEU FROM  '+
           '(SELECT OFDESID,OFDESNOM,USERNOM,SUM(ASOPAG) REGTOT,SUM(COBRADO)TOTAL, '+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(ASOPAG)  END ASOCUO,'+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(COBRADO) END CREMTOCOB,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(ASOPAG)  END ASOAPO,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(COBRADO) END TRANSMTO,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(ASOPAG)  END ASOFSC,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(COBRADO) END IMP_COB_DEU '+
           'FROM( '+
                 'SELECT ''CUO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(CREMTOCOB) COBRADO ' +
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB '+
                        'FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) '+
                        'GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''APO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(TRANSMTO) COBRADO '+
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
                        'FROM APO301 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
                        'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''FSC'' TIPO,OFI_CREACION OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPÀG,SUM(IMP_COB_DEU) COBRADO '+
                 'FROM ( SELECT A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,A.FOPERAC,A.NROOPE,SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU '+
                        'FROM COB_FSC_PAGOS_AL_FSC A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE FOPERAC BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND EST_COB_COD NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFI_CREACION=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USU_COB_DEU=D.USERID(+) '+
                        'GROUP BY A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,A.ASOID,A.FOPERAC,A.NROOPE ) '+
                 'GROUP BY OFI_CREACION,OFDESNOM,USERNOM  ) '+
            ' WHERE OFDESID='+QuotedStr(DM1.cdsHijo.FieldByName('OFDESID').AsString) +
            ' GROUP BY OFDESID,OFDESNOM,USERNOM,TIPO ORDER BY OFDESID ) GROUP BY OFDESID,OFDESNOM,USERNOM ';
  //Final HPC-2011-001_CAJ

   DM1.cdsCtasBco.Close;
   DM1.cdsCtasBco.DataRequest(xSQL);
   DM1.cdsCtasBco.Open; Screen.Cursor := crDefault;
 //Inicial HPC-2011-001_CAJ
 //ADICION LOS FORMATOS A LOS CAMPOS NUEVOS DE DEVOLUCION AL FSC
   TNumericField(DM1.cdsCtasBco.fieldbyname('ASOFSC')).DisplayFormat     :='###,##0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('IMP_COB_DEU')).DisplayFormat:='###,###,###.#0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('ASOCUO')).DisplayFormat     :='###,##0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('CREMTOCOB')).DisplayFormat  :='###,###,###.#0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('ASOAPO')).DisplayFormat     :='###,##0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('TRANSMTO')).DisplayFormat   :='###,###,###.#0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('REGTOT')).DisplayFormat     :='###,##0';
   TNumericField(DM1.cdsCtasBco.fieldbyname('TOTAL')).DisplayFormat      :='###,###,###.#0';
 //Final HPC-2011-001_CA

end;

procedure TfEstaDisticas.BitPrintClick(Sender: TObject);
var xSQL:String;
begin
  If dbgMovCaja.DataSource.DataSet.RecordCount=0 Then Exit;
  If rdbResumen.Checked Then
     Begin
        Screen.Cursor := crHourglass;
     //Inicial HPC-2011-001_CAJ
     //CAMBIO EL SQL ADICIONANDO LA TABLA DE PAGOS DE DEV AL FSC
     {xSQL:='SELECT OFDESID,OFDESNOM,SUM(ASOCUO) ASOCUO,SUM(CREMTOCOB) CREMTOCOB,SUM(ASOAPO) ASOAPO, SUM(TRANSMTO) TRANSMTO,SUM(REGTOT) REGTOT,SUM(TOTAL) TOTAL FROM '+
              '(SELECT A.OFDESID,A.OFDESNOM,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB,NVL(ASOAPO,0) ASOAPO, NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL '+
              'FROM ( SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
              'ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
              'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+'  AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
              'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,USERNOM ) A, '+
              '(SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
              'ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO FROM APO301 A,APO110 B, APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' '+
              'AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
              'ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,USERNOM) B WHERE A.OFDESID=B.OFDESID(+) AND A.USERNOM=B.USERNOM(+) ) GROUP BY OFDESID,OFDESNOM ORDER BY OFDESID ';}

      xSQL:='SELECT OFDESID,OFDESNOM,SUM(NVL(REGTOT,0)) REGTOT,SUM(NVL(TOTAL,0)) TOTAL,SUM(NVL(ASOCUO,0)) ASOCUO,SUM(NVL(CREMTOCOB,0)) CREMTOCOB,SUM(NVL(ASOAPO,0)) ASOAPO,SUM(NVL(TRANSMTO,0)) TRANSMTO,SUM(NVL(ASOFSC,0)) ASOFSC,SUM(NVL(IMP_COB_DEU,0))IMP_COB_DEU FROM  '+
            '(SELECT OFDESID,OFDESNOM,SUM(ASOPAG) REGTOT,SUM(COBRADO)TOTAL, '+
            '  CASE WHEN TIPO=''CUO'' THEN SUM(ASOPAG)  END ASOCUO,'+
            '  CASE WHEN TIPO=''CUO'' THEN SUM(COBRADO) END CREMTOCOB,'+
            '  CASE WHEN TIPO=''APO'' THEN SUM(ASOPAG)  END ASOAPO,'+
            '  CASE WHEN TIPO=''APO'' THEN SUM(COBRADO) END TRANSMTO,'+
            '  CASE WHEN TIPO=''FSC'' THEN SUM(ASOPAG)  END ASOFSC,'+
            '  CASE WHEN TIPO=''FSC'' THEN SUM(COBRADO) END IMP_COB_DEU '+
            'FROM( '+
                   'SELECT ''CUO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(CREMTOCOB) COBRADO ' +
                   'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB '+
                        'FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) '+
                        'GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) '+
                  'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                  'Union all '+
                  'SELECT ''APO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(TRANSMTO) COBRADO '+
                  'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
                        'FROM APO301 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
                        'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) '+
                  'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                  'Union all '+
                  'SELECT ''FSC'' TIPO,OFI_CREACION OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPÀG,SUM(IMP_COB_DEU) COBRADO '+
                  'FROM ( SELECT A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,A.FOPERAC,A.NROOPE,SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU '+
                        'FROM COB_FSC_PAGOS_AL_FSC A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE FOPERAC BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND EST_COB_COD NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFI_CREACION=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USU_COB_DEU=D.USERID(+) '+
                        'GROUP BY A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,A.ASOID,A.FOPERAC,A.NROOPE ) '+
                  'GROUP BY OFI_CREACION,OFDESNOM,USERNOM  ) '+
             'GROUP BY OFDESID,OFDESNOM,TIPO ORDER BY OFDESID) GROUP BY OFDESID,OFDESNOM ';
     //Final HPC-2011-001_CAJ
         DM1.cdsQry6.Close;
         DM1.cdsQry6.DataRequest(xSQL);
         DM1.cdsQry6.Open; Screen.Cursor := crDefault;
         If DM1.cdsQry6.RecordCount>0 Then
            Begin
              Titulos01.Caption:='RESUMEN DE COBRANZA EFECTUADA EN EFECTIVO';
              Titulos02.Caption:='DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date);
              rpeResumen.Print;
              rpeResumen.Cancel;
            End;

     End;

  If rdbDetalle.Checked Then
     Begin
     Screen.Cursor := crHourglass;
    //INICIO HPC 2011_001_CAJ
    //SE CAMBIA EL SQL DE CONSULTA ADICIONANDO LA NUEVA TABLA DE PAGOS DE DEV AL FSC
    { xSQL:='SELECT OFDESID,OFDESNOM,USERNOM,ASOCUO,CREMTOCOB,ASOAPO, TRANSMTO,REGTOT,TOTAL FROM (SELECT A.OFDESID,A.OFDESNOM,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB,NVL(ASOAPO,0) ASOAPO, '+
           'NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL FROM ( SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB '+
           'FROM (SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, '+
           'APO101 C,TGE006 D WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+'  AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
           'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,USERNOM ) A, '+
           '(SELECT OFDESID,OFDESNOM,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
           'FROM APO301 A,APO110 B, APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
           'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,USERNOM) B '+
           'WHERE A.OFDESID=B.OFDESID(+) AND A.USERNOM=B.USERNOM(+) ) ';}


     xSQL:='SELECT OFDESID,OFDESNOM,USERNOM,SUM(NVL(REGTOT,0)) REGTOT,SUM(NVL(TOTAL,0)) TOTAL,SUM(NVL(ASOCUO,0)) ASOCUO,'+
           '       SUM(NVL(CREMTOCOB,0)) CREMTOCOB,SUM(NVL(ASOAPO,0)) ASOAPO,SUM(NVL(TRANSMTO,0)) TRANSMTO,SUM(NVL(ASOFSC,0)) ASOFSC,SUM(NVL(IMP_COB_DEU,0))IMP_COB_DEU FROM  '+
           '(SELECT OFDESID,OFDESNOM,USERNOM,SUM(ASOPAG) REGTOT,SUM(COBRADO)TOTAL, '+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(ASOPAG)  END ASOCUO,'+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(COBRADO) END CREMTOCOB,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(ASOPAG)  END ASOAPO,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(COBRADO) END TRANSMTO,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(ASOPAG)  END ASOFSC,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(COBRADO) END IMP_COB_DEU '+
           'FROM( '+
                 'SELECT ''CUO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(CREMTOCOB) COBRADO ' +
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB '+
                        'FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) '+
                        'GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''APO'' TIPO,OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPAG,SUM(TRANSMTO) COBRADO '+
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
                        'FROM APO301 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
                        'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) '+
                 'GROUP BY OFDESID,OFDESNOM,USERNOM '+
                 'Union all '+
                 'SELECT ''FSC'' TIPO,OFI_CREACION OFDESID,OFDESNOM,USERNOM,COUNT(1) ASOPÀG,SUM(IMP_COB_DEU) COBRADO '+
                 'FROM ( SELECT A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,A.FOPERAC,A.NROOPE,SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU '+
                        'FROM COB_FSC_PAGOS_AL_FSC A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE FOPERAC BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND EST_COB_COD NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFI_CREACION=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USU_COB_DEU=D.USERID(+) '+
                        'GROUP BY A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,A.ASOID,A.FOPERAC,A.NROOPE ) '+
                 'GROUP BY OFI_CREACION,OFDESNOM,USERNOM  ) '+
            ' WHERE OFDESID='+QuotedStr(DM1.cdsHijo.FieldByName('OFDESID').AsString) +
            ' GROUP BY OFDESID,OFDESNOM,USERNOM,TIPO ORDER BY OFDESID) GROUP BY OFDESID,OFDESNOM,USERNOM ';

      //FINAL HPC 2011_001_CAJ
         DM1.cdsQry6.Close;
         DM1.cdsQry6.DataRequest(xSQL);
         DM1.cdsQry6.Open; Screen.Cursor := crDefault;
         If DM1.cdsQry6.RecordCount>0 Then
            Begin
              Titulo02.Caption:='EFECTUADA DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date);
              RepDeta.Print;
              RepDeta.Cancel;
            End;
     End;

end;

procedure TfEstaDisticas.BitDiaClick(Sender: TObject);
var xSQL:String;
begin
    If dbgMovCaja.DataSource.DataSet.RecordCount=0 Then Exit;
    Screen.Cursor := crHourglass;
    //INICIO HPC 2011_001_CAJ
    //SE CAMBIA EL SQL DE CONSULTA ADICIONANDO LA NUEVA TABLA DE PAGOS DE DEV AL FSC
      {xSQL:='SELECT OFDESID,OFDESNOM,CREFPAG,SUM(ASOCUO) ASOCUO,SUM(CREMTOCOB) CREMTOCOB,SUM(ASOAPO) ASOAPO, SUM(TRANSMTO) TRANSMTO,SUM(REGTOT) REGTOT,SUM(TOTAL) TOTAL FROM '+
          '(SELECT A.OFDESID,A.OFDESNOM,A.CREFPAG,A.USERNOM,NVL(ASOCUO,0) ASOCUO,NVL(CREMTOCOB,0) CREMTOCOB,NVL(ASOAPO,0) ASOAPO, NVL(TRANSMTO,0) TRANSMTO,NVL(ASOCUO,0)+NVL(ASOAPO,0) REGTOT,NVL(CREMTOCOB,0)+NVL(TRANSMTO,0) TOTAL '+
          'FROM (SELECT OFDESID,OFDESNOM,CREFPAG,USERNOM,COUNT(*) ASOCUO,SUM(CREMTOCOB) CREMTOCOB FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, '+
          'ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM CRE310 A,APO110 B, APO101 C,TGE006 D WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+'  AND CREESTID NOT IN (''04'',''13'') AND '+
          'FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
          'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,CREFPAG,CREDOCPAG ) GROUP BY OFDESID,OFDESNOM,CREFPAG,USERNOM ) A, '+
          '( SELECT OFDESID,OFDESNOM,TRANSFOPE,USERNOM,COUNT(*) ASOAPO,SUM(TRANSMTO) TRANSMTO FROM (SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
          'FROM APO301 A,APO110 B, APO101 C,TGE006 D WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
          'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) GROUP BY OFDESID,OFDESNOM,TRANSFOPE,USERNOM ) B '+
          'WHERE A.OFDESID=B.OFDESID(+) AND  A.CREFPAG=B.TRANSFOPE AND  A.USERNOM=B.USERNOM(+) ) GROUP BY OFDESID,OFDESNOM,CREFPAG ORDER BY OFDESID '; }


     xSQL:='SELECT OFDESID,OFDESNOM,CREFPAG,SUM(NVL(REGTOT,0)) REGTOT,SUM(NVL(TOTAL,0)) TOTAL,SUM(NVL(ASOCUO,0)) ASOCUO,'+
           '       SUM(NVL(CREMTOCOB,0)) CREMTOCOB,SUM(NVL(ASOAPO,0)) ASOAPO,SUM(NVL(TRANSMTO,0)) TRANSMTO,SUM(NVL(ASOFSC,0)) ASOFSC,SUM(NVL(IMP_COB_DEU,0))IMP_COB_DEU FROM  '+
           '(SELECT OFDESID,OFDESNOM,CREFPAG,SUM(ASOPAG) REGTOT,SUM(COBRADO)TOTAL, '+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(ASOPAG)  END ASOCUO,'+
           '  CASE WHEN TIPO=''CUO'' THEN SUM(COBRADO) END CREMTOCOB,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(ASOPAG)  END ASOAPO,'+
           '  CASE WHEN TIPO=''APO'' THEN SUM(COBRADO) END TRANSMTO,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(ASOPAG)  END ASOFSC,'+
           '  CASE WHEN TIPO=''FSC'' THEN SUM(COBRADO) END IMP_COB_DEU '+
           'FROM( '+
                 'SELECT ''CUO'' TIPO,OFDESID,OFDESNOM,CREFPAG,COUNT(1) ASOPAG,SUM(CREMTOCOB) COBRADO ' +
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG,SUM(NVL(CREMTOCOB,0)) CREMTOCOB '+
                        'FROM CRE310 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE CREFPAG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND CREESTID NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) '+
                        'GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,CREFPAG,CREDOCPAG ) '+
                 'GROUP BY OFDESID,OFDESNOM,CREFPAG '+
                 'Union all '+
                 'SELECT ''APO'' TIPO,OFDESID,OFDESNOM,CREFPAG,COUNT(1) ASOPAG,SUM(TRANSMTO) COBRADO '+
                 'FROM ( SELECT A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE CREFPAG,SUM(NVL(TRANSMTO,0)) TRANSMTO '+
                        'FROM APO301 A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE TRANSFOPE BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND FORPAGOID=''02'' AND A.OFDESID=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) '+
                        'AND A.UPROID=C.UPROID(+) AND A.USUARIO=D.USERID(+) GROUP BY A.OFDESID,B.OFDESNOM,A.USUARIO,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM, ASOID,TRANSNOPE,TRANSFOPE ) '+
                 'GROUP BY OFDESID,OFDESNOM,CREFPAG '+
                 'Union all '+
                 'SELECT ''FSC'' TIPO,OFI_CREACION OFDESID,OFDESNOM,CREFPAG,COUNT(1) ASOPÀG,SUM(IMP_COB_DEU) COBRADO '+
                 'FROM ( SELECT A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,ASOID,A.FOPERAC CREFPAG,A.NROOPE,SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU '+
                        'FROM COB_FSC_PAGOS_AL_FSC A,APO110 B, APO101 C,TGE006 D '+
                        'WHERE FOPERAC BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' AND EST_COB_COD NOT IN (''04'',''13'') AND FORPAGID=''02'' AND A.OFI_CREACION=B.OFDESID(+) AND A.USEID=C.USEID(+) AND A.UPAGOID=C.UPAGOID(+) AND A.UPROID=C.UPROID(+) AND A.USU_COB_DEU=D.USERID(+) '+
                        'GROUP BY A.OFI_CREACION,B.OFDESNOM,A.USU_COB_DEU,D.USERNOM,A.UPROID,A.UPROID,A.UPAGOID,A.USEID,C.USENOM,A.ASOID,A.FOPERAC,A.NROOPE ) '+
                 'GROUP BY OFI_CREACION,OFDESNOM,CREFPAG  ) '+
            ' WHERE OFDESID='+QuotedStr(DM1.cdsHijo.FieldByName('OFDESID').AsString) +
            ' GROUP BY OFDESID,OFDESNOM,CREFPAG,TIPO ORDER BY OFDESID) GROUP BY OFDESID,OFDESNOM,CREFPAG  ';

  //FINAL HPC 2011_001_CAJ
     DM1.cdsQry2.Close;
     DM1.cdsQry2.DataRequest(xSQL);
     DM1.cdsQry2.Open;Screen.Cursor := crDefault;
     If DM1.cdsQry2.RecordCount > 0 Then
        Begin
          zTitulo02.Caption:='DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date);
          RpDiario.Print;
          RpDiario.Cancel;
        End;
        DM1.cdsQry2.Close;

end;

procedure TfEstaDisticas.BitExportaClick(Sender: TObject);
begin
// Inicio: HPP_201101_CAJ por EALVA
// Memorándum 013-2010-DM-CB - SAR2010-013 - DAD- ????
// Exportar estadisticas de ingresos
If dbgMovCaja.DataSource.DataSet.RecordCount > 0 Then
   Begin
      DM1.ExportaGridExcel(dbgMovCaja,'Est_Ingresos');
   End;
// Fin: HPP_201101_CAJ por EALVA
end;

end.

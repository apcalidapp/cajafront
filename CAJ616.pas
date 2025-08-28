unit CAJ616;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ616.pas
// Formulario              : FEgrEfec
// Fecha de Creación       : 20/09/2012
// Autor                   : Hugo Noriega
// Objetivo                : Egresos de Efectivo de caja
////////////////////////////////////////////////////////////////////////

// Actualizaciones :
// HPC_201210_CAJ  : 20/09/2012 : Reporte de Egresos de Efectivo de caja
// DPP_201210_CAJ  : Se realiza el pase a producción a partir del HPC_201210_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ppDB, ppDBPipe, ppEndUsr, ppParameter, ppBands, ppClass,
  ppCtrls, ppVar, ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport,
  StdCtrls, Buttons, wwdbdatetimepicker;

type
  TFEgrEfec = class(TForm)
    Label2: TLabel;
    Label3: TLabel;
    dtpFecha: TwwDBDateTimePicker;
    dtpHasta: TwwDBDateTimePicker;
    bbtnCobEfe: TBitBtn;
    Label1: TLabel;
    ppr1: TppReport;
    ppParameterList1: TppParameterList;
    ppd1: TppDesigner;
    ppdb1: TppDBPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppDBText9: TppDBText;
    ppLabel15: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLine22: TppLine;
    ppLabel16: TppLabel;
    ppLine26: TppLine;
    ppLabel17: TppLabel;
    ppLabel19: TppLabel;
    ppLabel18: TppLabel;
    ppLine1: TppLine;
    ppLine10: TppLine;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLine20: TppLine;
    ppLabel25: TppLabel;
    ppLabel21: TppLabel;
    ppLabel26: TppLabel;
    ppLine34: TppLine;
    ppDetailBand1: TppDetailBand;
    ppsE: TppShape;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine12: TppLine;
    ppLine21: TppLine;
    ppLine23: TppLine;
    ppDBText10: TppDBText;
    ppLine27: TppLine;
    ppdbEstado: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppLine11: TppLine;
    ppLine14: TppLine;
    ppDBText3: TppDBText;
    ppDBText5: TppDBText;
    ppLine35: TppLine;
    ppSummaryBand1: TppSummaryBand;
    ppShape2: TppShape;
    ppDBCalc1: TppDBCalc;
    ppLabel1: TppLabel;
    ppDBCalc3: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppLine29: TppLine;
    ppLine30: TppLine;
    ppLabel20: TppLabel;
    ppDBCalc6: TppDBCalc;
    ppLine25: TppLine;
    ppLine28: TppLine;
    ppLine32: TppLine;
    ppLine33: TppLine;
    ppDBCalc2: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppLine36: TppLine;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLine2: TppLine;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine24: TppLine;
    procedure bbtnCobEfeClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ppDetailBand1BeforePrint(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FEgrEfec: TFEgrEfec;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFEgrEfec.bbtnCobEfeClick(Sender: TObject);
var
   xSQL, cOfi : String;
   dSum   : Double;
   nCon   : Integer;
   cFecha : String;
begin
   if dtpFecha.Date>Date then
   begin
      ShowMessage('Mensaje : No se puede procesar Fechas Futuras. La Fecha Maxima es '+DateToStr(Date)+'...');
      Exit;
   end;

   if dtpHasta.Date>Date then
   begin
      ShowMessage('Mensaje : No se puede procesar Fechas Futuras. La Fecha Maxima es '+DateToStr(Date)+'...');
      Exit;
   end;

   if dtpFecha.Date>dtpHasta.Date then
   begin
      ShowMessage('Mensaje : Fecha de Inicio NO puede ser mayor a Fecha Final ...');
      Exit;
   end;

   if dtpFecha.Text=dtpHasta.Text then
   begin
      cFecha:='Fecha '+dtpFecha.Text;
      ppsE.Visible:=True;
      ppdbEstado.Visible:=True;
   end
   else
   begin
      cFecha:='Desde '+dtpFecha.Text+' Hasta '+dtpHasta.Text;
      ppsE.Visible:=False;
      ppdbEstado.Visible:=False;
   end;

   Screen.Cursor:=crHourGlass;

   xSQL:='SELECT '''+cFecha+''' FECHA, A.OFDESID, A.USUARIO, '
        +  'NVL(B.ASO_CRE,0) ASO_CRE, NVL(C.ASO_CUO,0) ASO_CUO, '
        +  'NVL(B.IMPCREEFE,0) IMPCREEFE, NVL(C.IMPDEVCUO,0) IMPDEVCUO, '
        +  'NVL(D.IMPDEVAPO,0) IMPDEVAPO, NVL(E.IMPDEVFSC,0) IMPDEVFSC, '
        +  'NVL(F.IMPMOVSOL,0) IMPMOVSOL, NVL(F.IMPSERSOL,0) IMPSERSOL, '
        +  'NVL(F.IMPMOVSOL,0) + NVL(F.IMPSERSOL,0) IMPMOVSERSOL, '
        +  'NVL(F.IMPSERDOL,0) IMPSERDOL, G.OFDESNOM, H.USERNOM, '

        +  'NVL(B.IMPCREEFE,0) + NVL(C.IMPDEVCUO,0) + NVL(D.IMPDEVAPO,0) + '
        +  'NVL(E.IMPDEVFSC,0) + NVL(F.IMPMOVSOL,0) IMP_TOTAL, '

        +  '100000000-( NVL(B.IMPCREEFE,0) + NVL(C.IMPDEVCUO,0) + NVL(D.IMPDEVAPO,0) + '
        +  'NVL(E.IMPDEVFSC,0) + NVL(F.IMPMOVSOL,0) ) IMP_TOT_GEN, '

        +  'CASE WHEN J.USUARIO IS NOT NULL THEN ''C'' ELSE ''A'' END ESTADO, '
        +  'CASE WHEN J.USUARIO IS NOT NULL THEN 0 ELSE 1 END CERRAR, '
        +  '0.00 NUMERO, 0.00 IMP_SUM, 0.00 SUM_GEN '
        +'FROM '
        +  '( SELECT OFDESID, USUARIO FROM  CAJ_CON_APE_CIE '
        +    'WHERE FECTRANS>='''+dtpFecha.Text+''' AND FECTRANS<='''+dtpHasta.Text+''' '
        +    'GROUP BY OFDESID, USUARIO ) A, '
        // DESEMBOLSO DE CREDITOS
        +  '( SELECT usuario, OFDESID, SUM( NVL(IMPCREEFE,0) ) IMPCREEFE, SUM(numreg) ASO_CRE FROM '
        +     '( select usuario, CODOFI OFDESID, asoid, SUM( NVL(MONTOSOL,0) ) IMPCREEFE, 1 numreg from DESEFE '
        +       'where fecpago>='''+dtpFecha.Text+''' and fecpago<='''+dtpHasta.Text+''' AND ANULADO<>''S'' AND FLGDES=''S'' '
        +       'GROUP BY USUARIO, CODOFI, asoid '
        +     ') '
        +    'GROUP BY USUARIO, OFDESID ) B, '
        // DEVOLUCION DE CUOTAS
        +  '( select usuario, OFDESID, SUM( NVL(IMPDEVCUO,0) ) IMPDEVCUO, SUM(numreg) ASO_CUO FROM '
        +     '( select usuario, CODOFI OFDESID, SUM( NVL(MONTOSOL,0) ) IMPDEVCUO, 1 numreg from DES_DEV_EFE '
        +       'where FECDES>='''+dtpFecha.Text+''' and FECDES<='''+dtpHasta.Text+''' AND ANULADO<>''S'' AND FLGDES=''S'' '
        +       'GROUP BY USUARIO, CODOFI, asoid '
        +     ') '
        +    'GROUP BY USUARIO, OFDESID ) C, '
        // DEVOLUCION DE APORTES
        +  '( select usuario, CODOFI OFDESID, SUM( NVL(MONTOSOL,0) ) IMPDEVAPO '
        +    'from DES_DEV_APO_EFE '
        +    'where FECDES>='''+dtpFecha.Text+''' and FECDES<='''+dtpHasta.Text+''' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' '
        +    'GROUP BY USUARIO, CODOFI ) D, '
        // DEVOLUCION DEL FSC
        +  '( select usuario, CODOFI OFDESID, SUM( NVL(MONTOSOL,0) ) IMPDEVFSC '
        +    'from COB_DEV_EXC_FSC '
        +    'where FECDES>='''+dtpFecha.Text+''' and FECDES<='''+dtpHasta.Text+''' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' '
        +    'GROUP BY USUARIO, CODOFI ) E, '
        // SERVICIOS
        +  '( SELECT USUPAGO USUARIO, ''01'' OFDESID, NVL(SUM(IMPMOVSOL), 0) IMPMOVSOL, NVL(SUM(IMPSERSOL), 0) IMPSERSOL, NVL(SUM(IMPSERDOL), 0) IMPSERDOL '
        +    'FROM ( SELECT A.CIAID, A.NUMERO, B.MONPAG IMPMOVSOL, 0 IMPSERSOL, 0 IMPSERDOL, TRUNC(B.FECPAGO) FECPAGO, B.USUPAGO '
        +           'FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B '
        +           'WHERE A.CIAID = B.CIAID(+) AND A.NUMERO = B.NUMERO(+) '
        +             'AND TRUNC(A.FECPAGO)>='''+dtpFecha.Text+''' and TRUNC(A.FECPAGO)<='''+dtpHasta.Text+''' '
        +             'AND B.MONPAG > 0 '
        +           'UNION ALL '
        +           'SELECT CIAID, CCNODOC, 0 IMPMOVSOL, '
        +             'CASE WHEN A.TMONID = ''N'' AND A.NCOESTADO = ''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERSOL, '
        +             'CASE WHEN A.TMONID = ''D'' AND A.NCOESTADO = ''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERDOL, '
        +             'A.CCFEMIS, A.NCOUSER '
        +           'FROM CXC303 A '
        +           'WHERE A.CIAID=''02'' AND A.NCOESTADO in (''C'') AND CCFEMIS>='''+dtpFecha.Text+''' AND CCFEMIS<='''+dtpHasta.Text+''' '
        +         ') '
        +    'GROUP BY USUPAGO ) F, '
        +   'APO110 G, TGE006 H, '
        +  '(SELECT USUARIO, OFDESID FROM CAJA902 WHERE FECTRANS>='''+dtpFecha.Text+''' AND FECTRANS<='''+dtpHasta.Text+''' GROUP BY USUARIO, OFDESID ) J '
        +'WHERE A.USUARIO=B.USUARIO(+) AND A.OFDESID=B.OFDESID(+) '
        +  'AND A.USUARIO=C.USUARIO(+) AND A.OFDESID=C.OFDESID(+) '
        +  'AND A.USUARIO=D.USUARIO(+) AND A.OFDESID=D.OFDESID(+) '
        +  'AND A.USUARIO=E.USUARIO(+) AND A.OFDESID=E.OFDESID(+) '
        +  'AND A.USUARIO=F.USUARIO(+) AND A.OFDESID=F.OFDESID(+) '
        +  'AND A.OFDESID=G.OFDESID(+) '
        +  'AND A.USUARIO=H.USERID(+)  '
        +  'AND A.USUARIO=J.USUARIO(+) AND A.OFDESID=J.OFDESID(+) '
        +'ORDER BY A.OFDESID, A.USUARIO';

   DM1.cdsConsulta.Close;
   DM1.cdsConsulta.DataRequest( xSQL );
   DM1.cdsConsulta.Open;

   if DM1.cdsConsulta.RecordCount<=0 then
   begin
      Screen.Cursor:=crDefault;
      ShowMessage('Mensaje : No Existe Información para la Fecha Selecionada...');
      Exit;
   end;

   DM1.cdsConsulta.indexfieldnames:='OFDESNOM;IMP_TOT_GEN';

   nCon:=1;
   dSum:=0;
   DM1.cdsConsulta.first;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   while not DM1.cdsConsulta.Eof do
   begin
      DM1.cdsConsulta.Edit;
      dSum:=dSum+DM1.cdsConsulta.FieldByName('IMP_TOTAL').AsFloat;
      DM1.cdsConsulta.Next;
      if (cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString) OR (DM1.cdsConsulta.Eof) then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        if not DM1.cdsConsulta.Eof then
           DM1.cdsConsulta.Prior;
        DM1.cdsConsulta.Edit;
        DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat:=dSum;
        DM1.cdsConsulta.Next;
        dSum:=0;
        nCon:=nCon+1;
      end;
   end;

   DM1.cdsConsulta.Last;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   dSum:=DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat;
   while not DM1.cdsConsulta.Bof do
   begin
      DM1.cdsConsulta.Edit;
      DM1.cdsConsulta.FieldByName('SUM_GEN').AsFloat:=100000000-dSum;
      DM1.cdsConsulta.Prior;
      if cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        dSum:=DM1.cdsConsulta.FieldByName('IMP_SUM').AsFloat;
      end;
   end;

   DM1.cdsConsulta.indexfieldnames:='SUM_GEN;OFDESNOM;IMP_TOT_GEN';

   nCon:=1;
   DM1.cdsConsulta.first;
   cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
   while not DM1.cdsConsulta.Eof do
   begin
      DM1.cdsConsulta.Edit;
      DM1.cdsConsulta.FieldByName('NUMERO').AsFloat:=nCon;
      DM1.cdsConsulta.Next;
      if (cOfi<>DM1.cdsConsulta.FieldByName('OFDESNOM').AsString) OR (DM1.cdsConsulta.Eof) then
      begin
        cOfi:=DM1.cdsConsulta.FieldByName('OFDESNOM').AsString;
        nCon:=nCon+1;
      end;
   end;

   Screen.Cursor:=crDefault;
   ppr1.Print
   //ppd1.ShowModal;

end;

procedure TFEgrEfec.FormActivate(Sender: TObject);
begin
  dtpFecha.Date:=DM1.FechaSys;
  dtpHasta.Date:=DM1.FechaSys;
end;

procedure TFEgrEfec.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.cdsConsulta.Close;
end;

procedure TFEgrEfec.ppDetailBand1BeforePrint(Sender: TObject);
begin
  if DM1.cdsConsulta.FieldByName('ESTADO').AsString='A' then
     ppsE.Brush.Color:=clLime
  else
     ppsE.Brush.Color:=clRed;
end;

procedure TFEgrEfec.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If key=#13 Then
   begin
      key:=#0;
      perform(CM_DialogKey,VK_TAB,0);
   end;
end;

end.

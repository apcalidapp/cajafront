unit CAJ302;
// Inicio Uso Estándares: 01/08/2011
// Unidad               : CAJ302
// Formulario           : fSupControl
// Fecha de Creación    : 11/04/2014
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Supervisión y Control de Cajas
//
// Actualizaciones      :
// SPP_201401_CAJ       : Se realiza el pase a producción a partir del HPC_201401_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ComCtrls, Buttons, ExtCtrls,
  Mask, wwdbedit, Wwdbspin, db, TeeProcs, TeEngine, Chart, DbChart,
  Series,
  wwClient, Spin, wwdblook, ppComm, ppRelatv,
  ppProd, ppClass, ppReport, ppPrnabl, ppCtrls, ppBands, ppCache, fcLabel,
  Menus, jpeg,
  BubbleCh, CheckLst, fcButton, fcImgBtn,
  fcShapeBtn;


type
  TfSupControl = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    pnlBotones: TPanel;
    Label6: TLabel;
    PageControl2: TPageControl;
    TabSheet4: TTabSheet;
    Panel1: TPanel;
    Label4: TLabel;
    dbsAnoIni01: TwwDBSpinEdit;
    dbsMesIni01: TwwDBSpinEdit;
    lblNomMes01: TLabel;
    Label5: TLabel;
    dbsAnoIni02: TwwDBSpinEdit;
    dbsMesIni02: TwwDBSpinEdit;
    lblNomMes02: TLabel;
    BitMostrar03: TBitBtn;
    z2bbtnSalir: TfcShapeBtn;
    Panel2: TPanel;
    Label3: TLabel;
    DtpFecDia: TDateTimePicker;
    BitMostrar01: TBitBtn;
    lbl01: TLabel;
    Shape3: TShape;
    Label11: TLabel;
    Shape2: TShape;
    Label9: TLabel;
    Shape1: TShape;
    Label10: TLabel;
    Label8: TLabel;
    Panel3: TPanel;
    dbgPag01b: TwwDBGrid;
    Panel4: TPanel;
    dbgPag01a: TwwDBGrid;
    Panel5: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    DtpFecIni: TDateTimePicker;
    DtpFecFin: TDateTimePicker;
    BitMostrar02: TBitBtn;
    Panel6: TPanel;
    dbgPag02a: TwwDBGrid;
    dbgPag02c: TwwDBGrid;
    Panel7: TPanel;
    Panel8: TPanel;
    dbgPag02b: TwwDBGrid;
    Panel9: TPanel;
    chkValores: TCheckBox;
    BitBarraV: TSpeedButton;
    BitLinea: TSpeedButton;
    BitBarraH: TSpeedButton;
    rdb01: TRadioButton;
    rdb02: TRadioButton;
    dbgPag03a: TwwDBGrid;
    Splitter1: TSplitter;
    Label7: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    BitExporta: TBitBtn;
    ScrollBox1: TScrollBox;
    DBChart01: TDBChart;
    Shape4: TShape;
    Shape5: TShape;
    Shape6: TShape;
    Shape7: TShape;
    lblSerie01: TLabel;
    lblSerie02: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure BitMostrar01Click(Sender: TObject);
    procedure dbsMesIni01Change(Sender: TObject);
    procedure dbsMesIni02Change(Sender: TObject);
    procedure dbsMesIni01KeyPress(Sender: TObject; var Key: Char);
    procedure dbsMesIni02KeyPress(Sender: TObject; var Key: Char);
    procedure BitMostrar02Click(Sender: TObject);
    procedure BitMostrar03Click(Sender: TObject);
    procedure dbgPag01bDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure chkValoresClick(Sender: TObject);
    procedure rdbGraf01Click(Sender: TObject);
    procedure rdbGraf02Click(Sender: TObject);
    procedure rdbGraf03Click(Sender: TObject);
    procedure BitLineaClick(Sender: TObject);
    procedure BitBarraVClick(Sender: TObject);
    procedure BitBarraHClick(Sender: TObject);
    procedure DBChart01MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure rdb01Click(Sender: TObject);
    procedure rdb02Click(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
    procedure DtpFecDiaChange(Sender: TObject);
    procedure DtpFecIniChange(Sender: TObject);
    procedure DtpFecFinChange(Sender: TObject);
    procedure dbsAnoIni01Change(Sender: TObject);
    procedure dbsAnoIni02Change(Sender: TObject);
  private
    { Private declarations }
    Procedure CreaGrafico(xTipoGrafico : Integer; xCds : TwwClientDataSet; xChart : TDBChart; xMens01, xMens02, xMstSerie : String);
    Procedure MostrarValoresMouse(Sender : TObject; Shift : TShiftState; X, Y : Integer; xChart : TDBChart; xMon, xCan : String);
    Procedure Limpia01;
    Procedure Limpia02;
    Procedure Limpia03; 
  public
    { Public declarations }
  end;

var
  fSupControl: TfSupControl;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfSupControl.FormActivate(Sender: TObject);
begin
  DtpFecIni.Date:= StrToDate('01/'+Copy(DateToStr(DM1.FechaSys),4,7));
  DtpFecFin.Date:=DM1.FechaSys;
  DtpFecDia.Date:=DM1.FechaSys;
  dbsAnoIni01.Value := StrToInt(Copy(DateToStr(DM1.FechaSys), 7, 4));
  dbsMesIni01.Value := StrToInt(Copy(DateToStr(DM1.FechaSys), 4, 2))-1;
  lblNomMes01.Caption := DM1.DesMes(StrToInt(dbsMesIni01.Text), 'N');
  dbsAnoIni02.Value := StrToInt(Copy(DateToStr(DM1.FechaSys), 7, 4));
  dbsMesIni02.Value := StrToInt(Copy(DateToStr(DM1.FechaSys), 4, 2));
  lblNomMes02.Caption := DM1.DesMes(StrToInt(dbsMesIni02.Text), 'N');
  PageControl1.ActivePageIndex:=0;
  PageControl2.ActivePageIndex:=0;
  BitMostrar01.OnClick(BitMostrar01);
  lblSerie01.Caption:=Trim(lblNomMes01.Caption)+'-'+dbsAnoIni01.Text;
  lblSerie02.Caption:=Trim(lblNomMes02.Caption)+'-'+dbsAnoIni02.Text;

end;

procedure TfSupControl.BitMostrar01Click(Sender: TObject);
var xSQL:String;
    xGrid01,xGrid02,xGrid03,xGrid04,xGrid05:Currency;
    xOf1,xOf2,xOf3:Integer;
begin
    Screen.Cursor:=crHourGlass;
    xSQL:='SELECT ORIOPE,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM   '+
          '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES,    '+
          'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
          'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
          'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE FREG='+QuotedStr(DateToStr(DtpFecDia.Date))+' AND '+
          'CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
          'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
          'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
          'GROUP BY ORIOPE ORDER BY PAGADO DESC';
    DM1.cdsPag01a.Close;
    DM1.cdsPag01a.DataRequest(xSQL);
    DM1.cdsPag01a.Open;
    TNumericField(DM1.cdsPag01a.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01a.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
    xGrid01:=0; xGrid02:=0;
    DM1.cdsPag01a.First;
    While Not DM1.cdsPag01a.Eof Do
    Begin
       xGrid01:=xGrid01 + DM1.cdsPag01a.fieldbyname('PAGADO').AsCurrency;
       xGrid02:=xGrid02 + DM1.cdsPag01a.fieldbyname('DEUDORES').AsCurrency;
       DM1.cdsPag01a.Next;
    End;
    DM1.cdsPag01a.First;
    dbgPag01a.ColumnByName('ORIOPE').FooterValue := 'Totales';
    dbgPag01a.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid02, ffNumber, 10, 0);
    dbgPag01a.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid01, ffNumber, 15, 2);



    xSQL:='SELECT X.OFDESID,OFDESNOM,NVL(APERTURA,''00:00:00'') APERTURA,CIERRE,ING_CUOTAS, '+
          'ING_APORTES,DESEMBOLSOS,NVL(ESTADO,''N'') ESTADO '+
          'FROM APO110 X, '+
          '(SELECT A.OFDESID,A.USUARIO, '+
          'TO_CHAR(FAPERTURA,''HH24:MI:SS'') APERTURA, '+
          'TO_CHAR(FECREG,''HH24:MI:SS'') CIERRE, '+
          'MONCUOT ING_CUOTAS, '+
          'MONAPOR ING_APORTES,MONDESEM DESEMBOLSOS,     '+
          'CASE WHEN FECREG IS NOT NULL THEN ''C'' ELSE ''A'' END ESTADO '+
          'FROM CAJ_CON_APE_CIE A,CAJA902 B '+
          'WHERE A.FECTRANS='+QuotedStr(DateToStr(DtpFecDia.Date))+' '+
          'AND A.FECTRANS=B.FECTRANS(+)  '+
          'AND A.OFDESID=B.OFDESID(+) '+
          'AND A.USUARIO=B.USUARIO(+) '+
          'ORDER BY FAPERTURA) Y '+
          'WHERE X.OFDESID=Y.OFDESID(+) '+
          'AND FLGCAJFRONT=''S'' '+
          'ORDER BY APERTURA';
    DM1.cdsPag01b.Close;
    DM1.cdsPag01b.DataRequest(xSQL);
    DM1.cdsPag01b.Open;
    TNumericField(DM1.cdsPag01b.fieldbyname('ING_CUOTAS')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01b.fieldbyname('ING_APORTES')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01b.fieldbyname('DESEMBOLSOS')).DisplayFormat:='###,###.#0';

    xGrid03:=0;  xGrid04:=0; xGrid05:=0;
    xOf1:=0;     xOf2:=0;    xOf3:=0;
    DM1.cdsPag01b.First;
    While Not DM1.cdsPag01b.Eof Do
    Begin
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='N' Then xOf1:=xOf1 + 1;
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='A' Then xOf2:=xOf2 + 1;
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='C' Then xOf3:=xOf3 + 1;
       xGrid03:=xGrid03 + DM1.cdsPag01b.fieldbyname('ING_CUOTAS').AsCurrency;
       xGrid04:=xGrid04 + DM1.cdsPag01b.fieldbyname('ING_APORTES').AsCurrency;
       xGrid05:=xGrid05 + DM1.cdsPag01b.fieldbyname('DESEMBOLSOS').AsCurrency;
       DM1.cdsPag01b.Next;
    End;
    DM1.cdsPag01b.First;
    dbgPag01b.ColumnByName('OFDESNOM').FooterValue := 'Totales';
    dbgPag01b.ColumnByName('ING_CUOTAS').FooterValue := FloatToStrF(xGrid03, ffNumber, 15, 2);
    dbgPag01b.ColumnByName('ING_APORTES').FooterValue := FloatToStrF(xGrid04, ffNumber, 15, 2);
    dbgPag01b.ColumnByName('DESEMBOLSOS').FooterValue := FloatToStrF(xGrid05, ffNumber, 15, 2);

    lbl01.Caption:='Cajas con Movimientos ('+IntToStr(DM1.cdsPag01a.RecordCount)+')';
    lbl1.Caption:=IntToStr(xOf1);
    lbl2.Caption:=IntToStr(xOf2);
    lbl3.Caption:=IntToStr(xOf3);
    Screen.Cursor:=crDefault;
end;

procedure TfSupControl.dbsMesIni01Change(Sender: TObject);
begin
   Limpia03;
   If (length(dbsMesIni01.Text)=0) or
      (strtoint(dbsMesIni01.Text)=0) or
      (strtoint(dbsMesIni01.Text)>12) then
   Begin
      ShowMessage('Debe indicar un mes válido');
      dbsMesIni01.SetFocus;
      exit;
   End;
   If strtoint(dbsMesIni01.Text)>0 then
   begin
      lblNomMes01.Caption := DM1.DesMes(StrToInt(dbsMesIni01.Text), 'N');
   end;
   lblSerie01.Caption:=Trim(lblNomMes01.Caption)+'-'+dbsAnoIni01.Text;
   lblSerie02.Caption:=Trim(lblNomMes02.Caption)+'-'+dbsAnoIni02.Text;

end;

procedure TfSupControl.dbsMesIni02Change(Sender: TObject);
begin
   Limpia03;
   If (length(dbsMesIni02.Text)=0) or
      (strtoint(dbsMesIni02.Text)=0) or
      (strtoint(dbsMesIni02.Text)>12) then
   Begin
      ShowMessage('Debe indicar un mes válido');
      dbsMesIni02.SetFocus;
      exit;
   End;
   If strtoint(dbsMesIni02.Text)>0 then
   begin
      lblNomMes02.Caption := DM1.DesMes(StrToInt(dbsMesIni02.Text), 'N');
   end;
   lblSerie01.Caption:=Trim(lblNomMes01.Caption)+'-'+dbsAnoIni01.Text;
   lblSerie02.Caption:=Trim(lblNomMes02.Caption)+'-'+dbsAnoIni02.Text;

end;

procedure TfSupControl.dbsMesIni01KeyPress(Sender: TObject; var Key: Char);
begin
   if Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
      Key :=#0;

end;

procedure TfSupControl.dbsMesIni02KeyPress(Sender: TObject; var Key: Char);
begin
   if Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
      Key :=#0;

end;

procedure TfSupControl.BitMostrar02Click(Sender: TObject);
var xSQL:String;
    xGrid06,xGrid07,xGrid08,xGrid09,xGrid10,xGrid11:Currency;
begin
Screen.Cursor:=crHourGlass;
Panel7.Caption:='';
xSQL:='SELECT SEMANA,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES,  '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM '+
      'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 '+
      'WHERE FREG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') '+
      'AND FORPAGID=''02'' '+
      'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R '+
      'WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM '+
      'AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY SEMANA '+
      'ORDER BY SEMANA';
      DM1.cdsPag02a.Close;
      DM1.cdsPag02a.DataRequest(xSQL);
      DM1.cdsPag02a.Open;
      TNumericField(DM1.cdsPag02a.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02a.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid06:=0;xGrid07:=0;
      DM1.cdsPag02a.First;
      While Not DM1.cdsPag02a.Eof Do
      Begin
         xGrid06:=xGrid06 + DM1.cdsPag02a.fieldbyname('PAGADO').AsCurrency;
         xGrid07:=xGrid07 + DM1.cdsPag02a.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02a.Next;
      End;
      DM1.cdsPag02a.First;
      dbgPag02a.ColumnByName('SEMANA').FooterValue := 'Totales';
      dbgPag02a.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid07, ffNumber, 10, 0);
      dbgPag02a.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid06, ffNumber, 15, 2);


xSQL:='SELECT ORIOPE,SEMANA,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM  '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES, '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE FREG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R  WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM  AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY ORIOPE,SEMANA ORDER BY ORIOPE,SEMANA';
      DM1.cdsPag02b.Close;
      DM1.cdsPag02b.DataRequest(xSQL);
      DM1.cdsPag02b.Open;
      TNumericField(DM1.cdsPag02b.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02b.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid08:=0;xGrid09:=0;
      DM1.cdsPag02b.First;
      While Not DM1.cdsPag02b.Eof Do
      Begin
         xGrid08:=xGrid08 + DM1.cdsPag02b.fieldbyname('PAGADO').AsCurrency;
         xGrid09:=xGrid09 + DM1.cdsPag02b.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02b.Next;
      End;
      DM1.cdsPag02b.First;
      dbgPag02b.ColumnByName('SEMANA').FooterValue := 'Totales';
      dbgPag02b.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid09, ffNumber, 10, 0);
      dbgPag02b.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid08, ffNumber, 15, 2);


xSQL:='SELECT ORIOPE,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM  '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES, '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE FREG BETWEEN '+QuotedStr(DateToStr(DtpFecIni.Date))+' AND '+QuotedStr(DateToStr(DtpFecFin.Date))+' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R  WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM  AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY ORIOPE ORDER BY PAGADO DESC';
      DM1.cdsPag02c.Close;
      DM1.cdsPag02c.DataRequest(xSQL);
      DM1.cdsPag02c.Open;
      TNumericField(DM1.cdsPag02c.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02c.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid10:=0;xGrid11:=0;
      DM1.cdsPag02c.First;
      While Not DM1.cdsPag02c.Eof Do
      Begin
         xGrid10:=xGrid10 + DM1.cdsPag02c.fieldbyname('PAGADO').AsCurrency;
         xGrid11:=xGrid11 + DM1.cdsPag02c.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02c.Next;
      End;
      DM1.cdsPag02c.First;
      dbgPag02c.ColumnByName('ORIOPE').FooterValue := 'Totales';
      dbgPag02c.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid11, ffNumber, 10, 0);
      dbgPag02c.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid10, ffNumber, 15, 2);

      Screen.Cursor:=crDefault;
end;

procedure TfSupControl.BitMostrar03Click(Sender: TObject);
var xSQL:String;
    xGrid12,xGrid13,xGrid14,xGrid15:Currency;
begin
Screen.Cursor:=crHourGlass;
xSQL:='SELECT X.OFDESID,OFDESNOM ORIGEN, NVL(PAGADO01,0) PAGADO01,NVL(DEUDORES01,0) DEUDORES01, '+
      '                                  NVL(PAGADO02,0) PAGADO02,NVL(DEUDORES02,0) DEUDORES02  '+
      'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 FROM  '+
      '(SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni01.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni01.Text))])))+' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
      'AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y,  '+
      '(SELECT OFDESID,SUM(PAGADO) PAGADO02,SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 '+
      'WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni02.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni02.Text))])))+' AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' '+
      'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
      'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0  ORDER BY PAGADO02 DESC';
      DM1.cdsPag03a.Close;
      DM1.cdsPag03a.DataRequest(xSQL);
      DM1.cdsPag03a.Open;
      TNumericField(DM1.cdsPag03a.fieldbyname('PAGADO01')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag03a.fieldbyname('DEUDORES01')).DisplayFormat:='###,##0';
      TNumericField(DM1.cdsPag03a.fieldbyname('PAGADO02')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag03a.fieldbyname('DEUDORES02')).DisplayFormat:='###,##0';
      xGrid12:=0;xGrid13:=0; xGrid14:=0;xGrid15:=0;
      DM1.cdsPag03a.First;
      While Not DM1.cdsPag03a.Eof Do
      Begin
         xGrid12:=xGrid12 + DM1.cdsPag03a.fieldbyname('PAGADO01').AsCurrency;
         xGrid13:=xGrid13 + DM1.cdsPag03a.fieldbyname('DEUDORES01').AsCurrency;
         xGrid14:=xGrid14 + DM1.cdsPag03a.fieldbyname('PAGADO02').AsCurrency;
         xGrid15:=xGrid15 + DM1.cdsPag03a.fieldbyname('DEUDORES02').AsCurrency;
         DM1.cdsPag03a.Next;
      End;
      DM1.cdsPag03a.First;
      dbgPag03a.ColumnByName('ORIGEN').FooterValue := 'Totales';
      dbgPag03a.ColumnByName('DEUDORES01').FooterValue := FloatToStrF(xGrid13, ffNumber, 10, 0);
      dbgPag03a.ColumnByName('PAGADO01').FooterValue := FloatToStrF(xGrid12, ffNumber, 15, 2);
      dbgPag03a.ColumnByName('DEUDORES02').FooterValue := FloatToStrF(xGrid15, ffNumber, 10, 0);
      dbgPag03a.ColumnByName('PAGADO02').FooterValue := FloatToStrF(xGrid14, ffNumber, 15, 2);

If rdb01.Checked Then
   Begin
        xSQL:='SELECT OFDESNOM ORIGEN,ROUND(NVL(PAGADO01,0)/1000,2) MES_1,ROUND(NVL(PAGADO02,0)/1000,2) MES_2 '+
              'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 '+
              'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
              'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni01.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni01.Text))])))+' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y, (SELECT OFDESID,SUM(PAGADO) PAGADO02, '+
              'SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO, '+
              'COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni02.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni02.Text))])))+' AND FORPAGID=''02''  AND CREESTID NOT IN (''13'',''04'',''99'') '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
              'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0 ';
              DM1.cdsEjecuta.Close;
              DM1.cdsEjecuta.DataRequest(xSQL);
              DM1.cdsEjecuta.Open;
              CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Miles de Soles)', 'S');

   End;
If rdb02.Checked Then
   Begin
        xSQL:='SELECT OFDESNOM ORIGEN,DEUDORES01 MES_1,DEUDORES02 MES_2 '+
              'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 '+
              'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
              'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni01.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni01.Text))])))+' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y, (SELECT OFDESID,SUM(PAGADO) PAGADO02, '+
              'SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO, '+
              'COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')='+QuotedStr(Trim(dbsAnoIni02.Text + Format('%.2d', [StrToInt(Trim(dbsMesIni02.Text))])))+' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'') '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
              'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0 ';
              DM1.cdsEjecuta.Close;
              DM1.cdsEjecuta.DataRequest(xSQL);
              DM1.cdsEjecuta.Open;
              CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Número de Prestarios)', 'S');
   End;
   Screen.Cursor:=crDefault;
end;

procedure TfSupControl.CreaGrafico(xTipoGrafico: Integer;
  xCds: TwwClientDataSet; xChart: TDBChart; xMens01, xMens02,
  xMstSerie: String);
const
   Color_01 : Array[0..0] Of Integer = (16747804);
   Color_02 : Array[0..0] Of Integer = (5855743);
   Color_03 : Array[0..2] Of TColor = (5855743, 16747804, 40704);
   Color_04 : Array[0..0] Of TColor = (16747804);
   Color_05 : Array[0..0] Of TColor = (40704);
   Color_06 : Array[0..4] Of TColor = (40704,16747804,5212415,16742911,5855743);
   Color_07 : Array[0..3] Of TColor = (40704,16747804,5212415,16742911);
   Color_08 : Array[0..1] Of TColor = (5855743, 16747804);
var
   xFieldDefList : TFieldDefList;
   i, i2, xMark, xColor, xTitle : integer;
   MySerie : TChartSeries;
   xIndex : String;

begin
   Randomize;
   xChart.FreeAllSeries;
   xChart.Title.Text.Clear;
   xChart.Title.Text.Add(xMens01);
   xChart.Title.Text.Add(xMens02);
   xFieldDefList := xCds.FieldDefList;
   xIndex := xFieldDefList.FieldDefs[0].Name;
   i2 := 0;
   xMark := 5;
   xTitle := StrToInt(Copy(DateToStr(DM1.FechaSys), 7, 4)) - 1;
   For i := 0 To xFieldDefList.Count - 1 Do
   Begin
      If xFieldDefList.FieldDefs[i].Name <> xIndex Then
      Begin
         Case xTipoGrafico Of
            1 :Begin
                  xChart.AddSeries(TBarSeries.Create(Self));
                  TBarSeries(xChart.Series[i2]).BarPen.Visible := True;
               End;
            2 :Begin
                  xChart.AddSeries(TLineSeries.Create(Self));
                  TLineSeries(xChart.Series[i2]).LinePen.Width := 3;
                  TLineSeries(xChart.Series[i2]).Pointer.Visible := True;
               End;
            3 :Begin
                  xChart.AddSeries(TAreaSeries.Create(Self));
               End;
            4 :Begin
                  xChart.AddSeries(TPieSeries.Create(self));
                  TPieSeries(xChart.Series[i2]).Marks.Style:= smsPercent;
                  TPieSeries(xChart.Series[i2]).Marks.Font.Size:=11;
               End;
            5:Begin
                  xChart.AddSeries(TBubbleSeries.Create(self));
              End;
            6:Begin
                  xChart.AddSeries(THorizBarSeries.Create(self));
              End;
         End;
         xChart.Series[i2].DataSource := xCds;
         xChart.Series[i2].XLabelsSource := xIndex;
         //xChart.Series[i2].YValueS.ValueSource := xFieldDefList.FieldDefs[i].Name;

         if xTipoGrafico = 6 then
           xChart.Series[i2].XValues.ValueSource := xFieldDefList.FieldDefs[i].Name
         else
           xChart.Series[i2].YValueS.ValueSource := xFieldDefList.FieldDefs[i].Name;

         xChart.Series[i2].Name := xFieldDefList.FieldDefs[i].Name;
         xChart.Series[i2].Marks.Visible := False;
         xChart.Series[i2].Marks.Style := smsValue;
         xChart.Series[i2].Marks.ArrowLength := xMark;
         xChart.Series[i2].Marks.BackColor := clYellow;
         xChart.Series[i2].Marks.Arrow.Width := 2;
         xChart.Series[i2].Marks.Arrow.Color := clBlack;
         If xTipoGrafico=4 Then
            Begin
                xChart.Series[i2].valueFormat := '##,###,##0';
                xChart.Series[i2].Marks.Visible := False;
                xChart.Series[i2].Marks.Style := smsValue;
            End;
         If (xMstSerie='S') Or (Copy(xMstSerie,1,1)='W') Then
            Begin
               xChart.Series[i2].Title := xFieldDefList.FieldDefs[i].Name;
            End
         Else
            xChart.Series[i2].Title := IntToStr(xTitle);

         xTitle := xTitle + 1;

         If i2 = 0 Then
            If xMstSerie = 'X' Then
               xChart.Series[i2].SeriesColor := Color_01[Random(1)]
            Else If xMstSerie = 'S' Then
               xChart.Series[i2].SeriesColor := Color_03[i2]
            Else If xMstSerie = 'R' Then
               xChart.Series[i2].SeriesColor := Color_04[i2]
            Else If xMstSerie = 'N' Then
               xChart.Series[i2].SeriesColor := Color_05[i2]
            Else
               xChart.Series[i2].SeriesColor := Color_01[Random(1)]
         Else
            If xMstSerie = 'S' Then
               xChart.Series[i2].SeriesColor := Color_03[i2]
            Else
               xChart.Series[i2].SeriesColor := Color_02[Random(1)];

         If Copy(xMstSerie,1,1)='W' Then
            Begin
              xChart.Series[i2].SeriesColor := Color_06[StrToInt(Copy(xMstSerie,2,1))];
            End;

         If xMstSerie='A' Then
            Begin
              xChart.Series[i2].SeriesColor := Color_08[i2];
            End;

//         If chkMosValor.Checked Then
        //     xChart.Series[i2].Marks.Visible:=True;
  //       Else xChart.Series[i2].Marks.Visible:=False;

         xMark := xMark + 45;

         i2 := i2 + 1;

         If i2 > 1 Then
         Begin
         //   xChart.Legend.Visible := True;
         End
         Else
            xChart.Legend.Visible := False;

         If xMstSerie = 'X' Then
         Begin
            xTipoGrafico := xTipoGrafico + 1;
            xChart.Legend.Visible := False;
         End;

      End;
   End;
   xChart.AllowPanning:=pmNone;
   xChart.AllowZoom:=False;
   xChart.Legend.Font.Size:=8;
   If xTipoGrafico=4 Then
      Begin
        xChart.Legend.Visible := True;
        xChart.Legend.TextStyle:=ltsPlain;
        xChart.Legend.Font.Size:=8;
      End;

   xChart.RefreshData;




end;

procedure TfSupControl.dbgPag01bDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
   If DM1.cdsPag01b.FieldByName('ESTADO').AsString = 'N' Then
   Begin
      dbgPag01b.Canvas.Font.Color := clRed;
      dbgPag01b.DefaultDrawDataCell(rect, Field, State);
   End;

   If DM1.cdsPag01b.FieldByName('ESTADO').AsString = 'A' Then
   Begin
      dbgPag01b.Canvas.Font.Color := $00006400;
      dbgPag01b.DefaultDrawDataCell(rect, Field, State);
   End;
   If DM1.cdsPag01b.FieldByName('ESTADO').AsString = 'C' Then
   Begin
      dbgPag01b.Canvas.Font.Color := clPurple;
      dbgPag01b.DefaultDrawDataCell(rect, Field, State);
   End;
end;

procedure TfSupControl.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfSupControl.PageControl1Change(Sender: TObject);
begin
If TabSheet2.Showing Then
        BitMostrar02.OnClick(BitMostrar02);
If TabSheet3.Showing Then
        BitMostrar03.OnClick(BitMostrar03);

end;

procedure TfSupControl.chkValoresClick(Sender: TObject);
begin
If chkValores.Checked Then
   Begin
      DBChart01.Series[0].Marks.Visible:=True;
      DBChart01.Series[1].Marks.Visible:=True;
   End
Else
   Begin
      DBChart01.Series[0].Marks.Visible:=False;
      DBChart01.Series[1].Marks.Visible:=False;
   End;
end;

procedure TfSupControl.rdbGraf01Click(Sender: TObject);
begin
   BitMostrar03.OnClick(BitMostrar03);
end;

procedure TfSupControl.rdbGraf02Click(Sender: TObject);
begin
BitMostrar03.OnClick(BitMostrar03);
end;

procedure TfSupControl.rdbGraf03Click(Sender: TObject);
begin
BitMostrar03.OnClick(BitMostrar03);
end;

procedure TfSupControl.BitLineaClick(Sender: TObject);
begin
chkValores.Checked:=False;
If rdb01.Checked Then
  CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Miles de Soles)', 'S');
If rdb02.Checked Then
  CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Número de Prestarios)', 'S');

end;

procedure TfSupControl.BitBarraVClick(Sender: TObject);
begin
chkValores.Checked:=False;
If rdb01.Checked Then
  CreaGrafico(1, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Miles de Soles)', 'S');
If rdb02.Checked Then
  CreaGrafico(1, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Número de Prestarios)', 'S');
end;

procedure TfSupControl.BitBarraHClick(Sender: TObject);
begin
chkValores.Checked:=False;
If rdb01.Checked Then
  CreaGrafico(6, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Miles de Soles)', 'S');
If rdb02.Checked Then
  CreaGrafico(6, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Número de Prestarios)', 'S');

end;

procedure TfSupControl.MostrarValoresMouse(Sender: TObject;
  Shift: TShiftState; X, Y: Integer; xChart: TDBChart; xMon, xCan: String);
var
   i : Integer;
   txt : String;
Begin
   For i := 0 To xChart.SeriesList.Count - 1 Do
      If xChart.Series[i].Clicked(x, y) <> -1 Then
      Begin
         If xCan = 'S' Then
            txt := xMon + xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)]
         Else If xCan ='' Then
            txt := 'Mes ' + Copy(xChart.Series[i].Title,5,1) + ' :  ' + xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)]
         Else If xCan ='F' Then
            If xMon='S/.' Then
               txt := xMon + FloatToStr(StrToFloat(xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)])*1000000)
            Else
               txt := xMon + xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)]
         Else If xCan='X' Then
              txt := xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)]+xMon
         Else
            txt := xMon + xChart.Series[i].ValueMarkText[xChart.Series[i].Clicked(x, y)];
         Break;
      End;
   xChart.Hint := txt;
   Application.HintPause := 1;
   xChart.ShowHint := True;
   Application.ActivateHint(Mouse.CursorPos);

end;

procedure TfSupControl.DBChart01MouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  MostrarValoresMouse(Sender, Shift, X, Y, DBChart01, 'S/.', '');
end;

procedure TfSupControl.rdb01Click(Sender: TObject);
begin
chkValores.Checked:=False;
Limpia03;
end;

procedure TfSupControl.rdb02Click(Sender: TObject);
begin
chkValores.Checked:=False;
Limpia03;
//BitMostrar03.OnClick(BitMostrar03);

end;

procedure TfSupControl.BitExportaClick(Sender: TObject);
begin
If PageControl1.ActivePageIndex=0 Then
   Begin
       If dbgPag01b.DataSource.DataSet.RecordCount > 0 Then
       Begin
          DM1.ExportaGridExcel(dbgPag01b,'ConsExc_01');
          DM1.ExportaGridExcel(dbgPag01a,'ConsExc_02');
       End;
   End;

If PageControl1.ActivePageIndex=1 Then
   Begin
       If dbgPag02a.DataSource.DataSet.RecordCount > 0 Then
       Begin
          DM1.ExportaGridExcel(dbgPag02a,'ConsExc_03');
          DM1.ExportaGridExcel(dbgPag02b,'ConsExc_04');
          DM1.ExportaGridExcel(dbgPag02c,'ConsExc_05');
       End;
   End;

If PageControl1.ActivePageIndex=2 Then
   Begin
       If dbgPag03a.DataSource.DataSet.RecordCount > 0 Then
       Begin
          DM1.ExportaGridExcel(dbgPag03a,'ConsExc_06');
       End;
   End;


end;

procedure TfSupControl.Limpia01;
var xSQL:String;
    xGrid01,xGrid02,xGrid03,xGrid04,xGrid05:Currency;
    xOf1,xOf2,xOf3:Integer;
begin

    Screen.Cursor:=crHourGlass;
    xSQL:='SELECT ORIOPE,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM   '+
          '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES,    '+
          'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
          'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
          'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE FREG=''01/01/1745'' AND '+
          'CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
          'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
          'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
          'GROUP BY ORIOPE ORDER BY PAGADO DESC';
    DM1.cdsPag01a.Close;
    DM1.cdsPag01a.DataRequest(xSQL);
    DM1.cdsPag01a.Open;
    TNumericField(DM1.cdsPag01a.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01a.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
    xGrid01:=0; xGrid02:=0;
    DM1.cdsPag01a.First;
    While Not DM1.cdsPag01a.Eof Do
    Begin
       xGrid01:=xGrid01 + DM1.cdsPag01a.fieldbyname('PAGADO').AsCurrency;
       xGrid02:=xGrid02 + DM1.cdsPag01a.fieldbyname('DEUDORES').AsCurrency;
       DM1.cdsPag01a.Next;
    End;
    DM1.cdsPag01a.First;
    dbgPag01a.ColumnByName('ORIOPE').FooterValue := 'Totales';
    dbgPag01a.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid02, ffNumber, 10, 0);
    dbgPag01a.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid01, ffNumber, 15, 2);



    xSQL:='SELECT X.OFDESID,OFDESNOM,NVL(APERTURA,''00:00:00'') APERTURA,CIERRE,ING_CUOTAS, '+
          'ING_APORTES,DESEMBOLSOS,NVL(ESTADO,''N'') ESTADO '+
          'FROM APO110 X, '+
          '(SELECT A.OFDESID,A.USUARIO, '+
          'TO_CHAR(FAPERTURA,''HH24:MI:SS'') APERTURA, '+
          'TO_CHAR(FECREG,''HH24:MI:SS'') CIERRE, '+
          'MONCUOT ING_CUOTAS, '+
          'MONAPOR ING_APORTES,MONDESEM DESEMBOLSOS,     '+
          'CASE WHEN FECREG IS NOT NULL THEN ''C'' ELSE ''A'' END ESTADO '+
          'FROM CAJ_CON_APE_CIE A,CAJA902 B '+
          'WHERE A.FECTRANS=''01/01/1745''  '+
          'AND A.FECTRANS=B.FECTRANS(+)  '+
          'AND A.OFDESID=B.OFDESID(+) '+
          'AND A.USUARIO=B.USUARIO(+) '+
          'ORDER BY FAPERTURA) Y '+
          'WHERE X.OFDESID=Y.OFDESID(+) '+
          'AND FLGCAJFRONT=''S'' AND x.OFDESID=''AA'' '+
          'ORDER BY APERTURA';
    DM1.cdsPag01b.Close;
    DM1.cdsPag01b.DataRequest(xSQL);
    DM1.cdsPag01b.Open;
    TNumericField(DM1.cdsPag01b.fieldbyname('ING_CUOTAS')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01b.fieldbyname('ING_APORTES')).DisplayFormat:='###,###.#0';
    TNumericField(DM1.cdsPag01b.fieldbyname('DESEMBOLSOS')).DisplayFormat:='###,###.#0';

    xGrid03:=0;  xGrid04:=0; xGrid05:=0;
    xOf1:=0;     xOf2:=0;    xOf3:=0;
    DM1.cdsPag01b.First;
    While Not DM1.cdsPag01b.Eof Do
    Begin
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='N' Then xOf1:=xOf1 + 1;
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='A' Then xOf2:=xOf2 + 1;
       If DM1.cdsPag01b.fieldbyname('ESTADO').AsString='C' Then xOf3:=xOf3 + 1;
       xGrid03:=xGrid03 + DM1.cdsPag01b.fieldbyname('ING_CUOTAS').AsCurrency;
       xGrid04:=xGrid04 + DM1.cdsPag01b.fieldbyname('ING_APORTES').AsCurrency;
       xGrid05:=xGrid05 + DM1.cdsPag01b.fieldbyname('DESEMBOLSOS').AsCurrency;
       DM1.cdsPag01b.Next;
    End;
    DM1.cdsPag01b.First;
    dbgPag01b.ColumnByName('OFDESNOM').FooterValue := 'Totales';
    dbgPag01b.ColumnByName('ING_CUOTAS').FooterValue := FloatToStrF(xGrid03, ffNumber, 15, 2);
    dbgPag01b.ColumnByName('ING_APORTES').FooterValue := FloatToStrF(xGrid04, ffNumber, 15, 2);
    dbgPag01b.ColumnByName('DESEMBOLSOS').FooterValue := FloatToStrF(xGrid05, ffNumber, 15, 2);

    lbl01.Caption:='Cajas con Movimientos ('+IntToStr(DM1.cdsPag01a.RecordCount)+')';
    lbl1.Caption:=IntToStr(xOf1);
    lbl2.Caption:=IntToStr(xOf2);
    lbl3.Caption:=IntToStr(xOf3);
    Screen.Cursor:=crDefault;





end;

procedure TfSupControl.DtpFecDiaChange(Sender: TObject);
begin
Limpia01;
end;

procedure TfSupControl.Limpia02;
var xSQL:String;
    xGrid06,xGrid07,xGrid08,xGrid09,xGrid10,xGrid11:Currency;
begin
Screen.Cursor:=crHourGlass;
Panel7.Caption:='';
xSQL:='SELECT SEMANA,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES,  '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM '+
      'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 '+
      'WHERE FREG=''01/01/1745'' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') '+
      'AND FORPAGID=''02'' '+
      'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R '+
      'WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM '+
      'AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY SEMANA '+
      'ORDER BY SEMANA';
      DM1.cdsPag02a.Close;
      DM1.cdsPag02a.DataRequest(xSQL);
      DM1.cdsPag02a.Open;
      TNumericField(DM1.cdsPag02a.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02a.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid06:=0;xGrid07:=0;
      DM1.cdsPag02a.First;
      While Not DM1.cdsPag02a.Eof Do
      Begin
         xGrid06:=xGrid06 + DM1.cdsPag02a.fieldbyname('PAGADO').AsCurrency;
         xGrid07:=xGrid07 + DM1.cdsPag02a.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02a.Next;
      End;
      DM1.cdsPag02a.First;
      dbgPag02a.ColumnByName('SEMANA').FooterValue := 'Totales';
      dbgPag02a.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid07, ffNumber, 10, 0);
      dbgPag02a.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid06, ffNumber, 15, 2);


xSQL:='SELECT ORIOPE,SEMANA,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM  '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES, '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE FREG=''01/01/1745'' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R  WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM  AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY ORIOPE,SEMANA ORDER BY ORIOPE,SEMANA';
      DM1.cdsPag02b.Close;
      DM1.cdsPag02b.DataRequest(xSQL);
      DM1.cdsPag02b.Open;
      TNumericField(DM1.cdsPag02b.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02b.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid08:=0;xGrid09:=0;
      DM1.cdsPag02b.First;
      While Not DM1.cdsPag02b.Eof Do
      Begin
         xGrid08:=xGrid08 + DM1.cdsPag02b.fieldbyname('PAGADO').AsCurrency;
         xGrid09:=xGrid09 + DM1.cdsPag02b.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02b.Next;
      End;
      DM1.cdsPag02b.First;
      dbgPag02b.ColumnByName('SEMANA').FooterValue := 'Totales';
      dbgPag02b.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid09, ffNumber, 10, 0);
      dbgPag02b.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid08, ffNumber, 15, 2);


xSQL:='SELECT ORIOPE,SUM(PAGADO) PAGADO,SUM(DEUDORES) DEUDORES FROM  '+
      '(SELECT X.OFDESID,Y.OFDESNOM ORIOPE,TO_CHAR(X.FREG,''YYYY'') AÑO,MESIDR||''-''||MESDESC MES, '+
      'Q.CODSEM||''- DEL ''||TO_CHAR(Q.INISEM,''DD/MM/YYYY'')||''  AL  ''||TO_CHAR(Q.FINSEM,''DD/MM/YYYY'') SEMANA, '+
      'PAGADO,CUOTAS,DEUDORES,Q.CODSEM FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE FREG=''01/01/1745'' '+
      'AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) X, '+
      'APO110 Y,APO158 Z, CAJ_SEM_ANNIO Q,TGE181 R  WHERE X.OFDESID=Y.OFDESID(+) AND Y.DPTOID=Z.DPTOID(+) '+
      'AND TO_CHAR(X.FREG,''YYYY'')=Q.ANNIO AND X.FREG BETWEEN Q.INISEM AND Q.FINSEM  AND TO_CHAR(X.FREG,''MM'')=R.MESIDR(+)) '+
      'GROUP BY ORIOPE ORDER BY PAGADO DESC';
      DM1.cdsPag02c.Close;
      DM1.cdsPag02c.DataRequest(xSQL);
      DM1.cdsPag02c.Open;
      TNumericField(DM1.cdsPag02c.fieldbyname('PAGADO')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag02c.fieldbyname('DEUDORES')).DisplayFormat:='###,##0';
      xGrid10:=0;xGrid11:=0;
      DM1.cdsPag02c.First;
      While Not DM1.cdsPag02c.Eof Do
      Begin
         xGrid10:=xGrid10 + DM1.cdsPag02c.fieldbyname('PAGADO').AsCurrency;
         xGrid11:=xGrid11 + DM1.cdsPag02c.fieldbyname('DEUDORES').AsCurrency;
         DM1.cdsPag02c.Next;
      End;
      DM1.cdsPag02c.First;
      dbgPag02c.ColumnByName('ORIOPE').FooterValue := 'Totales';
      dbgPag02c.ColumnByName('DEUDORES').FooterValue := FloatToStrF(xGrid11, ffNumber, 10, 0);
      dbgPag02c.ColumnByName('PAGADO').FooterValue := FloatToStrF(xGrid10, ffNumber, 15, 2);

      Screen.Cursor:=crDefault;



end;

procedure TfSupControl.DtpFecIniChange(Sender: TObject);
begin
Limpia02;
end;

procedure TfSupControl.DtpFecFinChange(Sender: TObject);
begin
Limpia02;
end;

procedure TfSupControl.dbsAnoIni01Change(Sender: TObject);
begin
lblSerie01.Caption:=Trim(lblNomMes01.Caption)+'-'+dbsAnoIni01.Text;
lblSerie02.Caption:=Trim(lblNomMes02.Caption)+'-'+dbsAnoIni02.Text;
Limpia03;
end;

procedure TfSupControl.dbsAnoIni02Change(Sender: TObject);
begin
   lblSerie01.Caption:=Trim(lblNomMes01.Caption)+'-'+dbsAnoIni01.Text;
   lblSerie02.Caption:=Trim(lblNomMes02.Caption)+'-'+dbsAnoIni02.Text;
   Limpia03;
end;

procedure TfSupControl.Limpia03;
var xSQL:String;
    xGrid12,xGrid13,xGrid14,xGrid15:Currency;
begin

Screen.Cursor:=crHourGlass;
xSQL:='SELECT X.OFDESID,OFDESNOM ORIGEN, NVL(PAGADO01,0) PAGADO01,NVL(DEUDORES01,0) DEUDORES01, '+
      '                                  NVL(PAGADO02,0) PAGADO02,NVL(DEUDORES02,0) DEUDORES02  '+
      'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 FROM  '+
      '(SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
      'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
      'AND FORPAGID=''02'' GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y,  '+
      '(SELECT OFDESID,SUM(PAGADO) PAGADO02,SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, '+
      'OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 '+
      'WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND CREESTID NOT IN (''13'',''04'',''99'') AND FORPAGID=''02'' '+
      'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
      'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0  ORDER BY PAGADO02 DESC';
      DM1.cdsPag03a.Close;
      DM1.cdsPag03a.DataRequest(xSQL);
      DM1.cdsPag03a.Open;
      TNumericField(DM1.cdsPag03a.fieldbyname('PAGADO01')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag03a.fieldbyname('DEUDORES01')).DisplayFormat:='###,##0';
      TNumericField(DM1.cdsPag03a.fieldbyname('PAGADO02')).DisplayFormat:='###,###.#0';
      TNumericField(DM1.cdsPag03a.fieldbyname('DEUDORES02')).DisplayFormat:='###,##0';
      xGrid12:=0;xGrid13:=0; xGrid14:=0;xGrid15:=0;
      DM1.cdsPag03a.First;
      While Not DM1.cdsPag03a.Eof Do
      Begin
         xGrid12:=xGrid12 + DM1.cdsPag03a.fieldbyname('PAGADO01').AsCurrency;
         xGrid13:=xGrid13 + DM1.cdsPag03a.fieldbyname('DEUDORES01').AsCurrency;
         xGrid14:=xGrid14 + DM1.cdsPag03a.fieldbyname('PAGADO02').AsCurrency;
         xGrid15:=xGrid15 + DM1.cdsPag03a.fieldbyname('DEUDORES02').AsCurrency;
         DM1.cdsPag03a.Next;
      End;
      DM1.cdsPag03a.First;
      dbgPag03a.ColumnByName('ORIGEN').FooterValue := 'Totales';
      dbgPag03a.ColumnByName('DEUDORES01').FooterValue := FloatToStrF(xGrid13, ffNumber, 10, 0);
      dbgPag03a.ColumnByName('PAGADO01').FooterValue := FloatToStrF(xGrid12, ffNumber, 15, 2);
      dbgPag03a.ColumnByName('DEUDORES02').FooterValue := FloatToStrF(xGrid15, ffNumber, 10, 0);
      dbgPag03a.ColumnByName('PAGADO02').FooterValue := FloatToStrF(xGrid14, ffNumber, 15, 2);

If rdb01.Checked Then
   Begin
        xSQL:='SELECT OFDESNOM ORIGEN,ROUND(NVL(PAGADO01,0)/1000,2) MES_1,ROUND(NVL(PAGADO02,0)/1000,2) MES_2 '+
              'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 '+
              'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
              'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y, (SELECT OFDESID,SUM(PAGADO) PAGADO02, '+
              'SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO, '+
              'COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND FORPAGID=''02''  AND CREESTID NOT IN (''13'',''04'',''99'') '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
              'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0 ';
              DM1.cdsEjecuta.Close;
              DM1.cdsEjecuta.DataRequest(xSQL);
              DM1.cdsEjecuta.Open;
              CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Miles de Soles)', 'S');

   End;
If rdb02.Checked Then
   Begin
        xSQL:='SELECT OFDESNOM ORIGEN,DEUDORES01 MES_1,DEUDORES02 MES_2 '+
              'FROM APO110 X, (SELECT OFDESID,SUM(PAGADO) PAGADO01,SUM(DEUDORES) DEUDORES01 '+
              'FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO,COUNT(*) CUOTAS,1 DEUDORES '+
              'FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'')  '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Y, (SELECT OFDESID,SUM(PAGADO) PAGADO02, '+
              'SUM(DEUDORES) DEUDORES02 FROM (SELECT FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG, OFDESID,SUM(NVL(CREMTOCOB,0)) PAGADO, '+
              'COUNT(*) CUOTAS,1 DEUDORES FROM CRE310 WHERE TO_CHAR(FREG,''YYYYMM'')=''194501'' AND FORPAGID=''02'' AND CREESTID NOT IN (''13'',''04'',''99'') '+
              'GROUP BY FREG,ASOID,ASOAPENOM,USUARIO,CREDOCPAG,OFDESID) GROUP BY OFDESID) Z WHERE X.OFDESID=Y.OFDESID(+) '+
              'AND X.OFDESID=Z.OFDESID(+) AND NVL(DEUDORES01,0)+NVL(DEUDORES02,0)>0 ';
              DM1.cdsEjecuta.Close;
              DM1.cdsEjecuta.DataRequest(xSQL);
              DM1.cdsEjecuta.Open;
              CreaGrafico(2, DM1.cdsEjecuta, DBChart01, 'COMPARATIVO DE COBRANZA EN EFECTIVO', '(En Número de Prestarios)', 'S');
   End;
   Screen.Cursor:=crDefault;



end;

end.

unit CAJ620;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ620.pas
// Formulario              : FDepProsegur
// Fecha de Creación       : 30/06/2011
// Autor                   : Hugo Noriega
// Objetivo                : Reg.Efectivo Banco/Custodia
////////////////////////////////////////////////////////////////////////
// Actualizaciones:
// HPP_201111_CAJ	30/06/2011.
// Se realiza el pase a producción con N° HPP_201111_CAJ, a partir del pase
// HPP_201117_CAJ   : 28/12/2011  -  Registro de Depositos en Boveda
// DPP_201201_CAJ   : Se realiza el pase a producción a partir del pase HPC_201117_CAJ
// HPC_201209_CAJ   : Grabar el Usuario que Anula
// DPP_201209_CAJ   : El pase se realiza a partir del pase HPC_201209_CAJ
// HPC_201210_CAJ   : 17/09/2012 : Visualizar empleados y Honorarios profesionales
// DPP_201210_CAJ   : Se realiza el pase a producción a partir del HPC_201210_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, wwdbdatetimepicker, StdCtrls,
  ExtCtrls, Buttons, wwdblook, Mask, wwdbedit, DB, Wwdbdlg, 
// Inicio: DPP_201210_CAJ
  ppEndUsr, ppProd, ppClass, ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, 
  ppBands, ppCache, ppVar, ppPrnabl, ppCtrls, ppStrtch, ppSubRpt, ppParameter;
// Fin: DPP_201210_CAJ

type
  TFDepProsegur = class(TForm)
    gbCtrlOto: TGroupBox;
    Label2: TLabel;
    btnprocesar: TBitBtn;
    DtpFecha: TwwDBDateTimePicker;
    pnlMantRem: TPanel;
    pnlRemesa: TPanel;
    dbeImpRem: TwwDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    dbeItemRem: TwwDBEdit;
    pnlMantDep: TPanel;
    pnlDepBco: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    dbeImpDep: TwwDBEdit;
    dbeItemDep: TwwDBEdit;
    Label5: TLabel;
    dbeVoucher: TwwDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    dbeRemito: TwwDBEdit;
    dbeNoPrec: TwwDBEdit;
    bbtnGrabaDep: TBitBtn;
    bbtnCancDep: TBitBtn;
    bbtnGrabaRem: TBitBtn;
    bbtnCancRem: TBitBtn;
    BitSalir: TBitBtn;
    pnlGrid: TPanel;
    dbgDep: TwwDBGrid;
    dbgDepIButton: TwwIButton;
    dbgRem: TwwDBGrid;
    dbgRemIButton: TwwIButton;
    Label1: TLabel;
    Label4: TLabel;
    Panel3: TPanel;
    Label8: TLabel;
    dbeTotal: TwwDBEdit;
    pnlUsu: TPanel;
    Label3: TLabel;
    LblUsuarios: TLabel;
    DBLkOfiDes: TwwDBLookupCombo;
    Panel1: TPanel;
    EdtOfiDes: TEdit;
    DBLUsuarios: TwwDBLookupCombo;
    Label13: TLabel;
    pnlBcoDep: TPanel;
    dbeBanco: TwwDBEdit;
    DBLCBanco: TwwDBLookupCombo;
    Label14: TLabel;
    Label15: TLabel;
    bbtnAnulaDep: TBitBtn;
    bbtnAnulaRem: TBitBtn;

    Label16: TLabel;
    dbgBoveda: TwwDBGrid;
    dbgBovIButton: TwwIButton;
    pnlMantBov: TPanel;
    Label17: TLabel;
    pnlDevBov: TPanel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    dbeImpBov: TwwDBEdit;
    dbeItemBov: TwwDBEdit;
    bbtnGrabaBov: TBitBtn;
    bbtnCancBov: TBitBtn;
    bbtnAnulaBov: TBitBtn;
    pnlPersonalDevBov: TPanel;
    dbeAux: TwwDBEdit;
    dblcdAux: TwwDBLookupComboDlg;
// Inicio: DPP_201210_CAJ
    bbtnRep: TBitBtn;
    ppdb1: TppDBPipeline;
    ppdb2: TppDBPipeline;
    ppdb3: TppDBPipeline;
    pprDev: TppReport;
    ppd1: TppDesigner;
    ppParameterList1: TppParameterList;
    ppdb0: TppDBPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppShape2: TppShape;
    ppLabel238: TppLabel;
    ppLabel239: TppLabel;
    ppLabel240: TppLabel;
    ppLabel241: TppLabel;
    ppLabel242: TppLabel;
    ppSystemVariable37: TppSystemVariable;
    ppSystemVariable38: TppSystemVariable;
    ppSystemVariable39: TppSystemVariable;
    ppLabel243: TppLabel;
    ppLabel244: TppLabel;
    ppLabel245: TppLabel;
    ppLabel1: TppLabel;
    ppDBText12: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppDBCalc1: TppDBCalc;
    ppLabel10: TppLabel;
    ppLine3: TppLine;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppLabel3: TppLabel;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppDBCalc2: TppDBCalc;
    ppLine6: TppLine;
    ppLabel16: TppLabel;
    ppSubReport3: TppSubReport;
    ppChildReport3: TppChildReport;
    ppTitleBand3: TppTitleBand;
    ppLabel4: TppLabel;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppDetailBand4: TppDetailBand;
    ppDBText11: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppSummaryBand3: TppSummaryBand;
    ppDBCalc3: TppDBCalc;
    ppLine9: TppLine;
    ppLabel19: TppLabel;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand4: TppSummaryBand;
    ppShape1: TppShape;
    ppDBCalc4: TppDBCalc;
    ppLabel22: TppLabel;
// Fin: DPP_201210_CAJ

    procedure btnprocesarClick(Sender: TObject);
    procedure bbtnGrabaRemClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure dbgDepIButtonClick(Sender: TObject);
    procedure dbgRemIButtonClick(Sender: TObject);
    procedure bbtnCancRemClick(Sender: TObject);
    procedure bbtnCancDepClick(Sender: TObject);
    procedure bbtnGrabaDepClick(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure dbgDepDblClick(Sender: TObject);
    procedure dbgRemDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBLCBancoChange(Sender: TObject);
    procedure dbeImpDepKeyPress(Sender: TObject; var Key: Char);
    procedure dbeImpRemKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure bbtnAnulaDepClick(Sender: TObject);
    procedure bbtnAnulaRemClick(Sender: TObject);
    procedure DtpFechaChange(Sender: TObject);
    procedure DtpFechaEnter(Sender: TObject);
    procedure DBLkOfiDesEnter(Sender: TObject);
    procedure DBLUsuariosEnter(Sender: TObject);
    procedure bbtnGrabaBovClick(Sender: TObject);
    procedure dbgBovIButtonClick(Sender: TObject);
    procedure dblcdAuxChange(Sender: TObject);
    procedure dbgBovedaDblClick(Sender: TObject);
    procedure bbtnCancBovClick(Sender: TObject);
    procedure bbtnAnulaBovClick(Sender: TObject);
// Inicio: DPP_201210_CAJ
    procedure bbtnRepClick(Sender: TObject);
// Fin: DPP_201210_CAJ
//
  private
    { Private declarations }
    procedure LimpiarGrid;
  public
    { Public declarations }
  end;

var
  FDepProsegur: TFDepProsegur;

implementation

{$R *.dfm}

USES CAJDM1,
     CAJ201e;

procedure TFDepProsegur.btnprocesarClick(Sender: TObject);
var
   xSQL : String;
   nTotala, nTotalb : Double;
   nTotalc : Double;
begin
  // Inicio: DPP_201210_CAJ  Totales
  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, A.BANCOID, B.BANCONOM, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL, '
       +   'CASE WHEN NVL(ANULADO,''N'')=''N'' THEN IMPORTE ELSE 0 END IMPORTE_REAL '
       +'from CAJ_REG_DEP_REM A, TGE105 B  '
       +'WHERE TIP_TRAN=''DEP'' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
       + ' AND A.BANCOID=B.BANCOID(+) '
       +'ORDER BY ITEM';
  // Fin: DPP_201210_CAJ  Totales
  DM1.cdsQry6.Close;
  DM1.cdsQry6.DataRequest(xSQL);
  DM1.cdsQry6.Open;

  TNumericField(DM1.cdsQry6.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgDep.Selected.Clear;
  dbgDep.Selected.Add('ITEM'#9'02'#9'No.');
  dbgDep.Selected.Add('BANCONOM'#9'19'#9'BANCO');
  dbgDep.Selected.Add('VOUCHER'#9'14'#9'VOUCHER');
  dbgDep.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgDep.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgDep.ApplySelected;

  nTotala:=0;
  while not DM1.cdsQry6.Eof do
  begin
     if DM1.cdsQry6.FieldByname('ANULADO').AsString='' then
        nTotala:=ntotala+DM1.cdsQry6.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry6.Next;
  end;
  DM1.cdsQry6.First;

  dbgDep.ColumnByName('VOUCHER').FooterValue := 'Total en S/.';
  dbgDep.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotala, ffNumber, 10, 2);


  // Inicio: DPP_201210_CAJ  Totales
  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, BANCOID, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL, '
       +   'CASE WHEN NVL(ANULADO,''N'')=''N'' THEN IMPORTE ELSE 0 END IMPORTE_REAL '
       +'from CAJ_REG_DEP_REM '
       +'WHERE TIP_TRAN=''REM'' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
       +'ORDER BY ITEM';
  // Fin: DPP_201210_CAJ  Totales
  DM1.cdsQry5.Close;
  DM1.cdsQry5.DataRequest(xSQL);
  DM1.cdsQry5.Open;

  TNumericField(DM1.cdsQry5.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgRem.Selected.Clear;
  dbgRem.Selected.Add('ITEM'#9'02'#9'No.');
  dbgRem.Selected.Add('PRECINTO'#9'16'#9'PRECINTO');
  dbgRem.Selected.Add('REMITO'#9'16'#9'REMITO');
  dbgRem.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgRem.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgRem.ApplySelected;

  nTotalb:=0;
  while not DM1.cdsQry5.Eof do
  begin
     if DM1.cdsQry5.FieldByname('ANULADO').AsString='' then
        nTotalb:=ntotalb+DM1.cdsQry5.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry5.Next;
  end;
  DM1.cdsQry5.First;

  dbgRem.ColumnByName('REMITO').FooterValue := 'Total en S/.';
  dbgRem.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotalb, ffNumber, 10, 2);


  // Inicio: DPP_201210_CAJ  Totales
  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, A.AUXID, B.AUXNOMB, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL, A.CLAUXID, A.AUXID, '
       +   'CASE WHEN NVL(ANULADO,''N'')=''N'' THEN IMPORTE ELSE 0 END IMPORTE_REAL '
       +'from CAJ_REG_DEP_REM A, CNT201 B  '
       +'WHERE TIP_TRAN=''BOV'' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
       + ' AND A.CLAUXID=B.CLAUXID(+) AND A.AUXID=B.AUXID(+) '
       +'ORDER BY ITEM';
  // Fin: DPP_201210_CAJ  Totales
  DM1.cdsQry3.Close;
  DM1.cdsQry3.DataRequest(xSQL);
  DM1.cdsQry3.Open;

  TNumericField(DM1.cdsQry3.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgBoveda.Selected.Clear;
  dbgBoveda.Selected.Add('ITEM'#9'02'#9'No.');
  dbgBoveda.Selected.Add('AUXNOMB'#9'33'#9'PERSONAL');
  dbgBoveda.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgBoveda.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgBoveda.ApplySelected;

  nTotalc:=0;
  while not DM1.cdsQry3.Eof do
  begin
     if DM1.cdsQry3.FieldByname('ANULADO').AsString='' then
        nTotalc:=ntotalc+DM1.cdsQry3.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry3.Next;
  end;
  DM1.cdsQry3.First;

  dbgBoveda.ColumnByName('AUXNOMB').FooterValue := 'Total en S/.';
  dbgBoveda.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotalc, ffNumber, 10, 2);

  dbeTotal.Text := FormatFloat('###,###,##0.#0', nTotala + nTotalb + nTotalc);

end;

procedure TFDepProsegur.bbtnGrabaRemClick(Sender: TObject);
var
  xSQL, xTipTran : String;
begin
  if Length(trim(dbeNoPrec.Text))<=2 then
  begin
     MessageDlg('Falta Ingresar el No.de Precinto ..!', mtError, [mbOk], 0);
     Exit;
  end;

  if Length(trim(dbeRemito.Text))<=2 then
  begin
     MessageDlg('Falta Ingresar el No.de Remito ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if Length(trim(dbeImpRem.Text))=0 then
  begin
     MessageDlg('Falta Ingresar Importe de Remesas ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if DM1.Valores(dbeImpRem.Text) <= 0 then
  begin
     MessageDlg('El Importe de Remesas debe ser mayor a Cero (0)..!', mtError, [mbOk], 0);
     Exit;
  end;


  if dbeItemRem.Text='' then
  // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
  xSQL:='insert into CAJ_REG_DEP_REM( TIP_TRAN, USUARIO, FECHA, OFDESID, '
       +  'ITEM, VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, USUCREA ) '
       +'Select ''REM'', '+QuotedStr(DBLUsuarios.Text)+', '
       +   QuotedStr(DtpFecha.Text)+', '+QuotedStr(DBLkOfiDes.Text)+', '
       +   'nvl(max(ITEM),0)+1, '
       +   QuotedStr(dbeVoucher.Text)+', '
       +   QuotedStr(dbeNoPrec.Text) +', '
       +   QuotedStr(dbeRemito.Text) +', '
       +   dbeImpRem.Text+', SYSDATE, '
       +   QuotedStr(DM1.wUsuario)   +' '
       +'from CAJ_REG_DEP_REM '
       +'WHERE TIP_TRAN=''REM'' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
  // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula
  else
  xSQL:='update CAJ_REG_DEP_REM '
       +   'set PRECINTO='+QuotedStr(dbeNoPrec.Text)+', '
       +       'REMITO='+QuotedStr(dbeRemito.Text) +', '
       +       'IMPORTE='+dbeImpRem.Text+', FECREG=sysdate '
       +'WHERE TIP_TRAN=''REM'' and ITEM='+dbeItemRem.Text+' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);

  DM1.DCOM1.AppServer.EjecutaSql(xSQL);

  btnprocesarClick(self);
  ShowMessage('Ok');
  pnlMantRem.Visible:=False;
  gbCtrlOto.Enabled:=True;
  pnlGrid.Enabled:=True;
end;

procedure TFDepProsegur.FormActivate(Sender: TObject);
var
   xSQL : String;
begin
   DtpFecha.Date   :=DM1.FechaSys;
   DBLkOfiDes.Text :=DM1.xOfiDes;

// Inicio: DPP_201210_CAJ Visualizar Empleados y Honorarios profesionales
   xSQL:='select clauxid, auxid, auxnomb, auxdni from cnt201 '
        +'where clauxid in (''E'',''H'') and activo=''S'' '
        +'order by auxnomb';
   DM1.cdsQry4.Close;
   DM1.cdsQry4.DataRequest(xSQL);
   DM1.cdsQry4.Open;
// Fin: DPP_201210_CAJ Visualizar Empleados y Honorarios profesionales

   DBLCDAux.LookupTable:=DM1.cdsQry4;
   DBLCDAux.LookupField:='auxid';

   DBLCDAux.Selected.Clear;
// Inicio: DPP_201210_CAJ
   DBLCDAux.Selected.Add('auxid'#9'6'#9'Id.'#9#9);
// Fin: DPP_201210_CAJ
   DBLCDAux.Selected.Add('auxnomb'#9'40'#9'Empleado'#9#9);

   xSQL:='select BANCOID, BANCONOM from TGE105 WHERE FLAVIGCOB=''S'' ORDER BY BANCOID';
   DM1.cdsBancos.Close;
   DM1.cdsBancos.DataRequest(xSQL);
   DM1.cdsBancos.Open;

   DBLCBanco.Selected.Clear;
   DBLCBanco.Selected.Add('BANCOID'#9'5'#9'Id.'#9#9);
   DBLCBanco.Selected.Add('BANCONOM'#9'20'#9'Banco'#9#9);

   xSQL := 'SELECT A.USUARIO USERID '
       + '  FROM CAJ_CON_APE_CIE A '
       + ' WHERE TRUNC(A.FECTRANS) = ' + QuotedStr(DtpFecha.Text)
       + '   and OFDESID='''+DBLkOfiDes.Text+'''';
   DM1.cdsCtasBco.Close;
   DM1.cdsCtasBco.DataRequest(xSQL);
   DM1.cdsCtasBco.Open;

   pnlUsu.Enabled:=False;
   If DM1.NivelUsuario(DM1.wUsuario)>1 Then
   begin
      pnlUsu.Enabled:=true;
   end
   else
      DBLUsuarios.Text:=DM1.wUsuario;

   btnprocesarClick(self);
end;

procedure TFDepProsegur.DBLkOfiDesChange(Sender: TObject);
var
   xSQL : String;
begin
   IF DBLkOfiDes.visible THEN
   BEGIN
      IF DM1.cdsOfdes.Locate('OFDESID', VarArrayof([DBLkOfiDes.Text]), []) THEN
      BEGIN
         EdtOfiDes.Text := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString;

         xSQL := 'SELECT A.USUARIO USERID '
             + '  FROM CAJ_CON_APE_CIE A '
             + ' WHERE TRUNC(A.FECTRANS) = ' + QuotedStr(DtpFecha.Text)
             + '   and OFDESID='''+DBLkOfiDes.Text+'''';
         DM1.cdsCtasBco.Close;
         DM1.cdsCtasBco.DataRequest(xSQL);
         DM1.cdsCtasBco.Open;
      END
      ELSE
      BEGIN
         IF Length(DBLkOfiDes.Text) <> 2 THEN
         BEGIN
            Beep;
            EdtOfiDes.Text := '';
         END;
      END;
   END;
end;

procedure TFDepProsegur.dbgDepIButtonClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

  bbtnAnulaDep.Visible:=False;
  dbeItemDep.Text:='';
  DBLCBanco.Text :='';
  dbeVoucher.Text:='';
  dbeImpDep.Text :='';
  pnlMantDep.Visible:=True;
  pnlGrid.Enabled:=False;
  gbCtrlOto.Enabled:=False;
  DBLCBanco.SetFocus;

end;

procedure TFDepProsegur.dbgRemIButtonClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

  bbtnAnulaRem.Visible:=False;
  dbeItemRem.Text:='';
  dbeNoPrec.Text :='';
  dbeRemito.Text :='';
  dbeImpRem.Text :='';
  pnlMantRem.Visible:=True;
  pnlGrid.Enabled:=False;
  gbCtrlOto.Enabled:=False;
  dbeNoPrec.SetFocus;
end;

procedure TFDepProsegur.bbtnCancRemClick(Sender: TObject);
begin
  pnlMantRem .Visible:=False;
  gbCtrlOto.Enabled:=True;
  pnlGrid.Enabled:=True;
end;

procedure TFDepProsegur.bbtnCancDepClick(Sender: TObject);
begin
  pnlMantDep.Visible:=False;
  gbCtrlOto.Enabled:=True;
  pnlGrid.Enabled:=True;
end;

procedure TFDepProsegur.bbtnGrabaDepClick(Sender: TObject);
var
  xSQL, xTipTran : String;
begin
  if Length(trim(DBLCBanco.Text))=0 then
  begin
     MessageDlg('Falta Ingresar el Banco ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if Length(trim(dbeBanco.Text))<=2 then
  begin
     MessageDlg('Falta Ingresar el Banco ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if Length(trim(dbeVoucher.Text))<=2 then
  begin
     MessageDlg('Falta Ingresar el No.de Voucher ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if Length(trim(dbeImpDep.Text))=0 then
  begin
     MessageDlg('Falta Ingresar Importe de Depositos en Banco ..!', mtError, [mbOk], 0);
     Exit;
  end;
  if DM1.Valores(dbeImpDep.Text) <= 0 then
  begin
     MessageDlg('El Importe de Depositos en Banco debe ser mayor a Cero (0)..!', mtError, [mbOk], 0);
     Exit;
  end;

  if dbeItemDep.Text='' then
  // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
  xSQL:='insert into CAJ_REG_DEP_REM( TIP_TRAN, USUARIO, FECHA, OFDESID, '
       +  'ITEM, BANCOID, VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, USUCREA ) '
       +'Select ''DEP'', '+QuotedStr(DBLUsuarios.Text)+', '
       +   QuotedStr(DtpFecha.Text)+', '+QuotedStr(DBLkOfiDes.Text)+', '
       +   'nvl(max(ITEM),0)+1, '
       +   QuotedStr(DBLCBanco.Text)+', '
       +   QuotedStr(dbeVoucher.Text)+', '
       +   QuotedStr(dbeNoPrec.Text) +', '
       +   QuotedStr(dbeRemito.Text) +', '
       +   dbeImpDep.Text+', SYSDATE, '
       +   QuotedStr(DM1.wUsuario)   +' '
       +'from CAJ_REG_DEP_REM '
       +'WHERE TIP_TRAN=''DEP'' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
  // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula
  else
  xSQL:='update CAJ_REG_DEP_REM '
       +   'set BANCOID='+QuotedStr(DBLCBanco.Text)+', '
       +       'VOUCHER='+QuotedStr(dbeVoucher.Text)+', '
       +       'IMPORTE='+dbeImpDep.Text+', FECREG=sysdate '
       +'WHERE TIP_TRAN=''DEP'' and ITEM='+dbeItemDep.Text+' '
       + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);

  DM1.DCOM1.AppServer.EjecutaSql(xSQL);

  btnprocesarClick(self);
  ShowMessage('Ok');
  pnlMantDep.Visible:=False;
  gbCtrlOto.Enabled:=True;
  pnlGrid.Enabled:=True;
end;

procedure TFDepProsegur.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFDepProsegur.dbgDepDblClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   if DM1.cdsQry6.RecordCount<=0 then
   begin
      MessageDlg('No existe información', mtError, [mbOk], 0);
      Exit;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;

   if DM1.cdsQry6.FieldByName('ANULADO').AsString='S' then
   begin
      MessageDlg('REGISTRO SE ENCUENTRA ANULADO. NO SE PUEDE EDITAR!!!!', mtError, [mbOk], 0);
      Exit;
   end;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

   bbtnAnulaDep.Visible:=True;
   gbCtrlOto.Enabled:=False;
   pnlGrid.Enabled:=False;
   pnlMantDep.Visible:=true;
   dbeItemDep.Text:=DM1.cdsQry6.FieldByName('ITEM').AsString;
   DBLCBanco.Text :=DM1.cdsQry6.FieldByName('BANCOID').AsString;
   dbeVoucher.Text:=DM1.cdsQry6.FieldByName('VOUCHER').AsString;
   dbeImpDep.Text :=DM1.cdsQry6.FieldByName('IMPORTE').AsString;
   DBLCBanco.SetFocus;
end;

procedure TFDepProsegur.dbgRemDblClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   if DM1.cdsQry5.RecordCount<=0 then
   begin
      MessageDlg('No existe información', mtError, [mbOk], 0);
      Exit;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;

   if DM1.cdsQry5.FieldByName('ANULADO').AsString='S' then
   begin
      MessageDlg('REGISTRO SE ENCUENTRA ANULADO. NO SE PUEDE EDITAR!!!!', mtError, [mbOk], 0);
      Exit;
   end;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

   bbtnAnulaRem.Visible:=True;
   gbCtrlOto.Enabled:=False;
   pnlGrid.Enabled:=False;
   pnlMantRem.Visible:=true;
   dbeItemRem.Text:=DM1.cdsQry5.FieldByName('ITEM').AsString;
   dbeNoPrec.Text :=DM1.cdsQry5.FieldByName('PRECINTO').AsString;
   dbeRemito.Text :=DM1.cdsQry5.FieldByName('REMITO').AsString;
   dbeImpRem.Text :=DM1.cdsQry5.FieldByName('IMPORTE').AsString;
   dbeNoPrec.SetFocus;
end;

procedure TFDepProsegur.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   DM1.cdsQry3.Close;
   DM1.cdsQry4.Close;
   dm1.cdsQry5.close;
   dm1.cdsQry6.close;
end;

procedure TFDepProsegur.DBLCBancoChange(Sender: TObject);
begin
      IF DM1.cdsBancos.Locate('BANCOID', VarArrayof([DBLCBanco.Text]), []) THEN
      BEGIN
         dbeBanco.Text := DM1.cdsBancos.fieldbyname('BANCONOM').AsString;
      END
      ELSE
      BEGIN
         IF Length(dbeBanco.Text) <> 2 THEN
         BEGIN
            Beep;
            dbeBanco.Text := '';
         END;
      END;

end;

procedure TFDepProsegur.dbeImpDepKeyPress(Sender: TObject; var Key: Char);
begin
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;

end;

procedure TFDepProsegur.dbeImpRemKeyPress(Sender: TObject; var Key: Char);
begin
   IF Key IN [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;

end;

procedure TFDepProsegur.FormKeyPress(Sender: TObject; var Key: Char);
begin
   IF Key = #13 THEN
   BEGIN
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   END;
end;

procedure TFDepProsegur.bbtnAnulaDepClick(Sender: TObject);
var
   xSQL : String;
begin
  if MessageDlg('¿ Está seguro de anular Depósito ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
  begin
      // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
      DM1.xSgr := 'ANUDESEM';
      fMenObs := NIL;
      fMenObs := tfMenObs.Create(Self);
      fMenObs.Caption := 'Anulación De Montos Asignados ';
      fMenObs.Showmodal;

      if DM1.xSgr='ANUDESEM-G' then
      begin
        xSQL:='update CAJ_REG_DEP_REM '
             +  ' SET ANULADO =''S'', FECANUL =' + QuotedStr(DateToStr(DM1.FechaSys))+', '
             +       'USUANUL = ' + QuotedStr( DM1.wUsuario )+', '
             +       'MOTANU  = ' + QuotedStr( fMenObs.mObsDat.Text )+' '
             +'WHERE TIP_TRAN=''DEP'' and ITEM='+dbeItemDep.Text+' '
             + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
             + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
             + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
        btnprocesarClick(self);
        ShowMessage('Ok');
      end;
      // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula

      pnlMantDep.Visible:=False;
      gbCtrlOto.Enabled:=True;
      pnlGrid.Enabled:=True;
  end;
end;

procedure TFDepProsegur.bbtnAnulaRemClick(Sender: TObject);
var
   xSQL : String;
begin
   if MessageDlg('¿ Esta seguro de Anular Remesa ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes Then
   begin
      // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
      DM1.xSgr := 'ANUDESEM';
      fMenObs := NIL;
      fMenObs := tfMenObs.Create(Self);
      fMenObs.Caption := 'Anulación De Montos Asignados ';
      fMenObs.Showmodal;

      if DM1.xSgr='ANUDESEM-G' then
      begin
        xSQL:='update CAJ_REG_DEP_REM '
             +  ' SET ANULADO =''S'', FECANUL =' + QuotedStr(DateToStr(DM1.FechaSys))+', '
             +       'USUANUL = ' + QuotedStr( DM1.wUsuario )+', '
             +       'MOTANU  = ' + QuotedStr( fMenObs.mObsDat.Text )+' '
             +'WHERE TIP_TRAN=''REM'' and ITEM='+dbeItemRem.Text+' '
             + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
             + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
             + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);

        btnprocesarClick(self);
        ShowMessage('Ok');
      end;
      // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula

      pnlMantRem.Visible:=False;
      gbCtrlOto.Enabled:=True;
      pnlGrid.Enabled:=True;
   end;
end;

procedure TFDepProsegur.DtpFechaChange(Sender: TObject);
var
   xSQL : string;
begin
// Inicio: DPP_201209_CAJ
   If (pnlUsu.Enabled) and (length(trim(DtpFecha.Text))=10) Then
// Fin: DPP_201209_CAJ
   begin
      xSQL := 'SELECT A.USUARIO USERID '
          + '  FROM CAJ_CON_APE_CIE A '
          + ' WHERE TRUNC(A.FECTRANS) = ' + QuotedStr(DtpFecha.Text)
          + '   and OFDESID='''+DBLkOfiDes.Text+'''';
      DM1.cdsCtasBco.Close;
      DM1.cdsCtasBco.DataRequest(xSQL);
      DM1.cdsCtasBco.Open;
   end;
end;

procedure TFDepProsegur.DtpFechaEnter(Sender: TObject);
begin
   LimpiarGrid;
end;

procedure TFDepProsegur.LimpiarGrid;
var
   xSQL : String;
   nTotala, nTotalb : Double;
   nTotalc : Double; // DPP_201209_CAJ
begin
  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, A.BANCOID, B.BANCONOM, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL '
       +'from CAJ_REG_DEP_REM A, TGE105 B  '
       +'WHERE TIP_TRAN=''DEP'' '
       + ' AND USUARIO=' + QuotedStr('xxxyyyzzz')
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr('xxyy')
       + ' AND A.BANCOID=B.BANCOID(+) '
       +'ORDER BY ITEM';
  DM1.cdsQry6.Close;
  DM1.cdsQry6.DataRequest(xSQL);
  DM1.cdsQry6.Open;

  TNumericField(DM1.cdsQry6.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgDep.Selected.Clear;
  dbgDep.Selected.Add('ITEM'#9'02'#9'No.');
  dbgDep.Selected.Add('BANCONOM'#9'19'#9'BANCO');
  dbgDep.Selected.Add('VOUCHER'#9'14'#9'VOUCHER');
  dbgDep.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgDep.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgDep.ApplySelected;

  nTotala:=0;
  while not DM1.cdsQry6.Eof do
  begin
     if DM1.cdsQry6.FieldByname('ANULADO').AsString='' then
        nTotala:=ntotala+DM1.cdsQry6.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry6.Next;
  end;
  DM1.cdsQry6.First;

  dbgDep.ColumnByName('VOUCHER').FooterValue := 'Total en S/.';
  dbgDep.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotala, ffNumber, 10, 2);


  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, BANCOID, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL '
       +'from CAJ_REG_DEP_REM '
       +'WHERE TIP_TRAN=''REM'' '
       + ' AND USUARIO=' + QuotedStr('xxxyyyzzz')
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr('xxyy')
       +'ORDER BY ITEM';
  DM1.cdsQry5.Close;
  DM1.cdsQry5.DataRequest(xSQL);
  DM1.cdsQry5.Open;

  TNumericField(DM1.cdsQry5.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgRem.Selected.Clear;
  dbgRem.Selected.Add('ITEM'#9'02'#9'No.');
  dbgRem.Selected.Add('PRECINTO'#9'16'#9'PRECINTO');
  dbgRem.Selected.Add('REMITO'#9'16'#9'REMITO');
  dbgRem.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgRem.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgRem.ApplySelected;

  nTotalb:=0;
  while not DM1.cdsQry5.Eof do
  begin
     if DM1.cdsQry5.FieldByname('ANULADO').AsString='' then
        nTotalb:=ntotalb+DM1.cdsQry5.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry5.Next;
  end;
  DM1.cdsQry5.First;

  dbgRem.ColumnByName('REMITO').FooterValue := 'Total en S/.';
  dbgRem.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotalb, ffNumber, 10, 2);

  xSQL:='select TIP_TRAN, USUARIO, FECHA, OFDESID, ITEM, A.AUXID, B.AUXNOMB, '
       +   'VOUCHER, PRECINTO, REMITO, IMPORTE, FECREG, ANULADO, FECANUL, A.CLAUXID, A.AUXID '
       +'from CAJ_REG_DEP_REM A, CNT201 B  '
       +'WHERE TIP_TRAN=''BOV'' '
       + ' AND USUARIO=' + QuotedStr('xxxyyyzzz')
       + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
       + ' AND OFDESID=' + QuotedStr('xxyy')
       + ' AND A.CLAUXID=B.CLAUXID(+) AND A.AUXID=B.AUXID(+) '
       +'ORDER BY ITEM';
  DM1.cdsQry3.Close;
  DM1.cdsQry3.DataRequest(xSQL);
  DM1.cdsQry3.Open;

  TNumericField(DM1.cdsQry3.FieldByName('IMPORTE')).DisplayFormat := '##,###,##0.#0';

  dbgBoveda.Selected.Clear;
  dbgBoveda.Selected.Add('ITEM'#9'02'#9'No.');
  dbgBoveda.Selected.Add('AUXNOMB'#9'34'#9'PERSONAL');
  dbgBoveda.Selected.Add('IMPORTE'#9'12'#9'IMPORTE');
  dbgBoveda.Selected.Add('ANULADO'#9'5'#9'Anulado');
  dbgBoveda.ApplySelected;

  nTotalc:=0;
  while not DM1.cdsQry3.Eof do
  begin
     if DM1.cdsQry3.FieldByname('ANULADO').AsString='' then
        nTotalc:=ntotalc+DM1.cdsQry3.FieldByname('IMPORTE').Asfloat;
     DM1.cdsQry3.Next;
  end;
  DM1.cdsQry3.First;

  dbgBoveda.ColumnByName('AUXNOMB').FooterValue := 'Total en S/.';
  dbgBoveda.ColumnByName('IMPORTE').FooterValue := FloatToStrF(nTotalc, ffNumber, 10, 2);

  dbeTotal.Text := FormatFloat('###,###,##0.#0', nTotala + nTotalb + nTotalc);

end;

procedure TFDepProsegur.DBLkOfiDesEnter(Sender: TObject);
begin
  LimpiarGrid;
end;

procedure TFDepProsegur.DBLUsuariosEnter(Sender: TObject);
begin
  LimpiarGrid;
end;

procedure TFDepProsegur.bbtnGrabaBovClick(Sender: TObject);
var
   xSQL, xTipTran : String;
begin
   if Length(trim(dblcdAux.Text))<=0 then
   begin
      MessageDlg('Falta Ingresar el Personal ..!', mtError, [mbOk], 0);
      Exit;
   end;

   if Length(trim(dbeAux.Text))<=0 then
   begin
      MessageDlg('Falta Ingresar el Personal ..!', mtError, [mbOk], 0);
      Exit;
   end;

   if Length(trim(dbeImpBov.Text))=0 then
   begin
      MessageDlg('Falta Ingresar Importe de Deposito a Boveda ..!', mtError, [mbOk], 0);
      Exit;
   end;

   if DM1.Valores(dbeImpBov.Text) <= 0 then
   begin
      MessageDlg('El Importe de Deposito a Boveda debe ser mayor a Cero (0)..!', mtError, [mbOk], 0);
      Exit;
   end;

   if dbeItemBov.Text='' then
      // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
      xSQL:='insert into CAJ_REG_DEP_REM( TIP_TRAN, USUARIO, FECHA, OFDESID, '
           +'                             ITEM, IMPORTE, FECREG, CLAUXID, AUXID, USUCREA  ) '
           +'Select ''BOV'', '+QuotedStr(DBLUsuarios.Text)+', '
           +        QuotedStr(DtpFecha.Text)+', '+QuotedStr(DBLkOfiDes.Text)+', '
           +'       nvl(max(ITEM),0)+1, '
           +        dbeImpBov.Text+', SYSDATE, ''E'', '
           +        QuotedStr(dblcdAux.Text)+', '
           +        QuotedStr(DM1.wUsuario)   +' '
           +'  from CAJ_REG_DEP_REM '
           +' where TIP_TRAN=''BOV'' '
           +'   and USUARIO=' + QuotedStr(DBLUsuarios.Text)
           +'   and FECHA='   + QuotedStr(DtpFecha.Text)
           +'   and OFDESID=' + QuotedStr(DBLkOfiDes.Text)
      // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula
   else
      xSQL:='update CAJ_REG_DEP_REM '
           +'   set AUXID='+QuotedStr(dblcdAux.Text)+', '
           +'       IMPORTE='+dbeImpBov.Text+', FECREG=sysdate '
           +' where TIP_TRAN=''BOV'' and ITEM='+dbeItemBov.Text+' '
           +'   and USUARIO=' + QuotedStr(DBLUsuarios.Text)
           +'   and FECHA='   + QuotedStr(DtpFecha.Text)
           +'   and OFDESID=' + QuotedStr(DBLkOfiDes.Text);

   DM1.DCOM1.AppServer.EjecutaSql(xSQL);

   btnprocesarClick(self);
   ShowMessage('Ok');
   pnlMantBov.Visible:=False;
   gbCtrlOto.Enabled:=True;
   pnlGrid.Enabled:=True;
// Inicio: DPP_201210_CAJ
   btnprocesar.SetFocus;
// Fin: DPP_201210_CAJ
end;

procedure TFDepProsegur.dbgBovIButtonClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

   bbtnAnulaBov.Visible:=False;
   dbeItemBov.Text:='';
   dblcdAux.Text :='';
   dbeImpBov.Text :='';
   pnlMantBov.Visible:=True;
   pnlGrid.Enabled:=False;
   gbCtrlOto.Enabled:=False;
   dblcdAux.SetFocus;
end;

procedure TFDepProsegur.dblcdAuxChange(Sender: TObject);
begin
   if DM1.cdsQry4.Locate('AUXID', VarArrayof([dblcdAux.Text]), []) Then
   Begin
         dbeAux.Text := DM1.cdsQry4.fieldbyname('AUXNOMB').AsString;
   End
   Else
   Begin
      If Length(dbeAux.Text) <> 2 Then
      Begin
         Beep;
         dbeAux.Text := '';
      End;
   End;
end;

procedure TFDepProsegur.dbgBovedaDblClick(Sender: TObject);
var
   xSQL : String;
begin
   // Inicio: DPP_201209_CAJ : Nivel 3 puede editar
   If pnlUsu.Enabled Then
   begin
      if DtpFecha.Date>=DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end
   else
   begin
      if DtpFecha.Date<DM1.FechaSys then
      begin
         MessageDlg('Advertencia : Nivel 3 solo puede registrar datos en caso de Cierre Extraordinario', mtError, [mbOk], 0);
         Exit;
      end;
   end;

   if DM1.cdsQry3.RecordCount<=0 then
   begin
      MessageDlg('No existe información', mtError, [mbOk], 0);
      Exit;
   end;

   If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DBLUsuarios.Text)+' AND OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND FECTRANS='+QuotedStr(DateToStr(DtpFecha.Date)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
   Begin
     MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
     Exit;
   End;

   xSQL:='SELECT USUARIO, FECTRANS FROM CAJA902 '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' and FECTRANS=' + QuotedStr(DtpFecha.Text)
      + ' and OFDESID=' + quotedstr(Trim(DBLkOfiDes.Text));
   IF DM1.CountReg(xSQL) > 0 THEN
   BEGIN
      MessageDlg('LIQUIDACION DE CIERRE DE CAJA, YA FUE GENERADA!!!!', mtError, [mbOk], 0);
      Exit;
   END;

   if DM1.cdsQry3.FieldByName('ANULADO').AsString='S' then
   begin
      MessageDlg('REGISTRO SE ENCUENTRA ANULADO. NO SE PUEDE EDITAR!!!!', mtError, [mbOk], 0);
      Exit;
   end;
   // Fin: DPP_201209_CAJ : Nivel 3 puede editar

   bbtnAnulaBov.Visible:=True;
   gbCtrlOto.Enabled:=False;
   pnlGrid.Enabled:=False;
   pnlMantBov.Visible:=true;
   dbeItemBov.Text:=DM1.cdsQry3.FieldByName('ITEM').AsString;
   dblcdAux.Text  :=DM1.cdsQry3.FieldByName('AUXID').AsString;
   dbeImpbov.Text :=DM1.cdsQry3.FieldByName('IMPORTE').AsString;
   dblcdAux.SetFocus;
end;

procedure TFDepProsegur.bbtnCancBovClick(Sender: TObject);
begin
   pnlMantBov .Visible:=False;
   gbCtrlOto.Enabled:=True;
   pnlGrid.Enabled:=True;
end;

procedure TFDepProsegur.bbtnAnulaBovClick(Sender: TObject);
var
   xSQL : String;
begin
   if MessageDlg('¿ Esta Seguro de Anular Devolución a Bóveda ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
   begin
      // Inicio: DPP_201209_CAJ   : Grabar el Usuario que Anula
      DM1.xSgr := 'ANUDESEM';
      fMenObs := NIL;
      fMenObs := tfMenObs.Create(Self);
      fMenObs.Caption := 'Anulación De Montos Asignados ';
      fMenObs.Showmodal;

      if DM1.xSgr='ANUDESEM-G' then
      begin
        xSQL:='update CAJ_REG_DEP_REM '
             +  ' SET ANULADO =''S'', FECANUL =' + QuotedStr(DateToStr(DM1.FechaSys))+', '
             +       'USUANUL = ' + QuotedStr( DM1.wUsuario )+' '
             +'WHERE TIP_TRAN=''BOV'' and ITEM='+dbeItemBov.Text+' '
             + ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
             + ' AND FECHA='   + QuotedStr(DtpFecha.Text)
             + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);
        // Grabar el Usuario que Anula
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);

        btnprocesarClick(self);
        ShowMessage('Ok');
      end;
      // Fin: DPP_201209_CAJ   : Grabar el Usuario que Anula

      pnlMantBov.Visible:=False;
      gbCtrlOto.Enabled:=True;
      pnlGrid.Enabled:=True;
   end;
end;


// Inicio: DPP_201210_CAJ - 17/09/2012 : Reporte de las devoluciones
procedure TFDepProsegur.bbtnRepClick(Sender: TObject);
var
  xSQL : string;
begin
  if (DM1.cdsQry6.Recordcount<=0) and
     (DM1.cdsQry5.Recordcount<=0) and
     (DM1.cdsQry3.Recordcount<=0) then
  begin
     ShowMessage('No existe información para imprimir');
     Exit;
  end;

  xSQL:='select 0.00 TOTAL, sysdate fecha, ''  '' origen, '
       +  '''                              '' origendes, '
       +  '''                              '' usuario '
       +'from DUAL';
  DM1.cdsQry1.Close;
  DM1.cdsQry1.DataRequest(xSQL);
  DM1.cdsQry1.Open;
  DM1.cdsQry1.Edit;
  DM1.cdsQry1.FieldByName('FECHA').AsDateTime  :=DtpFecha.Date;
  DM1.cdsQry1.FieldByName('ORIGEN').AsString   :=DBLkOfiDes.Text;
  DM1.cdsQry1.FieldByName('ORIGENDES').AsString:=EdtOfiDes.Text;
  DM1.cdsQry1.FieldByName('USUARIO').AsString  :=DBLUsuarios.Text;
  DM1.cdsQry1.FieldByName('TOTAL').AsFloat     :=StrtoFloat(stringreplace( dbeTotal.Text, ',', '', [rfReplaceAll] ));
  DM1.cdsQry1.Post;

  ppdb1.DataSource:=DM1.dsQry6;
  ppdb2.DataSource:=DM1.dsQry5;
  ppdb3.DataSource:=DM1.dsQry3;
  ppdb0.DataSource:=DM1.dsQry1;
  pprDev.Print;
  //ppd1.ShowModal;
end;
// Fin: DPP_201210_CAJ - 17/09/2012 : Reporte de las devoluciones


end.

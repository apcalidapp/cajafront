////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : COBF005.pas
// Formulario              : fDetalleDevFSC
// Fecha de Creación       : 01/08/2011
// Autor                   : Sistemas
// Objetivo                : Consulta de Detalle de Devoluciones
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC

//FORMULARIO DE DETALLE DE PAGOS AL FONDO SOLIDARIO DE CONTINGENCIA
//EN ESTE FORMULARIO SE PUEDE ANULAR UN PAGO DEL DIA
//SE PUEDE IMPRIMIR O EXPORTAR A EXCEL EL DETALLE DE PAGOS
unit COBF005;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, Wwdbigrd, Grids, Wwdbgrid,DB, ExtCtrls, ppEndUsr,
  ppParameter, ppBands, ppClass, ppReport, ppStrtch, ppSubRpt, ppCtrls,
  ppVar, ppPrnabl, ppCache, ppProd, ppComm, ppRelatv, ppDB, ppDBPipe,
  StdCtrls, ppDBBDE,wwExport, shellapi, wwriched, ppMemo  ;

type
  TfDetalleDevFSC = class(TForm)
    dbgDetDevFSC: TwwDBGrid;
    BitPrint: TBitBtn;
    BtnExcel: TBitBtn;
    ppD1: TppDesigner;
    ppRepDetCob: TppReport;
    ppBDE1: TppBDEPipeline;
    ppParameterList2: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppLine1: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine13: TppLine;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    LblCodMod5: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    lblTipCre2: TppLabel;
    lblNomGen3: TppLabel;
    lblNumPre2: TppLabel;
    ppLabel30: TppLabel;
    lblFecPre2: TppLabel;
    ppLabel32: TppLabel;
    lblUse2: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    lblLugarGenera: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel54: TppLabel;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel4: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppLabel55: TppLabel;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText2: TppDBText;
    ppDBText14: TppDBText;
    ppFooterBand2: TppFooterBand;
    lblUser: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    ppShape3: TppShape;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppLabel3: TppLabel;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLabel7: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppSummaryBand2: TppSummaryBand;
    ppShape4: TppShape;
    ppLabel29: TppLabel;
    ppLabel31: TppLabel;
    ppLabel33: TppLabel;
    ppLabel42: TppLabel;
    ppLabel53: TppLabel;
    ppVariable2: TppVariable;
    ppVariable3: TppVariable;
    ppVariable4: TppVariable;
    ppVariable5: TppVariable;
    ppVariable6: TppVariable;
    ppLabel56: TppLabel;
    ppVariable7: TppVariable;
    ppLine7: TppLine;
    ppLine8: TppLine;
    dbgDetDevFSCIButton: TwwIButton;
    RpRecCuo: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppLabel8: TppLabel;
    ppLabel15: TppLabel;
    ppLabel24: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    DBMonto01: TppLabel;
    DBMonto02: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppLabel57: TppLabel;
    Documento01: TppLabel;
    pplMontosol: TppLabel;
    Asoapenom01: TppLabel;
    Usuario01: TppLabel;
    NumLet01: TppLabel;
    ppLabel58: TppLabel;
    Documento02: TppLabel;
    pplMontosol2: TppLabel;
    pplCredid2: TppLabel;
    Asoapenom02: TppLabel;
    Usuario02: TppLabel;
    NumLet02: TppLabel;
    lblCopia01: TppLabel;
    lblCopia02: TppLabel;
    ppLine3: TppLine;
    ppLine2: TppLine;
    ppLabel59: TppLabel;
    mTexto01: TppMemo;
    mTexto02: TppMemo;
    ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppFooterBand1: TppFooterBand;
    Fecha01: TppLabel;
    Fecha02: TppLabel;
    BitAnular: TBitBtn;
    BitSalir: TBitBtn;
// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
    bbtnComprob: TBitBtn;
// Fin   HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
    procedure FormCreate(Sender: TObject);

    procedure FormActivate(Sender: TObject);
    procedure dbgDetDevFSCCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure BitPrintClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ppVariable2Print(Sender: TObject);
    procedure BtnExcelClick(Sender: TObject);
    procedure dbgDetDevFSCDblClick(Sender: TObject);
    procedure dbgDetDevFSCIButtonClick(Sender: TObject);
    procedure BitAnularClick(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
    procedure bbtnComprobClick(Sender: TObject);
// Fin  HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
  private

    { Private declarations }
  public
   VTOTCOB,VIMP_APL_FSC,VIMP_COB_FSC,VIMP_EXC_DEU,VIMP_EXC_DEV : CURRENCY;
   Procedure Opciones(AOptions: TwwExportOptions);
   function  CalculaSaldo(xnumdeu,xasoid:string):currency;
   procedure actfootDetFSC;
// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
   procedure ImpReciboEfeFSC;
   function ControlImpresionFSC(xAsoId, xNumDeuda, xNroOpe: string): Boolean;
// Fin  HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
    { Public declarations }
  end;

var
  fDetalleDevFSC: TfDetalleDevFSC;

implementation

uses CAJDM1, CAJF002, CAJF001, CAJ201e;



{$R *.dfm}


procedure TfDetalleDevFSC.actfootDetFSC;
Var
   B: TBookmark;
   xEnvio: currency;

Begin

   dbgDetDevFSC.ColumnByName('COR_COB_DEU').FooterValue := 'Total';

  //Guardo la posicion
   B := DM1.CdsDetalle.GetBookmark;
   DM1.CdsDetalle.DisableControls;
   DM1.CdsDetalle.First;
   xEnvio:=0;
    While Not DM1.CdsDetalle.Eof Do
      Begin
         If (Dm1.cdsDetalle.FieldByName('TIP_MOV_DEU').AsString='COB') or
            (Dm1.cdsDetalle.FieldByName('TIP_MOV_DEU').AsString='EXC') Then
             xEnvio := xEnvio + DM1.CdsDetalle.FieldByName('IMP_COB_DEU').AsCurrency;

         If (Dm1.cdsDetalle.FieldByName('TIP_MOV_DEU').AsString='DEV') Then
             xEnvio := xEnvio - DM1.CdsDetalle.FieldByName('IMP_COB_DEU').AsCurrency;

         DM1.CdsDetalle.Next
      End;
      VTOTCOB:=xEnvio;
      dbgDetDevFSC.ColumnByName('IMP_COB_DEU').FooterValue := FormatCurr('###,##0.#0', xEnvio);

  //Me posiciono nuevamente en el posicion marcada
   DM1.CdsDetalle.GotoBookmark(B);
   DM1.CdsDetalle.EnableControls;
   DM1.CdsDetalle.FreeBookmark(B);

end;


procedure TfDetalleDevFSC.FormCreate(Sender: TObject);
begin

   dbgDetDevFSC.Selected.clear;
   dbgDetDevFSC.Selected.Add('COR_COB_DEU'#9'05'#9'Corr.~Deuda'#9#9);
   dbgDetDevFSC.Selected.Add('IMP_COB_DEU'#9'10'#9'Importe~Cobrado'#9#9);
   dbgDetDevFSC.Selected.Add('TIP_MOV_DEU'#9'4'#9'Tip~Mov'#9#9);
   dbgDetDevFSC.Selected.Add('FEC_COB_DEU'#9'10'#9'Fecha~Cobro'#9#9);
   dbgDetDevFSC.Selected.Add('FORPAGABR'#9'10'#9'For.~Pag.'#9#9);
   dbgDetDevFSC.Selected.Add('NROOPE'#9'12'#9'Numero~Operación'#9#9);
   dbgDetDevFSC.Selected.Add('FOPERAC'#9'10'#9'Fecha~Operación'#9#9);
   dbgDetDevFSC.Selected.Add('EST_COB_DES'#9'13'#9'Estado'#9#9);
   dbgDetDevFSC.Selected.Add('FORPAGABR'#9'5'#9'For.~Pag.'#9#9);
   dbgDetDevFSC.Selected.Add('OFDESNOM'#9'15'#9'Oficina'#9#9);
   dbgDetDevFSC.DataSource := Dm1.dsDetalle;
   TNumericField(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU')).DisplayFormat:='###,###.#0';


end;

procedure TfDetalleDevFSC.FormActivate(Sender: TObject);
VAR XSQL,vOFI_CREACION,vFORPAGID:STRING;
begin
  actfootDetFSC;

  XSQL:='Select NUM_DEU,FEC_APL_FSC,FORPAGID,OFI_CREACION ,'+
        ' IMP_APL_FSC,IMP_COB_FSC,IMP_EXC_DEU,IMP_EXC_DEV '+
        ' From COB_FSC_DEUDA_FSC_CAB '+
        'Where Asoid='''+dm1.cdsDetalle.FieldByname('Asoid').AsString+''' '+
        'And Num_Deu='''+dm1.cdsDetalle.FieldByname('Num_deu').AsString+''' ';
  Dm1.cdsDFam.Close;
  Dm1.cdsDFam.DataRequest(xsql);
  Dm1.cdsDFam.Open;
  lblNumPre2.Caption := Dm1.cdsDFam.FieldByname('NUM_DEU').AsString;
  lblFecPre2.Caption := Dm1.cdsDFam.FieldByname('FEC_APL_FSC').AsString;
  VOFI_CREACION      := Dm1.cdsDFam.FieldByname('OFI_CREACION').AsString;
  VFORPAGID          := Dm1.cdsDFam.FieldByname('FORPAGID').AsString;
  VIMP_APL_FSC       := Dm1.cdsDFam.FieldByname('IMP_APL_FSC').AsCurrency;
  VIMP_COB_FSC       := Dm1.cdsDFam.FieldByname('IMP_COB_FSC').AsCurrency;
  VIMP_EXC_DEU       := Dm1.cdsDFam.FieldByname('IMP_EXC_DEU').AsCurrency;
  VIMP_EXC_DEV       := Dm1.cdsDFam.FieldByname('IMP_EXC_DEV').AsCurrency;

  TNumericField(Dm1.cdsDFam.FieldByname('IMP_APL_FSC')).DisplayFormat:='###,###.#0';


  XSQL:='Select OFDESNOM From APO110 WHERE OFDESID='''+vOFI_CREACION+''' ';
  Dm1.cdsDFam.Close;
  Dm1.cdsDFam.DataRequest(xsql);
  Dm1.cdsDFam.Open;
  lblLugarGenera.Caption:=Dm1.cdsDFam.FieldByName('OFDESNOM').AsString;

  XSQL:='Select FORPAGODES From COB101 WHERE FORPAGOID='''+vFORPAGID+''' ';
  Dm1.cdsDFam.Close;
  Dm1.cdsDFam.DataRequest(xsql);
  Dm1.cdsDFam.Open;
  lblTipCre2.Caption:=Dm1.cdsDFam.FieldByName('FORPAGODES').AsString;

end;

procedure TfDetalleDevFSC.dbgDetDevFSCCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin

    If   (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'COB') Then AFont.Color  := clGreen ;
    If   (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'EXC') Then AFont.Color  := clBlue;
    If   (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'DEV') Then AFont.Color  := clRed;

    If Highlight then
      begin
         ABrush.Color := clblue;
         If (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'EXC') Then
            Begin
             Afont.Color := clyellow;
             //AFont.Style := [fsBold];
            End;
         If (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'DEV') Then
            Begin
             Afont.Color := $008C8CFF;
             //AFont.Style := [fsBold];
            End;

         If (DM1.cdsDetalle.FieldByName('TIP_MOV_DEU').asstring = 'COB') Then
            Begin
             Afont.Color := clwhite;
             //AFont.Style := [fsBold];
           end;
     End;
end;

procedure TfDetalleDevFSC.BitPrintClick(Sender: TObject);
begin

  If DM1.CdsDetalle.RecordCount=0 Then
    Begin
      ShowMessage('No existe información para mostrar');
      exit;
    End;

  ppBDE1.DataSource  := dm1.dsDetalle;
  LblCodMod5.Caption := dm1.cdsAso.fieldbyname('ASOCODMOD').AsString;
  lblNomGen3.Caption := dm1.cdsAso.fieldbyname('ASOAPENOM').AsString;
  lblUse2.Caption    := dm1.cdsAso.fieldbyname('USEID').AsString;
  lblUser.Caption    := Dm1.wUsuario;
  ppRepDetCob.Print;
  ppRepDetCob.Stop;
 //ppD1.ShowModal;
end;

procedure TfDetalleDevFSC.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Dm1.cdsDFam.Close;
 Dm1.cdsDFam.IndexFieldNames:='';
 Dm1.cdsDFam.Filter:='';
end;

procedure TfDetalleDevFSC.ppVariable2Print(Sender: TObject);
begin
  ppVariable2.Value :=  VIMP_APL_FSC;
  ppVariable3.Value  := VIMP_COB_FSC-VIMP_EXC_DEU;
  ppVariable4.Value :=  VIMP_APL_FSC - ( VIMP_COB_FSC-VIMP_EXC_DEU );
  ppVariable5.Value :=  VIMP_EXC_DEU;
  ppVariable6.Value :=  VIMP_EXC_DEV;
  ppVariable7.Value :=  VIMP_EXC_DEU-VIMP_EXC_DEV;
end;

procedure TfDetalleDevFSC.BtnExcelClick(Sender: TObject);

 Begin

   If DM1.CdsDetalle.RecordCount=0 Then
    Begin
      ShowMessage('No existe información para mostrar');
      exit;
    End;

   With dbgDetDevFSC, dbgDetDevFSC.ExportOptions Do
   Begin
      ExportType := wwgetSYLK;
      FileName := 'Reporte.slk';
      Opciones(dbgDetDevFSC.ExportOptions);
      dbgDetDevFSC.ExportOptions.TitleName := 'Detalle de la Devolución al FSC';
      Save;
      If Not (esoClipboard In Options) Then
         ShellExecute(Handle, 'Open', PChar(dbgDetDevFSC.exportoptions.Filename), Nil, Nil, sw_shownormal);
   End;


 End;

procedure TfDetalleDevFSC.Opciones(AOptions: TwwExportOptions);
begin
   AOptions.Options := [esoDblQuoteFields, esoShowFooter];
   AOptions.Options := AOptions.Options + [esoShowTitle];
   AOptions.Options := AOptions.Options + [esoShowHeader];
   AOptions.Options := AOptions.Options + [esoShowRecordNo];
   AOptions.Options := AOptions.Options + [esoEmbedURL];
   AOptions.Options := AOptions.Options + [esoDynamicColors];
   AOptions.Options := AOptions.Options + [esoShowAlternating];
end;

procedure TfDetalleDevFSC.dbgDetDevFSCDblClick(Sender: TObject);
begin
    If FormatDateTime('DD/MM/YYYY',Dm1.cdsDetalle.FieldByName('HOR_COB_DEU').AsDateTime)<>
         FormatDateTime('DD/MM/YYYY',Dm1.cdsDetalle.FieldByName('FEC_COB_DEU').AsDateTime) Then
     ShowMessage('Usuario :  '+DM1.cdsDetalle.FieldByName('USU_COB_DEU').AsString+#13+#13+'Fecha De Registro :  '+DM1.cdsDetalle.FieldByName('FEC_COB_DEU').AsString+#13+#13+'Observ. :  '+DM1.cdsDetalle.FieldByName('OBS_COB_DEU').AsString  )
  Else
     ShowMessage('Usuario :  '+DM1.cdsDetalle.FieldByName('USU_COB_DEU').AsString+#13+#13+'Fecha De Registro :  '+DM1.cdsDetalle.FieldByName('HOR_COB_DEU').AsString+#13+#13+'Observ. :  '+DM1.cdsDetalle.FieldByName('OBS_COB_DEU').AsString  );
end;

procedure TfDetalleDevFSC.dbgDetDevFSCIButtonClick(Sender: TObject);
VAR XSALDO:CURRENCY;
begin


   If DM1.NivelUsuario(DM1.wUsuario) >= 2 Then
      Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
      End;


  XSALDO:=  DM1.cdsMGrupo.FieldByName('IMP_APL_FSC').AsCurrency -
            CalculaSaldo(DM1.cdsMGrupo.FieldByName('NUM_DEU').asstring,DM1.cdsMGrupo.FieldByName('ASOID').asstring);
  If XSALDO=0 Then
    Begin
      MessageDlg('La deuda esta CANCELADA !!!', mtError, [mbOk], 0);
      Exit;
    End;
  Try
    fDevFsc:= TfDevFsc.create(self);
    fDevFsc.EdtMonSal.text := currtostr(xsaldo);
    fDevFsc.Showmodal;
  Finally
    fDevFsc.Free;
    TNumericField(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU')).DisplayFormat:='###,###.#0';
  End;

end;

function TfDetalleDevFSC.CalculaSaldo(xnumdeu, xasoid: string): currency;
var xsql:string;
    xPagos:Currency;
begin

  Result :=0;
  XSQL:='Select sum(Nvl(IMP_COB_DEU,0)) Pagado From  COB_FSC_PAGOS_AL_FSC Where NUM_DEU='''+XNUMDEU+''' AND ASOID='''+XASOID+''' AND EST_COB_COD NOT IN (''13'',''04'') ';
  Dm1.cdsQry.Close;
  Dm1.cdsQry.DataRequest(XSQL);
  Dm1.cdsQry.Open;

  If Dm1.cdsQry.RecordCount>0 Then xPagos:=Dm1.cdsQry.FieldByname('Pagado').AsCurrency Else xPagos:=0;

  Result := xPagos;

end;

procedure TfDetalleDevFSC.BitAnularClick(Sender: TObject);

Var Xsql,xestfon,xUser,xCrefPag:string;
    Boton:Integer;
    xRegistro: TBookmark;

begin


   If DM1.NivelUsuario(DM1.wUsuario)<= 2 Then
      Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
      End;



   If DM1.cdsDetalle.FieldByName('CNTFLAG').AsString='S' Then
      Begin
       MessageDlg(' OPERACION CONTABILIZADA NO SE PUEDEN ANULAR !!! ', mtError,[mbOk],0);
       Exit;
      End;

   If DM1.cdsDetalle.FieldByName('FORPAGID').AsString<>'02' Then
      Begin
        MessageDlg('SOLO TIENE AUTORIZACION PARA ANULAR PAGOS EN EFECTIVO ', mtError,[mbOk],0);
        Exit;
      End;


   If DM1.NivelUsuario(DM1.wUsuario)= 2 Then
       Begin
         If DM1.cdsDetalle.FieldByName('OFI_CREACION').AsString<>DM1.xOfiDes Then
           Begin
             MessageDlg(' NO PUEDE ANULAR CUOTAS QUE NO SE CANCELARON EN ESTE ORIGEN DE OPERACIONES!!! ', mtError,[mbOk],0);
             Exit;
           End;
       End;

    If DM1.cdsDetalle.FieldByName('FOPERAC').AsString <>  DateToStr(DM1.FechaSys) Then
       Begin
         MessageDlg('LA ANULACION DE PAGOS EN EFECTIVO SOLO ES POSIBLE EL MISMO DIA DE LA TRANSACCION!!!', mtError, [mbOk], 0);
         Exit;
       End;


xUser    :=DM1.cdsDetalle.FieldByName('USU_COB_DEU').AsString;
xCrefPag :=DM1.cdsDetalle.FieldByName('FEC_COB_DEU').AsString;


xSQL:='SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO='+QuotedStr(xUser)+' AND FECTRANS='+QuotedStr(xCrefPag);
DM1.cdsQry5.Close;
DM1.cdsQry5.DataRequest(xSQL);
DM1.cdsQry5.Open;
If DM1.cdsQry5.RecordCount > 0 Then
   Begin
      DM1.cdsQry5.Close;
      MessageDlg('Liquidación De Cierre De Caja , Ya Fue Emitido..!', mtError, [mbOk], 0);
      Exit;
   End;
   DM1.cdsQry5.Close;


    DM1.xSgr:='ANUDEVFSC';
    Boton := Application.MessageBox ('¿Está Seguro De Anular El Pago De Este Documento?','Anular Pagos',MB_YESNO+MB_ICONQUESTION);

    If Boton = ID_YES Then
      Begin
      xRegistro:=DM1.cdsCuotas.GetBookmark;
      Begin
        fMenObs:=Nil;
        fMenObs := tfMenObs.Create(Self) ;
        fMenObs.Caption := 'Anulación De Pagos Por Devolución Al FSC ';
        fMenObs.Showmodal;
        fMenObs.Free;
      End;

       Close;
       DM1.xSgr:='FSC';
       DM1.cdsCuotas.GotoBookmark(xRegistro);
       FormActivate(SELF);
       FDEUfsc.ConFSC;
       FDEUfsc.DetFSC;
       FDEUfsc.ActfootCabFSC;
       FDetalleDevFSC.actfootDetFSC;
       fDetalleDevFSC.FormActivate(self);
       DM1.CrgDatos;
       TNumericField(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU')).DisplayFormat:='###,###.#0';
     End;
end;

procedure TfDetalleDevFSC.BitSalirClick(Sender: TObject);
begin
  Close;
end;

// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
procedure TfDetalleDevFSC.bbtnComprobClick(Sender: TObject);
var
  sNumDeuda, xSQL, sNroOpe, xAsoid   : String;
  Boton : Integer;
begin
   If DM1.CdsDetalle.FieldByname('FORPAGID').AsString = '02' Then
   Begin
      xAsoid := DM1.CdsDetalle.FieldByname('ASOID').AsString;
      sNumDeuda := DM1.CdsDetalle.FieldByname('NUM_DEU').AsString;
      sNroOpe := DM1.CdsDetalle.FieldByname('NROOPE').AsString;

      If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
      Begin
         If ControlImpresionFSC(xAsoId, sNumDeuda, sNroOpe) Then
         Begin
            Boton := Application.MessageBox('¿ESTÁ SEGURO DE HABILIAR LA REIMPRESIÓN DEL COMPROBANTE?', 'Detalle de Pagos', MB_YESNO + MB_ICONQUESTION);
            If Boton = ID_YES Then
            Begin
               xSQL:='UPDATE COB_FSC_PAGOS_AL_FSC SET IMPCAJA=NULL '
                    +' WHERE ASOID=' + QuotedStr(xAsoid) + ' AND NUM_DEU=' + QuotedStr(sNumDeuda)
                    + ' AND FORPAGID=''02'' AND NROOPE='+ QuotedStr(sNroOpe)+' AND EST_COB_COD NOT IN (''04'',''13'') ';
               DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               MessageDlg(' IMPRESION DE COMPROBANTE HABILITADA !!! ', mtInformation, [mbOk], 0);
            End;
         End;
      End;

      If ControlImpresionFSC(xAsoId, sNumDeuda, sNroOpe) Then
      Begin
         MessageDlg(' RECIBO YA FUE IMPRESO, NECESITA AUTORIZACION DEL NIVEL 3 !!! ', mtError, [mbOk], 0);
         Exit;
      End
      Else
      Begin
         ImpReciboEfeFSC;

         If DM1.NivelUsuario(DM1.wUsuario) = 1 Then
         Begin
            xSQL:='UPDATE COB_FSC_PAGOS_AL_FSC SET IMPCAJA=''I'' '
                 +' WHERE ASOID=' + QuotedStr(xAsoid) + ' AND NUM_DEU=' + QuotedStr(sNumDeuda)
                 + ' AND FORPAGID=''02'' AND NROOPE='+ QuotedStr(sNroOpe)+' AND EST_COB_COD NOT IN (''04'',''13'') ';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         End;

      End;
   End;
end;
// Fin  HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC

// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
procedure TfDetalleDevFSC.ImpReciboEfeFSC;
  var xMeses:String;
    xCremToCob:Currency;
    xInt:Real;
    xLin:Integer;
begin

     mTexto01.Text:=''; mTexto02.Text:='';
     Documento01.Caption:='Comprobante De Ingreso N° : '+Dm1.CdsDetalle.fieldbyname('NROOPE').asstring;  // U EdtDocPag.Text;
     Documento02.Caption:=Documento01.Caption;
     DBMonto01.Caption  :='S/ '+FormatFloat('###,###.#0',Dm1.Valores(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU').asstring));     // EdtMonCob.text
     DBMonto02.Caption  :=DBMonto01.Caption;
     Asoapenom01.Caption:=Copy(Trim(DM1.cdsAso.FieldByname('ASOAPENOMDNI').AsString),1,40);
     Asoapenom02.Caption:=Asoapenom01.Caption;
     xInt               :=Int(Dm1.Valores(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU').asstring));      // Int(Dm1.Valores(EdtMonCob.text));
     NumLet01.Caption   :='('+Trim(DM1.xIntToLletras(StrToInt(FloatToStr(xInt)),Dm1.Valores(Dm1.CdsDetalle.fieldbyname('IMP_COB_DEU').asstring)))+')';
     NumLet02.Caption   :=NumLet01.Caption;

     mTexto01.Lines.Add('POR CONCEPTO  : (Devolución al FSC, Deuda N°'+DM1.CdsDetalle.FieldByname('NUM_DEU').AsString+')');
     mTexto01.Lines.Add('');
     mTexto01.Lines.Add('----------------------------------------------------------');
     mTexto02.Lines.Add('POR CONCEPTO  : (Devolución al FSC, Deuda N°'+DM1.CdsDetalle.FieldByname('NUM_DEU').AsString+')');
     mTexto02.Lines.Add('');
     mTexto02.Lines.Add('----------------------------------------------------------');
     Fecha01.Caption:='Jesús Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy', Dm1.CdsDetalle.fieldbyname('FEC_COB_DEU').AsDateTime )
                     +' - '+TimeToStr(Dm1.CdsDetalle.fieldbyname('HOR_COB_DEU').AsDateTime);
     Fecha02.Caption:=Fecha01.Caption;
     Usuario01.Caption:=Trim(DM1.CrgDescrip('USERID='+QuotedStr(DM1.CdsDetalle.FieldByname('USU_COB_DEU').AsString),'TGE006','USERNOM'));
     Usuario02.Caption:=Usuario01.Caption;

     RpRecCuo.Print;
     RpRecCuo.Cancel;

end;
// Fin  HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC

// Inicio HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
function TfDetalleDevFSC.ControlImpresionFSC(xAsoId, xNumDeuda, xNroOpe: string): Boolean;
var xSQL:String;
begin
   xSQL:='SELECT ASOID FROM COB_FSC_PAGOS_AL_FSC '
        +' WHERE ASOID='+QuotedStr(xAsoId)+' AND NUM_DEU='+QuotedStr(xNumDeuda)+' AND NROOPE='+ QuotedStr(xNroOpe)
        +  ' AND IMPCAJA=''I'' AND FORPAGID=''02'' AND EST_COB_COD NOT IN (''04'',''13'') ';
   Result := False;
   If DM1.CountReg(xSQL) > 0 Then Result := True;
end;
// Fin  HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC

end.
//FINAL HPP_201103_CAJ

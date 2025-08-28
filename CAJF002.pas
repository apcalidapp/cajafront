////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJF002.pas
// Formulario              : fDevFsc 
// Fecha de Creación       :
// Autor                   : EQUIPO DE SISTEMAS
// Objetivo                : FORMULARIO DE DEVOLUCIONES AL FONDO SOLIDARIO DE CONTINGENCIA
//                           GRABA EL PAGO Y EMITE RECIBO  
// Actualizaciones
// INICIO HPP_201103_CAJ
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

unit CAJF002;

interface

uses
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, wwdblook, ExtCtrls, ppBands,
  ppStrtch, ppMemo, ppCtrls, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv,
  ppProd, ppReport, Mask, wwdbedit;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

type
  TfDevFsc = class(TForm)
    Label3: TLabel;
    Label9: TLabel;
    EdtMonCob: TEdit;
    BitGrabar: TBitBtn;
    BitSalir: TBitBtn;
    grbOperacion: TGroupBox;
    DtpFecAct: TDateTimePicker;
    Label7: TLabel;
    Label8: TLabel;
    grbObservacion: TGroupBox;
    mObsPag: TMemo;
    grbForPag: TGroupBox;
    DBLCTipCob: TwwDBLookupCombo;
    EdtForPago: TEdit;
    EdtPreBco: TEdit;
    EdtDocPag: TEdit;
    Panel1: TPanel;
    EdtMonSal: TEdit;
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
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    pnlRedondeo: TPanel;
    Label1: TLabel;
    dbePagadoRed: TwwDBEdit;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    procedure FormCreate(Sender: TObject);
    procedure DBLCTipCobChange(Sender: TObject);
    procedure DBLCTipCobExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BitGrabarClick(Sender: TObject);
    procedure EdtMonCobKeyPress(Sender: TObject; var Key: Char);
    procedure EdtMonCobExit(Sender: TObject);
    procedure EdtMonSalChange(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure EdtMonSalDblClick(Sender: TObject);
  private
    { Private declarations }
    Function GnrEfeFSC():string;
  public
    procedure ImpReciboEfeFSC();
    { Public declarations }
  end;

var
  fDevFsc: TfDevFsc;

implementation

uses CAJDM1, CAJF001, COBF005;



{$R *.dfm}

procedure TfDevFsc.FormCreate(Sender: TObject);
VAR XSQL:string;
begin
   BitGrabar.Enabled    := True;
   EdtMonCob.Enabled    := True;
   SysLocale.MiddleEast := true;
   EdtMonCob.BiDiMode   := bdRightToLeft;
   EdtMonSal.BiDiMode   := bdRightToLeft;


     DM1.xArea:='CAJ';  
     DtpFecAct.Date := DM1.FechaSys;
     XSQL :='SELECT  FORPAGOID,FORPAGODES  FROM COB101 ';
     DM1.cdsFormaPago.Close;
     DM1.cdsFormaPago.DataRequest(xSql);
     DM1.cdsFormaPago.Open;
     DBLCTipCob.LookupTable := DM1.cdsFormaPago;
     DBLCTipCob.LookupField := 'FORPAGOID';
     {If DM1.cdsFormaPago.RecordCount > 0 Then grbForPag.Enabled := True  Else grbForPag.Enabled := False; }
     DBLCTipCob.Text :='02';
     mObsPag.Text :='Pago por Concepto de Devolución al FSC';
end;

procedure TfDevFsc.DBLCTipCobChange(Sender: TObject);
begin
   DM1.cdsFormaPago.Locate('FORPAGOID', VarArrayOf([DBLCTipCob.Text]),[]);
   EdtForPago.Text := Dm1.cdsFormaPago.FieldByname('FORPAGODES').AsString;
end;

procedure TfDevFsc.DBLCTipCobExit(Sender: TObject);
begin

   DM1.cdsFormaPago.Locate('FORPAGOID', VarArrayOf([DBLCTipCob.Text]),[]);
   EdtForPago.Text := Dm1.cdsFormaPago.FieldByname('FORPAGODES').AsString;

end;

procedure TfDevFsc.FormKeyPress(Sender: TObject; var Key: Char);
begin
 If Key = #13 Then
    begin
      Key := #0;
      Perform(CM_DialogKey, VK_TAB, 0);
    end;
end;

procedure TfDevFsc.BitGrabarClick(Sender: TObject);
VAR xRecEfe,XSQL:STRING;
begin

    If DM1.Valores(EdtMonCob.Text)<=0 Then
       Begin
         MessageDlg(' No Se Puede Registrar Montos Menores o Iguales a Cero ', mtError,[mbOk],0);
         Exit;
       End;

    If (DM1.Valores(EdtMonCob.Text)>DM1.Valores(EdtMonSal.Text)) Then
       Begin
         MessageDlg(' No Se Puede Registrar Montos Mayores Al Saldo ', mtError,[mbOk],0);
         Exit;
       End;


     xRecEfe:=GnrEfeFSC; EdtDocPag.Text:=xRecEfe;
     If Length(Trim(xRecEfe))=0 Then
       Begin
         Screen.Cursor:=crDefault;
         MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError,[mbOk],0);
         Exit;
       End;


       XSQL:='Begin SP_DEV_AL_FSC('''+DM1.cdsAso.FieldByname('ASOID').AsString+''','+
                     CurrToStr(Dm1.Valores(EdtMonCob.Text))+','+
                     ''''+DM1.wUsuario+''','+
                     'SYSDATE,NULL,NULL,TO_CHAR(SYSDATE,''YYYYMM''),'+
                     ''''+xRecEfe+''',TO_DATE(SYSDATE),''02'',NULL,NULL,NULL,'+
                     ''''+Trim(mObsPag.Lines.Text)+'''); End; ';
       DM1.DCOM1.AppServer.EjecutaSql(XSQL);              

       FDEUfsc.ConFSC;
       FDEUfsc.DetFSC;
       FDEUfsc.ActfootCabFSC;
       FDetalleDevFSC.actfootDetFSC;
       fDetalleDevFSC.FormActivate(self);
       DM1.CrgDatos;
     //Imprimo el Recibo
       ImpReciboEfeFSC;
       BitGrabar.Enabled := False;
       EdtMonCob.Enabled := False;;
end;

function TfDevFsc.GnrEfeFSC: string;

var xCorrAct:Integer;
    xCorrEfe,xSQL:String;
begin
xSQL:='SELECT CREAREA,TIPO,CANCUO,CORREANO FROM CRE206 WHERE CREAREA=''COB'' AND TIPO=''9'' AND CORREANO='+QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)),7,4))+' AND CANCUO IS NOT NULL';
DM1.cdsDfam.Close;
DM1.cdsDfam.DataRequest(xSQL);
DM1.cdsDfam.Open;
If DM1.cdsDfam.RecordCount=1 Then
   Begin
     xCorrAct:= StrToInt(DM1.cdsDfam.fieldbyname('CANCUO').AsString) + 1;
     xCorrEfe:= Format('%.10d',[xCorrAct]);
     XSQL    := 'UPDATE CRE206 SET  CANCUO='''+xCorrEfe+''' WHERE '+
                'CREAREA=''COB'' AND TIPO=''9'' AND CORREANO='+QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)),7,4));
     DM1.DCOM1.AppServer.EjecutaSql(XSQL);
   End
Else
   Begin
     xCorrAct:= 1;
     xCorrEfe:= Format('%.10d',[xCorrAct]);
     XSQL    := 'INSERT INTO CRE206(CREAREA,CORREANO,TIPO,CANCUO) VALUES(''COB'','+QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)),7,4))+',''9'','''+xCorrEfe+''')';
     DM1.DCOM1.AppServer.EjecutaSql(XSQL);
   End;


 xSQL:='SELECT CREAREA,TIPO,CANCUO,CORREANO FROM CRE206 WHERE CREAREA=''COB'' AND TIPO=''9'' AND CORREANO='+QuotedStr(Copy(Trim(DateToStr(DM1.FechaSys)),7,4))+' AND CANCUO IS NOT NULL';
 DM1.cdsQry2.Close;
 DM1.cdsQry2.DataRequest(xSQL);
 DM1.cdsQry2.Open;

 If DM1.Valores(Trim(xCorrEfe))>DM1.Valores(TRIM(DM1.cdsQry2.fieldbyname('CANCUO').AsString)) Then xCorrEfe:='';
 DM1.cdsQry2.Close;
 Result:=xCorrEfe;

 DM1.cdsDfam.Close;

end;

procedure TfDevFsc.EdtMonCobKeyPress(Sender: TObject; var Key: Char);
begin
  If Key In ['Ç','º',' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
     Key :=#0;
end;

procedure TfDevFsc.EdtMonCobExit(Sender: TObject);
begin
If Length(Trim(EdtMonCob.Text))=0 Then
   Begin
     EdtMonCob.Text:='0.00' ;
   End;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
 EdtMonCob.Text :=FormatFloat('###,###.00',DM1.Valores(EdtMonCob.Text));
 dbePagadoRed.Text:=FormatFloat('###,###.00',DM1.FTrunc_ORA( DM1.Valores(EdtMonCob.Text),1));
 pnlRedondeo.Visible:=False;
 if EdtMonCob.Text<>dbePagadoRed.Text then
    pnlRedondeo.Visible:=True;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

end;

procedure TfDevFsc.EdtMonSalChange(Sender: TObject);
begin
EdtMonSal.Text :=FormatFloat('###,###.00',DM1.Valores(EdtMonSal.Text));
end;

procedure TfDevFsc.BitSalirClick(Sender: TObject);
begin
 Close;
end;

procedure TfDevFsc.ImpReciboEfeFSC;
  var xMeses:String;
    xCremToCob:Currency;
    xInt:Real;
    xLin:Integer;
begin
     mTexto01.Text:=''; mTexto02.Text:='';
     //TNumericField(DM1.cdsQry2.fieldbyname('CREMTOCOB')).DisplayFormat:='###,###.#0';

     Documento01.Caption:='Comprobante De Ingreso N° : '+EdtDocPag.Text;
     Documento02.Caption:=Documento01.Caption;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
     DBMonto01.Caption  :='S/ '+FormatFloat('###,###.#0',Dm1.Valores(EdtMonCob.text));
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
     DBMonto02.Caption  :=DBMonto01.Caption;
     Asoapenom01.Caption:=Copy(Trim(DM1.cdsAso.FieldByname('ASOAPENOMDNI').AsString),1,40);
     Asoapenom02.Caption:=Asoapenom01.Caption;
     xInt               :=Int(Dm1.Valores(EdtMonCob.text));
     NumLet01.Caption   :='('+Trim(DM1.xIntToLletras(StrToInt(FloatToStr(xInt)),Dm1.Valores(EdtMonCob.text)))+')';
     NumLet02.Caption   :=NumLet01.Caption;

     mTexto01.Lines.Add('POR CONCEPTO  : (Devolución al FSC, Deuda N°'+DM1.cdsMGrupo.FieldByname('NUM_DEU').AsString+')');
     mTexto01.Lines.Add('');
     mTexto01.Lines.Add('----------------------------------------------------------');
     mTexto02.Lines.Add('POR CONCEPTO  : (Devolución al FSC, Deuda N°'+DM1.cdsMGrupo.FieldByname('NUM_DEU').AsString+')');
     mTexto02.Lines.Add('');
     mTexto02.Lines.Add('----------------------------------------------------------');
     Fecha01.Caption:='Jesús Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
     Fecha02.Caption:=Fecha01.Caption;
     Usuario01.Caption:=Trim(DM1.CrgDescrip('USERID='+QuotedStr(DM1.wUsuario),'TGE006','USERNOM'));
     Usuario02.Caption:=Usuario01.Caption;

     RpRecCuo.Print;
     RpRecCuo.Cancel;

end;

procedure TfDevFsc.EdtMonSalDblClick(Sender: TObject);
begin
 EdtMonCob.Text:=EdtMonSal.Text;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
 dbePagadoRed.Text:=FormatFloat('###,###.00',DM1.FRoundUp_ORA( DM1.Valores(EdtMonCob.Text), 1 ));
 pnlRedondeo.Visible:=False;
 if EdtMonCob.Text<>dbePagadoRed.Text then
    pnlRedondeo.Visible:=True;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
end;

end.
//FINAL HPP_201103_CAJ

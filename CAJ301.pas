unit CAJ301;
// Inicio Uso Estándares          : 01/08/2011
// Unidad                         : CAJ301
// Formulario                     : fCobAport
// Fecha de Creación              : 02/01/2012
// Autor                          : Sistemas.
// Objetivo                       : Pago de Aportes
// HPC_201701_CAJ                 : Modificacion Reporte de impresion pago por aportes
// HPC_201702_CAJ                 : Modificación al calcular los aportes pendientes
// HPC_201801_CAJ                 : Permitir el cobro de cuotas futuras de los aportes de los Docentes Activos (DO) que deseen hacerlo.
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, fcButton, fcImgBtn, fcShapeBtn,SIPSvcUTIL,uLkJSON,
  wwdbdatetimepicker, Mask, wwdbedit, Buttons, Wwdbigrd, Grids, Wwdbgrid, DB,
  ppBands, ppPrnabl, ppClass, ppCtrls, ppCache, ppProd, ppReport, ppComm,
  ppRelatv, ppDB, ppDBPipe, ppStrtch, ppMemo;

type
  TfCobAport = class(TForm)
    Panel4: TPanel;
    edtOfDes: TEdit;
    bFirma: TBevel;
    bFoto: TBevel;
    ImagAso: TImage;
    ImaFirma: TImage;
    z2bbtnSalir: TfcShapeBtn;
    GroupBox1: TGroupBox;
    EdtCodMod: TEdit;
    GroupBox5: TGroupBox;
    dbeApeNom: TwwDBEdit;
    GroupBox3: TGroupBox;
    dbeDNI: TwwDBEdit;
    Panel5: TPanel;
    dbdtpFechaSol: TwwDBDateTimePicker;
    GroupBox2: TGroupBox;
    EdtTipAso: TEdit;
    edtSituacion: TEdit;
    dtgDetApo: TwwDBGrid;
    BitMstApo: TfcShapeBtn;
    lblPorPagar: TLabel;
    Shape1: TShape;
    BitGrabar: TBitBtn;
    BitPagosAnteriores: TBitBtn;
    GroupBox4: TGroupBox;
    EdtLugPro: TEdit;
    edtUProceso: TEdit;
    EdtUPago: TEdit;
    edtDesPago: TEdit;
    EdtCodUse: TEdit;
    edtDesUse: TEdit;
    DbRecApo: TppDBPipeline;
    BitMasMeses: TBitBtn;
    RpRecApo: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppLabel3: TppLabel;
    ppLabel2: TppLabel;
    ppLabel4: TppLabel;
    ppLabel19: TppLabel;
    DBMonto01: TppLabel;
    DBMonto02: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppLabel18: TppLabel;
    Documento01: TppLabel;
    pplMontosol: TppLabel;
    Asoapenom01: TppLabel;
    Usuario01: TppLabel;
    NumLet01: TppLabel;
    ppLabel14: TppLabel;
    Documento02: TppLabel;
    pplMontosol2: TppLabel;
    pplCredid2: TppLabel;
    Asoapenom02: TppLabel;
    Usuario02: TppLabel;
    NumLet02: TppLabel;
    lblCopia01: TppLabel;
    lblCopia02: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLabel5: TppLabel;
    mTexto01: TppMemo;
    mTexto02: TppMemo;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppFooterBand1: TppFooterBand;
    Fecha01: TppLabel;
    Fecha02: TppLabel;
    //Inicio: HPC_201701_CAJ
    ppDBMemo1: TppDBMemo;
    ppDBMemo2: TppDBMemo;
    //Fin: HPC_201701_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    pnlRedondeo: TPanel;
    Label1: TLabel;
    dbePagadoRed: TwwDBEdit;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    procedure FormActivate(Sender: TObject);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitPagosAnterioresClick(Sender: TObject);
    procedure BitGrabarClick(Sender: TObject);
    procedure BitMstApoClick(Sender: TObject);
    procedure dtgDetApoDblClick(Sender: TObject);
    procedure ImagAsoDblClick(Sender: TObject);
    procedure ImaFirmaDblClick(Sender: TObject);
    procedure BitMasMesesClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cargarImaganesDNI;
  private

    { Private declarations }
    function SumaPago:String;
    function GrbCorrelativo:String;
    function MaxPeriodo:String;
  public
    { Public declarations }
    Reg : TlkJSONobject;
  end;

var
  fCobAport: TfCobAport;

implementation

uses CAJDM1, CAJ301a, CAJ201, CAJ301b, CAJ100;

{$R *.dfm}

procedure TfCobAport.FormActivate(Sender: TObject);
begin
  dbdtpFechaSol.Date:=DM1.FechaSys;
  //DM1.xMstRn:='Apo'; DM1.CargaDatosReniec(DM1.cdsAso.FieldByName('ASODNI').AsString );
  cargarImaganesDNI;
end;

procedure  TfCobAport.cargarImaganesDNI;
begin
//--Ir al servicio de consulta de Reniec en General--//
  IF DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'ACT_RENIEC_MAESTRO')='S' THEN
  Begin
    Try
       Reg :=DM1.ConsultaReniec(DM1.cdsAso.FieldByName('ASODNI').AsString,'000441',DM1.wUsuario,false);
    Except
       On E: Exception do
       Begin
          MessageDlg('NO ES POSIBLE CONECTAR CON EL SERVICIO CONSULTA RENIEC!', mtError,[mbOk],0);
          Reg:= nil;
          Exit;
       End;
    End;
    try
      if ( Reg.Field['ERROR'].value <> null ) then
      begin
        MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
        Exit;
      end;
    except
      on E: Exception do
      begin
      end;
    end;

    if ( (Reg.Field['ICONO'].value = 0) and (Reg.Field['MENSAJE'].value <> null) ) then
    begin
      MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
      Exit;
    end;
  end
  else
  begin
     Exit;
  End;
  ShowImageFromBase64(Reg.Field['FOTO'].Value, ImagAso);
  ShowImageFromBase64(Reg.Field['FIRMAJPG'].Value, ImaFirma);
end;

procedure TfCobAport.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfCobAport.FormCreate(Sender: TObject);
begin
  dtgDetApo.SetControlType('CONSEL',fctCheckBox, 'S;N');
end;

procedure TfCobAport.BitPagosAnterioresClick(Sender: TObject);
var xAsoId,xSQL:String;
begin
 Try
    fPagAnter:= TfPagAnter.create(self);
    xAsoId  := DM1.cdsAso.fieldbyname('ASOID').AsString;
    xSQL:='SELECT ASOID,TRANSNOPE,TRANSFOPE,USUARIO,OFDESID,SUM(TRANSMTO) TRANSMTO,COUNT(*) REGISTROS FROM APO301 '+
          'WHERE ASOID='+QuotedStr(xAsoId)+' AND FORPAGOID=''02''  AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSNOPE,TRANSFOPE,USUARIO,OFDESID ORDER BY TRANSFOPE DESC';
    DM1.cdsTResol.Close;
    DM1.cdsTResol.DataRequest(xSQL);
    DM1.cdsTResol.Open;
    TNumericField(DM1.cdsTResol.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsTResol.fieldbyname('REGISTROS')).DisplayFormat:='###,##0';
    //Inicio: HPP_200907_CAJ por JCARBONEL
    //If (DM1.NivelUsuario(DM1.wUsuario)= 1) Then fPagAnter.BitAnular.Enabled:=False;
    fPagAnter.BitAnular.Enabled:=(DM1.NivelUsuario(DM1.wUsuario)= 3);
    //Fin: HPP_200907_CAJ
    fPagAnter.Showmodal;
  Finally
    fPagAnter.Free;
  End;

end;

procedure TfCobAport.BitGrabarClick(Sender: TObject);
var Boton,xLin:Integer;
    //Inicio: HPC_201701_CAJ
    //Modificacion Reporte de impresion pago por aportes
    icc,xPag,xLinPag,xLinTotPag:Integer;
    //Fin: HPC_201701_CAJ
    xAsoid,xSQL,xCorrelativo,xPerIni,xPerFin:String;
    //Inicio: HPC_201701_CAJ
    //Modificacion Reporte de impresion pago por aportes
    xSQLr:String;
    //Fin: HPC_201701_CAJ
    xTot,xMontApo:Real;

    //Inicio: HPC_201701_CAJ
    //Modificacion Reporte de impresion pago por aportes
    xMeses: Array[1..5] Of String;
    //Fin: HPC_201701_CAJ
begin
    //Inicio: HPC_201701_CAJ
    //Modificacion Reporte de impresion pago por aportes
    mTexto01.Text := '';
    mTexto02.Text := '';
    //Fin: HPC_201701_CAJ
 If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
    
 If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)+' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FCIERRE')))>0 Then
    Begin
      MessageDlg('CAJA YA FUE CERRADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
      Exit;
    End;


If Length(Trim(lblPorPagar.Caption))=0 Then lblPorPagar.Caption:='0.00';
If DM1.Valores(lblPorPagar.Caption)=0 Then
   Begin
     MessageDlg('El Monto A Pagar Debe Ser MAYOR Que CERO !!!', mtError, [mbOk], 0);
     Exit;
   End;
Boton := Application.MessageBox ('Seguro de Grabar Esta Transacción ','Modulo De Caja',MB_YESNO+MB_ICONQUESTION);
If Boton = ID_YES Then
   Begin
       xAsoId  := DM1.cdsAso.fieldbyname('ASOID').AsString; DM1.xSgr:='APO';
       xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
       xPerFin:=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2);
       xCorrelativo:=GrbCorrelativo;
       If Length(Trim(xCorrelativo))=0 Then
          Begin
             MessageDlg('NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS!!!', mtError, [mbOk], 0);
             Exit;
          End;
       // inicio: HPP_201102_CAJ
           // Se incluyo control de transacciones, para evitar posibles errores
           // en la grabación de pago por aportes en efectivo.
           Screen.Cursor := crHourGlass;
           DM1.DCOM1.AppServer.SolStartTransaction;
           Try
               DM1.cdsAportes.First;
               While Not DM1.cdsAportes.Eof Do
               Begin
                 If DM1.cdsAportes.FieldByName('CONSEL').AsString='S' Then
                    Begin
                       xSQL:='INSERT INTO APO301(ASOID, TRANSID, USEID, USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, '+
                             'TMONID,TRANSNOPE, TRANSFOPE, TRANSANO, TRANSMES, TRANSMTO, '+
                             'TRANSINTID, USUARIO, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, FORPAGOABR, '+
                             'DPTOID, CIUDID, FREG, HREG, TRANSAAMM,APOSEC,CIAID,OFDESID) VALUES ( '+QuotedStr(DM1.cdsAso.FieldByName('ASOID').AsString)+','+QuotedStr('APORTE')+','+QuotedStr(DM1.cdsAso.FieldByName('USEID').AsString)+','+QuotedStr(Copy(edtDesUse.Text,1,15))+','+QuotedStr(DM1.cdsAso.FieldByName('UPAGOID').AsString)+','+QuotedStr(Copy(edtDesPago.Text,1,15))+','+QuotedStr(DM1.cdsAso.FieldByName('UPROID').AsString)+','+QuotedStr(Copy(edtUProceso.Text,1,15))+','+QuotedStr('N')+','+QuotedStr(xCorrelativo)+','+QuotedStr(DateToStr(DM1.FechaSys))+','+QuotedStr(DM1.cdsAportes.FieldByName('APOANO').AsString)+','+QuotedStr(DM1.cdsAportes.FieldByName('APOMES').AsString)+','+FloatToStr(DM1.cdsAportes.FieldByName('PORPAGAR').AsCurrency)+','+QuotedStr('APO')+','+
                             QuotedStr(DM1.wUsuario)+','+QuotedStr(DM1.cdsAso.FieldByName('ASOCODMOD').AsString)+','+QuotedStr(DM1.cdsAso.FieldByName('ASOCODAUX').AsString)+','+QuotedStr('02')+','+QuotedStr(DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString)+','+QuotedStr('EFE')+','+
                             QuotedStr(DM1.cdsAso.FieldByName('DPTOID').AsString)+','+QuotedStr(DM1.cdsAso.FieldByName('CIUDID').AsString)+','+QuotedStr(DateToStr(DM1.FechaSys))+',SYSDATE,'+QuotedStr(Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2))+','+QuotedStr(Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2))+','+QuotedStr('02')+','+QuotedStr(DM1.xOfiDes)+')' ;
                       DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                    End;
                    DM1.cdsAportes.Next;
               End;
               DM1.DCOM1.AppServer.SolCommit;
               Screen.Cursor := crDefault;
           Except
               DM1.DCOM1.AppServer.SolRollBack;
               Screen.Cursor := crDefault;
               Exit;
           End;
       // fin: HPP_201102_CAJ

       xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
             'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
             'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
       DM1.cdsAportes.Close;
       DM1.cdsAportes.DataRequest(xSQL);
       DM1.cdsAportes.Open;
       TNumericField(DM1.cdsAportes.fieldbyname('APOVALOR')).DisplayFormat:='###,##0.#0';
       TNumericField(DM1.cdsAportes.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
       TNumericField(DM1.cdsAportes.fieldbyname('PORPAGAR')).DisplayFormat:='###,##0.#0';


    // inicio: HPP_201102_CAJ
       // Se incluyó verificación de impresión siempre y cuando el pago por aportes en efectivo se
       // encuentre grabado.
       xSQL:='SELECT ASOID,TRANSANO,TRANSMES,TRANSMTO FROM APO301 '+
             'WHERE ASOID='+QuotedStr(xAsoid)+' AND TRANSFOPE='+QuotedStr(DateToStr(DM1.FechaSys))+' AND TRANSINTID=''APO'' '+
             'AND USUARIO='+QuotedStr(DM1.wUsuario)+' AND FORPAGOID=''02'' AND TRANSNOPE='+QuotedStr(xCorrelativo)+' '+
             'ORDER BY TRANSANO,TRANSMES ';
       If DM1.CountReg(xSQL) > 0 Then
       Begin
          Documento01.Caption:='Comprobante De Ingreso N° : '+xCorrelativo;
          Documento02.Caption:=Documento01.Caption;
          Asoapenom01.Caption:=Trim(DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString)+' ( Cod.Mod : '+Trim(DM1.cdsAso.FieldByName('ASOCODMOD').AsString)+' )';
          Asoapenom02.Caption:=Asoapenom01.Caption;
          xTot             := Int(DM1.Valores(lblPorPagar.Caption));
          NumLet01.Caption := '('+trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)),DM1.Valores(lblPorPagar.Caption)))+')';
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
          DBMonto01.Caption:='S/ '+lblPorPagar.Caption;
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
          DBMonto02.Caption:=DBMonto01.Caption;
          Usuario01.Caption:=DM1.CrgDescrip('USERID='+QuotedStr(DM1.wUsuario),'USERTABLE','USERNOM');
          Usuario02.Caption:=Usuario01.Caption;
          lblPorPagar.Caption:='0.00';
          NumLet02.Caption:=NumLet01.Caption;
          Fecha01.Caption:='Jesùs Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
          Fecha02.Caption:=Fecha01.Caption;
          xSQL:='SELECT ASOID,TRANSANO,TRANSMES,TRANSMTO FROM APO301 WHERE ASOID='+QuotedStr(xAsoid)+' AND TRANSFOPE='+QuotedStr(DateToStr(DM1.FechaSys))+' AND TRANSINTID=''APO'' AND USUARIO='+QuotedStr(DM1.wUsuario)+' AND FORPAGOID=''02'' AND TRANSNOPE='+QuotedStr(xCorrelativo)+' ORDER BY TRANSANO,TRANSMES ';
          DM1.cdsQry2.Close;
          DM1.cdsQry2.DataRequest(xSQL);
          DM1.cdsQry2.Open;
          If DM1.cdsQry2.RecordCount > 0 Then
          Begin
              //Inicio: HPC_201701_CAJ
              //Modificacion Reporte de impresion pago por aportes
              xLinTotPag := 30;
              xSQLr := 'Select 1 item, RPAD('' '',1200,'' '') aporte from dual order by item';
              DM1.cdsQry6.close;
              DM1.cdsQry6.DataRequest(xSQLr);
              DM1.cdsQry6.Open;
             For icc := 1 To 5 Do
               xMeses[icc] := '';
             //Fin: HPC_201701_CAJ
             xMontApo:=0;
             DM1.cdsQry2.First;
             xLin:=0;
             //Inicio: HPC_201701_CAJ
             //Modificacion Reporte de impresion pago por aportes
             xLinPag := 0;
             xPag := 1;
             //Fin: HPC_201701_CAJ
             While Not DM1.cdsQry2.Eof Do
             Begin
                xLin:=xLin + 1;
                //Inicio: HPC_201701_CAJ
                //Modificacion Reporte de impresion pago por aportes
                xLinPag := xLinPag + 1;
                //Fin: HPC_201701_CAJ
                xMontApo:=xMontApo + DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat;
                If xLin<3 Then
                   //Inicio: HPC_201701_CAJ
                   //Modificacion Reporte de impresion pago por aportes
                   xMeses[xPag]:=xMeses[xPag]+DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('TRANSMES').AsString),'S')+'/'+DM1.cdsQry2.FieldByname('TRANSANO').AsString+'= '+DM1.StrSpace(FormatFloat('##,##0.#0',DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat),5)+'   '
                   //Fin: HPC_201701_CAJ
                Else
                Begin
                   xLin:=0;
                   //Inicio: HPC_201701_CAJ
                   //Modificacion Reporte de impresion pago por aportes
                   xMeses[xPag]:=xMeses[xPag]+DM1.DesMes(StrToInt(DM1.cdsQry2.FieldByname('TRANSMES').AsString),'S')+'/'+DM1.cdsQry2.FieldByname('TRANSANO').AsString+'= '+DM1.StrSpace(FormatFloat('##,##0.#0',DM1.cdsQry2.FieldByname('TRANSMTO').AsFloat),5)+#13;
                   //Fin: HPC_201701_CAJ
                End;
                //Inicio: HPC_201701_CAJ
                //Modificacion Reporte de impresion pago por aportes
                If xLinPag >= xLinTotPag Then
                Begin
                  inc(xPag);
                  xLinPag := 0;
                End;
                //Fin: HPC_201701_CAJ
                DM1.cdsQry2.Next;
             End;
              //Inicio: HPC_201701_CAJ
              //Modificacion Reporte de impresion pago por aportes
              DM1.cdsQry6.Edit;
              DM1.cdsQry6.FieldByname('APORTE').AsString := xMeses[1];
              DM1.cdsQry6.Post;

              For icc := 2 To 5 Do
              Begin
                If Length(xMeses[icc]) > 5 Then
                Begin
                  DM1.cdsQry6.Append;
                  DM1.cdsQry6.FieldByname('ITEM').AsInteger := icc;
                  DM1.cdsQry6.FieldByname('APORTE').AsString := xMeses[icc];
                  DM1.cdsQry6.Post;
                End;
              End;

             mTexto01.Lines.Add('');
             mTexto01.Lines.Add('POR LOS MESES (En Nuevos Soles)');
             mTexto01.Lines.Add('------------------------------');mTexto01.Lines.Add('');

             mTexto02.Lines.Add('');
             mTexto02.Lines.Add('POR LOS MESES (En Nuevos Soles)');
             mTexto02.Lines.Add('------------------------------');mTexto02.Lines.Add('');
             //Fin: HPC_201701_CAJ

          End;
          //Inicio: HPC_201701_CAJ
          //Modificacion Reporte de impresion pago por aportes
          DbRecApo.DataSource := DM1.dsQry6;
          DM1.cdsQry2.Close;
          //Fin: HPC_201701_CAJ
          RpRecApo.Print;
          RpRecApo.Cancel;

       End;
       //Inicio: HPC_201701_CAJ
       //Modificacion Reporte de impresion pago por aportes
       DbRecApo.DataSource := Nil;
       //Fin: HPC_201701_CAJ
    // fin: HPP_201102_CAJ
   End;
   //Inicio: HPC_201701_CAJ
   //Modificacion Reporte de impresion pago por aportes
   DM1.cdsQry2.Close;
   //Fin: HPC_201701_CAJ
end;

procedure TfCobAport.BitMstApoClick(Sender: TObject);
begin
  Try
    fRegApor:= TfRegApor.create(self);
{     TNumericField(DM1.cdsTResol.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
     TNumericField(DM1.cdsTResol.fieldbyname('REGISTROS')).DisplayFormat:='###,##0'; }
    fRegApor.Showmodal;
  Finally
    fRegApor.Free;
  End;


end;

procedure TfCobAport.dtgDetApoDblClick(Sender: TObject);
begin

 If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;

If dtgDetApo.DataSource.DataSet.RecordCount=0 Then Exit;

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
If DM1.cdsAportes.FieldByName('CONSEL').AsString='S' Then
   Begin
     DM1.cdsAportes.Edit;
     DM1.cdsAportes.FieldByName('CONSEL').AsString:='';
     lblPorPagar.Caption:=SumaPago;
     dbePagadoRed.Text  :=FormatFloat('###,###.00',DM1.FTrunc_ORA( DM1.Valores(SumaPago),1));
   End
Else
   Begin
      DM1.cdsAportes.Edit;
      DM1.cdsAportes.FieldByName('CONSEL').AsString:='S';
      lblPorPagar.Caption:=SumaPago;
      dbePagadoRed.Text  :=FormatFloat('###,###.00',DM1.FTrunc_ORA( DM1.Valores(SumaPago),1));
   End;

   pnlRedondeo.Visible:=False;
   if lblPorPagar.Caption<>dbePagadoRed.Text then
   begin
      pnlRedondeo.Visible:=True;
   end;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

end;

function TfCobAport.SumaPago: String;
var xImporte:Currency;
    xRegistro:String;
begin
   xImporte:=0;
   xRegistro:=DM1.cdsAportes.FieldByName('ORDEN').AsString;
   DM1.cdsAportes.First;
   While Not DM1.cdsAportes.Eof Do
   Begin
     If DM1.cdsAportes.FieldByName('CONSEL').AsString='S' Then
        Begin
           xImporte := xImporte + DM1.cdsAportes.FieldByName('PORPAGAR').AsCurrency;
        End;
        DM1.cdsAportes.Next;
   End;
   DM1.cdsAportes.Locate('ORDEN', VarArrayOf([TRIM(xRegistro)]), [loPartialKey]);
   Result:= FormatFloat('###,##0.#0',xImporte);
end;

function TfCobAport.GrbCorrelativo: String;
var xCorrelativo:Integer;
    xSQL,xNumero:String;
begin

xSQL:='SELECT CREAREA,CORREANO,CANCUO,TIPO FROM CRE206 WHERE CREAREA=''APO'' '+
      'AND CORREANO='+QuotedStr(Copy(DateToStr(DM1.FechaSys),7,4))+' AND TIPO=''1'' ';
DM1.cdsCambios.Close; DM1.cdsCambios.DataRequest(xSQL); DM1.cdsCambios.Open;
If DM1.cdsCambios.RecordCount=1 Then
   Begin
     xCorrelativo:=StrToInt(DM1.cdsCambios.fieldbyname('CANCUO').AsString) + 1;
     xNumero:=Copy(DateToStr(DM1.FechaSys),7,4)+Format('%.10d',[xCorrelativo]);
     DM1.cdsCambios.Edit;  DM1.cdsCambios.fieldbyname('CANCUO').AsString:=Format('%.10d',[xCorrelativo]); DM1.cdsCambios.ApplyUpdates(0);
     DM1.cdsQry.Close; DM1.cdsQry.DataRequest(xSQL);  DM1.cdsQry.Open;
     If Trim(Format('%.10d',[xCorrelativo]))>Trim(DM1.cdsQry.fieldbyname('CANCUO').AsString) Then xNumero:='';
     DM1.cdsQry.Close;
     Result:=xNumero;
   End;
DM1.cdsCambios.Close;

end;

procedure TfCobAport.ImagAsoDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsAso.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;


end;

procedure TfCobAport.ImaFirmaDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsAso.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;

end;

procedure TfCobAport.BitMasMesesClick(Sender: TObject);
var xAsoId,xSQL,xPerIni,xPerFin:String;
begin
    xAsoId  := DM1.cdsAso.fieldbyname('ASOID').AsString; DM1.xSgr:='APO';
    xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
    xPerFin:=MaxPeriodo;
    xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
          'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
          'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
    DM1.cdsAportes.Close;
    DM1.cdsAportes.DataRequest(xSQL);
    DM1.cdsAportes.Open;
    TNumericField(DM1.cdsAportes.fieldbyname('APOVALOR')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('PORPAGAR')).DisplayFormat:='###,##0.#0';
    If DM1.cdsAportes.RecordCount > 0 Then DM1.cdsAportes.Last;


end;

function TfCobAport.MaxPeriodo: String;
var xSQL:String;
begin
   xSQL:='SELECT MAX(APOANO||APOMES) PERIODO  FROM APO117';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   Result:=DM1.cdsQry6.FieldByName('PERIODO').AsString;
end;

procedure TfCobAport.BitBtn1Click(Sender: TObject);
// Inicio HPC_201702_CAJ
// Modificación al calcular los aportes pendientes
var xAsoId,xSQL,xPerIni,xPerFin,xMesIni,xMesRes:String;
// Final HPC_201702_CAJ
begin
    xAsoId  := DM1.cdsAso.fieldbyname('ASOID').AsString; DM1.xSgr:='APO';
    xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
    xPerFin:=MaxPeriodo;
    // Inicio HPC_201702_CAJ
    // Modificación al calcular los aportes pendientes
    xMesIni := '199701';
    xMesRes := Copy(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString, 7, 4) + Copy(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString, 4, 2);
    If xMesRes > xMesIni Then
      xMesIni := xMesRes;
    {xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
          'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
          'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
    }
    xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
          'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
          'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO '+
// Inicio HPC_201801_CAJ
// Permitir el cobro de cuotas futuras de los aportes de los Docentes Activos (DO) que deseen hacerlo.
          'AND APOANO||APOMES >= '+QuotedStr(xMesIni)+
          //'AND APOANO||APOMES BETWEEN '+QuotedStr(xMesIni)+' AND TO_CHAR(SYSDATE, ''YYYYMM'')'+
// Fin HPC_201801_CAJ
          //'AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+
          ' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
    // Final HPC_201702_CAJ
    DM1.cdsAportes.Close;
    DM1.cdsAportes.DataRequest(xSQL);
    DM1.cdsAportes.Open;
    TNumericField(DM1.cdsAportes.fieldbyname('APOVALOR')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('PORPAGAR')).DisplayFormat:='###,##0.#0';
    If DM1.cdsAportes.RecordCount > 0 Then DM1.cdsAportes.Last;


end;

end.

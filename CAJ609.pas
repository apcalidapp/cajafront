unit CAJ609;
// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ609
// Formulario           :   fConDep
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Confirmación del Depósito

// Actualizaciones      :
// HPC_201112_CAJ  22/09/2011 -  Poder modificar el numero de deposito en cuenta
// HPP_201115_CAJ       :   Pase a producción realizado a partir de HPC_201112_CAJ
// HPC_201301_CAJ       : 07/01/2012 - comparación adicional por cambio de año.
// SPP_201301_CAJ       : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// HPC_201502_CAJ       : Rendición de depósitos en cuenta: Reportes
// CAJ_202301_HPC       : Se adicionón comisión y redondeo
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, Db,
  ppDB, ppDBPipe, ppCtrls, ppBands, ppPrnabl, ppClass, ppVar, ppCache,
  ppComm, ppRelatv, ppProd, ppReport,
  ppParameter, ppModule, daDataModule,
//Inicio CAJ_202301_HPC
  fcButton, fcImgBtn, fcShapeBtn, Mask;
//Fin CAJ_202301_HPC

type
  TfConDep = class(TForm)
    mObsDep: TMemo;
    z2bbtnSalir: TfcShapeBtn;
    pnlDatos: TPanel;
    edtOrigen: TEdit;
    Label1: TLabel;
    lblNroOficio: TLabel;
    Label3: TLabel;
    Shape1: TShape;
    lblNroOrdPag: TLabel;
    Shape2: TShape;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dtgDetAso: TwwDBGrid;
    BitGrabar: TBitBtn;
    lblRegistros: TLabel;
//Inicio CAJ_202301_HPC
    btncomision: TBitBtn;
    pnlcomision: TPanel;
    gbcomision: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    stDNI: TStaticText;
    stasoapenom: TStaticText;
    stnrocuenta: TStaticText;
    stnrodeposito: TStaticText;
    stmonto: TStaticText;
    stredondeo: TStaticText;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    lblcomision: TLabel;
    mecomision: TMaskEdit;
//Fin CAJ_202301_HPC
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dtgDetAsoDblClick(Sender: TObject);
    procedure BitGrabarClick(Sender: TObject);
//Inicio CAJ_202301_HPC
    procedure FormActivate(Sender: TObject);
    procedure btncomisionClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure mecomisionKeyPress(Sender: TObject; var Key: Char);
//Fin CAJ_202301_HPC
  private
    { Private declarations }
//Inicio CAJ_202301_HPC
    procedure totales;
    procedure activapnlcomision;
    procedure desivapnlcomision;
//Fin CAJ_202301_HPC
  public
    { Public declarations }
  end;

var
  fConDep: TfConDep;

implementation

uses CAJ607, CAJDM1, CAJ611;

{$R *.dfm}

// Inicio HPC_201502_CAJ
procedure TfConDep.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 //    fRenDepCta.rdbSeleccion.ItemIndex:=1;
  //   fRenDepCta.rdbSeleccion.ItemIndex:=0;
     fRenDepCta.BitDetalle.Enabled:=True;
     fRenDepCta.z2bbtnSalir.Enabled:=True;
end;
// Fin HPC_201502_CAJ

procedure TfConDep.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfConDep.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

// Inicio HPC_201502_CAJ
procedure TfConDep.dtgDetAsoDblClick(Sender: TObject);
begin

  If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
     Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
     End;

  Try
    fDepIndv := TfDepIndv.create(self);
    fDepIndv.lblNombres.Caption:=DM1.cdsHijo.FieldByName('ASOAPENOM').AsString;
    fDepIndv.lblDNI.Caption:=DM1.cdsHijo.FieldByName('ASODNI').AsString;
    fDepIndv.lblMonto.Caption:=DM1.FormatoNumeros(DM1.cdsHijo.FieldByName('MONTO').AsString);
    fDepIndv.lblCuenta.Caption:=DM1.cdsHijo.FieldByName('ASONCTA').AsString;

 // Inicio: HPP_201115_CAJ
{
    If Length(Trim(DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString)) > 0 Then
       Begin
           fDepIndv.edtDocDep.Text:=DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString;
           If Length(Trim(DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString)) > 0 Then
              Begin
                 fDepIndv.BitGrabar.Enabled:=False;
              End
            Else
              Begin
                 fDepIndv.BitGrabar.Enabled:=True;
              End;
           fDepIndv.grbDeposito.Enabled:=False;
       End;
}
    fDepIndv.edtDocDep.Text:=DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString;

 // Si Orden de pago no fue confirmada
    if Length(Trim(DM1.cdsHijo.FieldByName('DOCDEP').AsString)) > 0 then
    Begin
       fDepIndv.BitGrabar.Enabled  :=False;
       fDepIndv.grbDeposito.Enabled:=False;
    End
    Else
    Begin
       fDepIndv.BitGrabar.Enabled  :=True;
       fDepIndv.grbDeposito.Enabled:=True;
    End;
 // Fin: HPP_201115_CAJ

    fDepIndv.Showmodal;
  Finally
    fDepIndv.Free;
  End;
end;


procedure TfConDep.BitGrabarClick(Sender: TObject);
var
   nReg : integer;
   xSQL : String;
begin
  If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
     Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
     End;

   xSQL:='SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,DOCDEPCTA,OBSDEP,FECORDPAG,ASOID,ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
         'WHERE A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND '+
         'DOCDEPCTA IS NULL AND A.ORDPAGO=B.NUMORDPAG AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' '+
         'AND B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString);

   nReg:=DM1.CountReg(xSQL);
   if nReg=0 Then
   begin
      xSQL:='SELECT USERID,NROFICIO,ORDPAGO,DOCDEP FROM CAJ_ASI_DEP_USU '+
            'WHERE USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' AND DOCDEP IS NOT NULL ';
      If DM1.CountReg(xSQL)>0 Then
         Begin
            ShowMessage('Depósito en cuenta ya fue Confirmado.');
//Inicio CAJ_202301_HPC
            BitGrabar.Enabled := False;
            btncomision.Enabled := False;
//Final CAJ_202301_HPC
            Exit;
         End;
//Inicio CAJ_202301_HPC
      If MessageDlg('¿ Esta Seguro De Confirmar el Deposito en Cuenta ?', mtconfirmation, [mbYes, mbNo], 0) = mrYes THEN
      begin
         xSQL := 'UPDATE CAJ_ASI_DEP_USU SET DOCDEP = ''PROCESADO'' WHERE USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)
         +' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)
         +' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         DM1.cdsHijo.First;
         While Not DM1.cdsHijo.Eof Do
         Begin
            xSQL := 'UPDATE CAJ_TRA_DET SET REDONDEO = '+DM1.cdsHijo.FieldByName('REDONDEO').AsString+', COMISION = '+DM1.cdsHijo.FieldByName('COMISION').AsString+' WHERE ASOID = '+QuotedStr(DM1.cdsHijo.FieldByName('ASOID').AsString)
            +' AND NROFICIO = '+QuotedStr(DM1.cdsHijo.FieldByName('NROFICIO').AsString)+' AND NUMORDPAG  = '+QuotedStr(DM1.cdsHijo.FieldByName('ORDPAGO').AsString);
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         DM1.cdsHijo.Next;
         End;
         xSQL:='SELECT A.USERID,A.USUASIG,A.FECASIG,A.NROFICIO,A.ORDPAGO,A.DOCDEP,A.OBSDEP,B.DOCDEPCTA,B.USURES,B.FECORDPAG,B.ASOID,B.ASONCTA,B.ASODNI,B.ASOAPENOM,B.MONTO,B.REDONDEO,B.COMISION'
         +' FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B'
         +' WHERE A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)
         +' AND A.NROFICIO=B.NROFICIO AND A.ORDPAGO=B.NUMORDPAG AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)
         +' AND FECASIG = '+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)
         +' AND B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString)+' ORDER BY B.ASOAPENOM';
//Fin CAJ_202301_HPC
         DM1.cdsHijo.Close;
         DM1.cdsHijo.DataRequest(xSQL);
         DM1.cdsHijo.Open;
         TNumericField(DM1.cdsHijo.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
         ShowMessage('Depósito en cuenta Confirmado.');
//Inicio CAJ_202301_HPC
         BitGrabar.Enabled := False;
         btncomision.Enabled := False;
//Final CAJ_202301_HPC
      end;
   end
   else
   begin
      ShowMessage('Error : Falta Registrar a '+inttostr(nReg)+' Asociados, el Deposito en Cuenta.');
   end;
end;

//Inicio CAJ_202301_HPC
procedure TfConDep.FormActivate(Sender: TObject);
begin
   dtgDetAso.Selected.Clear;
   dtgDetAso.Selected.Add('ASODNI'#9'10'#9'DNI'#9);
   dtgDetAso.Selected.Add('ASOAPENOM'#9'45'#9'Apellidos y~nombre(s)'#9);
   dtgDetAso.Selected.Add('ASONCTA'#9'13'#9'N° de~cuenta'#9);
   dtgDetAso.Selected.Add('DOCDEPCTA'#9'13'#9'Nº de~deposito'#9);
   dtgDetAso.Selected.Add('MONTO'#9'12'#9'Monto(S/)'#9);
   dtgDetAso.Selected.Add('REDONDEO'#9'12'#9'Redondeo'#9);
   dtgDetAso.Selected.Add('COMISION'#9'12'#9'Comisión'#9);
   dtgDetAso.ApplySelected;
   TNumericField(DM1.cdsHijo.FieldByName('MONTO')).DisplayFormat    := '###,##0.00';
   TNumericField(DM1.cdsHijo.FieldByName('REDONDEO')).DisplayFormat := '###,##0.00';
   TNumericField(DM1.cdsHijo.FieldByName('COMISION')).DisplayFormat := '###,##0.00';
   totales;
   desivapnlcomision;
end;

procedure TfConDep.totales;
Var xmonto, xredondeo, xcomision: Double;
begin
   xmonto := 0;
   xredondeo := 0;
   xcomision := 0;
   DM1.cdsHijo.First;
   While Not DM1.cdsHijo.Eof Do
   Begin
      xmonto := xmonto +       DM1.cdsHijo.FieldByName('MONTO').AsFloat;
      xredondeo := xredondeo + DM1.cdsHijo.FieldByName('REDONDEO').AsFloat;
      xcomision := xcomision + DM1.cdsHijo.FieldByName('COMISION').AsFloat;
      DM1.cdsHijo.Next;
   End;
   DM1.cdsHijo.First;
   dtgDetAso.ColumnByName('MONTO').FooterValue := FloatTostrf(xmonto, ffnumber,12,2);
   dtgDetAso.ColumnByName('REDONDEO').FooterValue := FloatTostrf(xredondeo, ffnumber,12,2);
   dtgDetAso.ColumnByName('COMISION').FooterValue := FloatTostrf(xcomision, ffnumber,12,2);
end;

procedure TfConDep.btncomisionClick(Sender: TObject);
begin
   activapnlcomision;
end;

procedure TfConDep.activapnlcomision;
begin
   pnlcomision.Visible := True;
   stasoapenom.Caption   := DM1.cdsHijo.FieldByName('ASOAPENOM').AsString;
   stDNI.Caption         :=  DM1.cdsHijo.FieldByName('ASODNI').AsString;
   stnrocuenta.Caption   :=  DM1.cdsHijo.FieldByName('ASONCTA').AsString;
   stnrodeposito.Caption :=  DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString;
   stmonto.Caption       :=  FloatToStrF(DM1.cdsHijo.FieldByName('MONTO').AsFloat,ffNumber,15,2);
   stredondeo.Caption    :=  FloatToStrF(DM1.cdsHijo.FieldByName('REDONDEO').AsFloat,ffNumber,15,2);
   mecomision.Text := '';
   dtgDetAso.Enabled := False;
   BitGrabar.Enabled := False;
   btncomision.Enabled := False;
   z2bbtnSalir.Enabled := False;
   mecomision.SetFocus;
end;

procedure TfConDep.desivapnlcomision;
var xsql:String;
begin

   BitGrabar.Enabled   := True;
   btncomision.Enabled := True;
   xSQL:='SELECT USERID,NROFICIO,ORDPAGO,DOCDEP FROM CAJ_ASI_DEP_USU '+
         'WHERE USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' AND DOCDEP IS NOT NULL ';
   If DM1.CountReg(xSQL)>0 Then
    Begin
       BitGrabar.Enabled := False;
       btncomision.Enabled := False;
    End;

   pnlcomision.Visible := False;
   dtgDetAso.Enabled := True;
   z2bbtnSalir.Enabled := True;
end;

procedure TfConDep.BitBtn1Click(Sender: TObject);
begin
   If MessageDlg('¿ Seguro de registrar la comisión de S/'+Trim(mecomision.Text), mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.cdsHijo.Edit;
      DM1.cdsHijo.FieldByName('COMISION').AsString := mecomision.Text;
      DM1.cdsHijo.Post;
   End;
   desivapnlcomision;
   totales;
end;

procedure TfConDep.BitBtn2Click(Sender: TObject);
begin
   desivapnlcomision;
end;

procedure TfConDep.mecomisionKeyPress(Sender: TObject; var Key: Char);
var i: integer;
begin
   //controlar entrada solo números y punto decimal
   If (StrScan('0123456789.'+chr(7)+chr(8),Key) = nil ) then Key := #0;
   //controlar entrada un solo punto
   for i := 1 to length(mecomision.Text) do
      if ( copy(mecomision.Text,i,1) = '.' ) and not ( StrScan('.', Key) = nil ) then Key := #0;
end;
//Fin CAJ_202301_HPC
end.



unit CAJ001;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ001.pas
// Formulario              : FPrincipal
// Fecha de Creación       : 01/01/2010
// Autor                   : Hugo Noriega
// Objetivo                : Menu Principal del Sistema
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPC_201210_CAJ : 20/09/2012 - Reporte de Egresos de Efectivo de caja
// DPP_201210_CAJ : Se realiza el pase a producción a partir del HPC_201210_CAJ
// HPC_201301_CAJ : 07/01/2012 - comparación adicional por cambio de año.
// SPP_201301_CAJ : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// SPP_201401_CAJ : Cambio a DBExpress e Socket y Implementación de controles de caja.
// SPP_201403_CAJ : Cambios de acuerdo a los documentos HPC_201404 y HPC_201405.
// HPC_201502_CAJ :  Rendición de depósitos en cuenta: Reportes
// HPC_201901_CAJ : Recibo de Ingresos en formato Laser
// HPC_201902_CAJ : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201903_CAJ    : Modificar el Saldo en la Apertura de caja por Concepto de Redondeo
// HPC_201904_CAJ    : Añadir Auditoria de Creditos
// HPC_201905_CAJ    : Corregir error al desembolsar Crédito en Efectivo
// HPC_201906_CAJ    : Control para identificar operacviones de compra de deuda
// HPC_201908_CAJ   : Casilla para Huella digital
// HPC_201923_CRE    Cobrar Interes en Proceso para cuotas anticipadas
// HPC_201910_CAJ : Mejoras al Reporte de Movimientos de Caja
// HPC_202001_CAJ : Reimpresión de Comprobantes dpor FSC
// CAJ_202101_HPC : Opción de actualización de saldo maximo para el cierre y cambio de versión
// CAJ_202103_HPC : Opción Compra de Deuda
// CAJ_202104_HPC : Opción Compra de Deuda - Contabilidad
// CAJ_202201_HPC : Cambio de versión
// CAJ_202301_HPC : Cambio de versión y adicion de opcion de cambio de origen


interface

uses
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
// Inicio SPP_201403_CAJ  - Cambio a DBExpress y Socket
  Windows, Messages, SysUtils, Classes, fcLabel, StdCtrls,
  Controls, ExtCtrls, Buttons, ComCtrls, ToolWin, Forms, wwDBigrd, DB, dialogs, ppCtrls,
// Fin SPP_201403_CAJ  - Cambio a DBExpress y Socket
  DBCtrls, IniFiles, {ACC005, ACC002, ACC003,} Grids, DBGrids, Wwdbgrid, Graphics,
  fcButton, fcImgBtn, fcShapeBtn;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

type
  TFPrincipal = class(TForm)
    clbPrincipal: TCoolBar;
    tlbPrincipal: TToolBar;
    Z1sbReglas: TSpeedButton;
    Z1sbMovimientos: TSpeedButton;
    Z1sbReportes: TSpeedButton;
    Z1sbSalida: TSpeedButton;
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
   // cgdPrincipal: TControlGridDisp;
    pnlReferencias: TPanel;
    pnlMovimientos: TPanel;
    Z1sbRepresentantes: TSpeedButton;
    pnlReportes: TPanel;
   //cgdAutDisk: TControlGridDisp;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket
    lblVersion: TLabel;
    Z1sbIngLote: TSpeedButton;
    Z1sbCamPassw: TSpeedButton;
    BitDepCuenta: TSpeedButton;
    Z1sbDevCuoEfe: TSpeedButton;
    sbIngresos: TSpeedButton;
    Image1: TImage;
    fcLabel3: TfcLabel;
    fcLabel1: TfcLabel;
    StatusBar1: TStatusBar;
    Timer2: TTimer;
    sbEgresos: TSpeedButton;
    BitDetalledeIngresos: TSpeedButton;
    BitDetalledeEgresos: TSpeedButton;
    BitNiveles: TSpeedButton;
    fcAnio: TfcLabel;
    BitEstIngre: TSpeedButton;
    BitMovCaj: TSpeedButton;
    Shape1: TShape;
    BitControl: TfcShapeBtn;
    BitApertura: TBitBtn;
    Shape2: TShape;
    spdRenDep: TSpeedButton;
    spdMovCaj: TSpeedButton;
    BitAnulados: TSpeedButton;
    SpdDetFrmDes: TSpeedButton;
    bitMantCptos: TSpeedButton;
    sbCobEfe: TSpeedButton;
    BitDepProsegur: TfcShapeBtn;
    sbEgrEfe: TSpeedButton;
// Inicio SPP_201401_CAJ  
    btnSupControl: TSpeedButton;
    SpeedButton1: TSpeedButton;
    bbtnCompraDeuda: TfcShapeBtn;
//Inicio CAJ_202301_HPC
    sbcambiaorigen: TSpeedButton;
//Final CAJ_202301_HPC
// Fin SPP_201401_CAJ  
    procedure FormShow(Sender: TObject);
    procedure Z1sbReglasMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Z1sbMovimientosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Z1sbReportesMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SacaMenu(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Z1sbSalidaClick(Sender: TObject);
    procedure Z1sbSalidaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure Z1sbCamPasswClick(Sender: TObject);
    procedure Z1sbMovimientosClick(Sender: TObject);
    procedure Z1sbReportesClick(Sender: TObject);
    procedure sbIngresosClick(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure sbEgresosClick(Sender: TObject);
    procedure BitDetalledeIngresosClick(Sender: TObject);
    procedure BitDetalledeEgresosClick(Sender: TObject);
    procedure BitNivelesClick(Sender: TObject);
    procedure BitEstIngreClick(Sender: TObject);
    procedure BitControlClick(Sender: TObject);
    procedure BitAperturaClick(Sender: TObject);
    procedure BitDepCuentaClick(Sender: TObject);
    procedure spdRenDepClick(Sender: TObject);
    procedure spdMovCajClick(Sender: TObject);
    procedure BitMovCajClick(Sender: TObject);
    procedure BitAnuladosClick(Sender: TObject);
    procedure SpdDetFrmDesClick(Sender: TObject);
    procedure bitMantCptosClick(Sender: TObject);
    procedure sbCobEfeClick(Sender: TObject);
    procedure BitDepProsegurClick(Sender: TObject);
    procedure sbEgrEfeClick(Sender: TObject);
// Inicio SPP_201401_CAJ  
    procedure btnSupControlClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure bbtnCompraDeudaClick(Sender: TObject);
//Inicio CAJ_202301_HPC
    procedure sbcambiaorigenClick(Sender: TObject);
//Fin CAJ_202301_HPC
// Fin SPP_201401_CAJ
  private
    { Private declarations }
    xEstado,xEstid : String;
    function  VerificaVersion: Boolean;
    procedure Verpercadpas;
  public	
// Inicio SPP_201403_CAJ
     //Mtx, Mtx1, MtxD, MtxBloqueo, MtxDev;
// Fin SPP_201403_CAJ
     xSQL:String;
     CAxuRep : String;
     procedure AppMessage (var Msg: TMsg; var Handled : Boolean );
     procedure CreaOpciones;
     procedure CreaAccesos;
     procedure ListaComponentes( xForm : TForm);
     Procedure MueveMouse(xObjeto: TObject; Shift: TShiftState; X, Y: Integer);
end;

var
  FPrincipal : TFPrincipal;
// Inicio SPP_201403_CAJ
  //MtxD : TMant;		  
// Fin SPP_201403_CAJ
  D, M, Y : Word;
  xBusAso, FIni, xSQL2, xSQL, sSQL : string;
  xFechasys : TDate;
  xDiaSys,xAnoSys,xMesSys : Word;

implementation

uses  CAJDM1,MsgDlgs, CAJ201, CAJ401, CAJ501, CAJ401d, CAJ101, CAJ601,
  CAJ603, CAJ401c, CAJ604, CAJ605, CAJ607, CAJ610, CAJ612, CAJ613, CAJ614,
  CAJ111,
  CAJ615, // HPP_201109_CAJ
  CAJ620, // HPP_201111_CAJ
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
  CAJ616,
//Inicio CAJ_202301_HPC
  CAJ022, CAJ302, CAJ113, CAJ202, CAJ207;
//Fin CAJ_202301_HPC
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket


{$R *.DFM}

procedure TFPrincipal.FormShow(Sender: TObject);
begin
   Screen.Cursor:=CrDefault;
end;

procedure TFPrincipal.Z1sbReglasMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
   pnlReferencias.Left    := TSpeedButton(Sender).Left+10;
   pnlReferencias.Top     := TSpeedButton(Sender).Top+TSpeedButton(Sender).Height;
   pnlReferencias.Visible := True;
   pnlMovimientos.Visible := False;
   pnlReportes.Visible    := False;
end;


procedure TFPrincipal.Z1sbMovimientosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
   pnlMovimientos.Left    := TSpeedButton(Sender).Left+10;
   pnlMovimientos.Top     := TSpeedButton(Sender).Top+TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := True;
   pnlReportes.Visible    := False;
end;

procedure TFPrincipal.Z1sbReportesMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
   pnlReportes.Left       := TSpeedButton(Sender).Left+10;
   pnlReportes.Top        := TSpeedButton(Sender).Top+TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlReportes.Visible    := True;
end;

procedure TFPrincipal.SacaMenu(Sender: TObject);
begin
   clbPrincipal.Enabled      := True;
   pnlReferencias.Visible    := False;
   pnlMovimientos.Visible    := False;
   pnlReportes.Visible       := False;
end;


procedure TFPrincipal.FormCreate(Sender: TObject);
begin
  If (DM1.wAdmin = 'G') OR
     (DM1.wAdmin = 'M')Then
  begin
    DM1.wGrupoTmp := '';
    Application.OnMessage:=AppMessage;
    ListaComponentes(Self);
  end;

  DecodeDate(Date, Y, M, D);
end;

procedure TFPrincipal.AppMessage(var Msg:TMsg; var Handled:Boolean );
begin
   if Msg.message = WM_KEYDOWN then begin

      if ( Msg.wParam=VK_F5 ) then begin

         If (Copy(DM1.wObjetoNombr,1,2)='Z1') or
            (Copy(DM1.wObjetoNombr,1,2)='Z2') then begin
            CreaOpciones;
         end;
      end;

      if ( Msg.wParam=VK_F12 ) then begin
         CreaAccesos;
      end;
   end;
end;

procedure TFPrincipal.Z1sbSalidaClick(Sender: TObject);
begin
  pnlReportes.visible:=false;
  Close;
end;

procedure TFPrincipal.Z1sbSalidaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
   pnlReportes.Visible       := False;
end;

procedure TFPrincipal.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  Sacamenu(Self)
end;

procedure TFPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
  //DM1.DCOM1.Connected:=False;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
  Application.Terminate;
end;

procedure TFPrincipal.CreaAccesos;
begin
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
{   IF FMantAcceso<>nil then Exit;
   FMantAcceso:=TFMantAcceso.Create(Self);
   FMantAcceso.sSRV_D:=SRV_D;
   FMantAcceso.wDCOM1       :=DM1.DCOM1;
   FMantAcceso.wcdsAcceso   :=DM1.cdsAcceso;
   FMantAcceso.wcdsGrupos   :=DM1.cdsGrupos;
   FMantAcceso.wcdsMGrupo   :=DM1.cdsMGrupo;
   FMantAcceso.wcdsUsuarios :=DM1.cdsUsuarios;
   FMantAcceso.wcdsResultSet:=DM1.cdsResultSet;
   FMantAcceso.wcdsUser     :=DM1.cdsUser;
   FMantAcceso.wFPrincipal  :=FPrincipal;
   FMantAcceso.sModulo      :=DM1.wModulo;
   With FMantAcceso Do
    Try
     ShowModal;
    Finally
     DM1.wGrupoTmp:=FMantAcceso.sGrupoTmp;
     Free;
    End;
   FMantAcceso:=nil;}
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket
end;

procedure TFPrincipal.CreaOpciones;
begin
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
{   IF FMantOpcion <> nil then Exit;
   FMantOpcion:=TFMantOpcion.Create(Self);
   FMantOpcion.wcdsAcceso:=DM1.cdsAcceso;
   FMantOpcion.wcdsGrupos:=DM1.cdsGrupos;
   FMantOpcion.wcdsMGrupo:=DM1.cdsMGrupo;
   FMantOpcion.wcdsUsuarios:=DM1.cdsUsuarios;
   FMantOpcion.wcdsResultSet:=DM1.cdsResultSet;
   FMantOpcion.wDCOM1:=DM1.DCOM1;
   FMantOpcion.sGrupoTmp:=DM1.wGrupoTmp;
   FMantOpcion.sObjetoDescr:=DM1.wObjetoDescr;
   FMantOpcion.sObjetoForma:=DM1.wObjetoForma;
   FMantOpcion.sObjetoNombr:=DM1.wObjetoNombr;
   FMantOpcion.sModulo     :=DM1.wModulo;
   FMantOpcion.wFPrincipal :=FPrincipal;
   With FMantOpcion Do
   Try
      If Length(DM1.wGrupoTmp)>0 then begin
         ShowModal;
      end;
   Finally
      Free;
   End;

   FMantOpcion:=nil;}
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket
end;

procedure TFPrincipal.FormActivate(Sender: TObject);
var
  xFecha,xFtp : String;
  IniFile : TIniFile;
begin
 IniFile:=TIniFile.Create('C:\SOLExes\SOLConf.ini'); xFtp:=IniFile.ReadString('FOTOS','FTP','');
 If Length(Trim(xFtp))=0 Then
    Begin
      MessageDlg(' Debe actualizar el archivo de Inicio del Sistema ', mtError, [mbOk], 0);
      DM1.DCOM1.Connected:=False;
      Application.Terminate;
    End;
  DecodeDate(DM1.FechaSys,xAnoSys,xMesSys,xDiaSys); fcAnio.Caption:=IntToStr(xAnoSys);
  VerificaVersion;
  //Verpercadpas;
  lblVersion.Height :=20;
  lblVersion.Left   :=8;
  lblVersion.Top    :=504;
  // Inicio HPC_201502_CAJ
  DM1.xOfiDes:=DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
  Statusbar1.Panels[1].Text :='Usuario : '+ DM1.wUsuario+' -   '+Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','USERNOM'))+'(N'+IntToStr(DM1.NivelUsuario(DM1.wUsuario))+')';
  Statusbar1.Panels[2].Text :='Origen de Operaciones   :   '+ DM1.xOfiDes+' -  '+DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','OFDESNOM');
  // Fin HPC_201502_CAJ
  Z1sbCamPassw.Enabled:=false;
// Inicio: SPP_201301_CAJ
//  DM1.wUsuario:='LROMERO';
// Fin: SPP_201301_CAJ

end;

procedure TFPrincipal.FormKeyPress(Sender: TObject; var Key: Char);
begin
 If key=#13 Then
  begin
    If Self.ActiveControl Is TDBMemo Then Exit;
  	key:=#0;
    perform(CM_DialogKey,VK_TAB,0);
  end;
end;


procedure TFPrincipal.Z1sbCamPasswClick(Sender: TObject);
var
   xSQL : String;
   xpassact, xpassnue:String;
   xdiasduracpass:Integer;
begin
   DM1.cdsUser.Close;
   DM1.cdsUser.DataRequest('SELECT * FROM TGE006 WHERE USERID='''+DM1.wUsuario+'''');
   DM1.cdsUser.Open;

   xpassact       := DM1.cdsUser.FieldByName('PASSWORD').AsString;
   xdiasduracpass := DM1.cdsUser.FieldByName('DIASDURAC_PWD').AsInteger;


// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
   FCPassw := TFCPassw.Create(Self);
   FCPassw.dbeUsuario.Text := DM1.wUsuario;
   FCPassw.dbeNombre.Text  := DM1.cdsUser.FieldByname('USERNOM').AsString;
   FCPassw.dbeUsuario.Text := DM1.wUsuario;
   FCPassw.sPassword       := DM1.cdsUser.FieldByname('PASSWORD').AsString;
   FCPassw.sModulo         := DM1.wModulo;
   FCPassw.wcdsUsuarios    := DM1.cdsUser;
   Try
      FCPassw.ShowModal;
   Finally
      FCPassw.Free;
   End;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

   xSQL := 'SELECT PASSWORD FROM TGE006 WHERE USERID = '+QuotedStr(DM1.wUsuario);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xpassnue := DM1.cdsQry.FieldByName('PASSWORD').AsString;
   If xpassact <> xpassnue Then
   Begin
      xSql := 'UPDATE TGE006 '
             +'SET FECINI_PWD = TO_DATE(SYSDATE), '
             +'    FECFIN_PWD = TO_DATE(SYSDATE)+'+IntToStr(xdiasduracpass)
             +' WHERE USERID = '+QuotedStr(DM1.wUsuario);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      Application.Terminate;
   End;
end;

function TFPrincipal.VerificaVersion: Boolean;
begin
  Result:=False;
  xSQL:='SELECT CODIGO,VERSION FROM TGE600 WHERE CODIGO='+QuotedStr(DM1.wModulo);
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest( xSQL );
  
  DM1.cdsQry.Open;
  If lblVersion.caption=DM1.cdsQry.FieldByName('VERSION').AsString Then
    Result:=True
  Else
  begin
    ShowMessage( 'PARA PODER CONTINUAR, ES NECESARIO QUE ACTUALICE LA VERSION' );
    DM1.DCOM1.Connected:=False;
    Application.Terminate;
  end;
end;

procedure TFPrincipal.ListaComponentes(xForm: TForm);
var
  i : integer;
begin
   for i:=0 to xForm.ComponentCount-1 do begin

      if xForm.Components[i].ClassName = 'TPanel' then
         TPanel(xForm.components[i]).OnMouseMove := MueveMouse;
      // para botones
      if xForm.Components[i].ClassName = 'TButton' then
         TButton(xForm.components[i]).OnMouseMove := MueveMouse;
      // para bitbuttons
      if xForm.Components[i].ClassName = 'TBitBtn' then
         TBitBtn(xForm.components[i]).OnMouseMove := MueveMouse;
      // para speedbuttons
      if xForm.Components[i].ClassName = 'TSpeedButton' then
         TSpeedButton(xForm.components[i]).OnMouseMove := MueveMouse;
      // Boton de Grid
      if xForm.Components[i].ClassName = 'TwwIButton' then
         TwwIButton(xForm.components[i]).OnMouseMove := MueveMouse;

      // para la forma
      xForm.onMouseMove := MueveMouse;
   end;
end;

procedure TFPrincipal.MueveMouse(xObjeto: TObject; Shift: TShiftState; X,
  Y: Integer);
var
   xComponente : String;
   xForma : TForm;
begin
   xForma      := Screen.ActiveForm;
   xComponente := xForma.Name;
   If xObjeto is TForm Then
   Else
    begin
     xComponente := xComponente+'.'+TControl(xObjeto).Name;
     DM1.wObjetoForma := xForma.Name;
     DM1.wObjetoNombr := TControl(xObjeto).Name;
     If Copy(DM1.wObjetoNombr,2,1)='2' Then
      DM1.wObjetoDescr := DM1.wObjetoDesPr+' - '+TControl(xObjeto).Hint
     Else
      begin
       DM1.wObjetoDescr := TControl(xObjeto).Hint;
      end;
   end;
end;

procedure TFPrincipal.Z1sbMovimientosClick(Sender: TObject);
begin
   pnlMovimientos.Left := TSpeedButton(Sender).Left+10;
   pnlMovimientos.Top  := TSpeedButton(Sender).Top+TSpeedButton(Sender).Height;
   pnlReferencias.Visible  := False;
   pnlMovimientos.Visible  := True;
   pnlReportes.Visible     := False;
end;

procedure TFPrincipal.Z1sbReportesClick(Sender: TObject);
begin
   pnlReportes.Left := TSpeedButton(Sender).Left+10;
   pnlReportes.Top  := TSpeedButton(Sender).Top+TSpeedButton(Sender).Height;
   pnlReferencias.Visible    := False;
   pnlMovimientos.Visible    := False;
   pnlReportes.Visible       := True;
end;

procedure TFPrincipal.sbIngresosClick(Sender: TObject);
begin
  SacaMenu(Sender);
  Try
    fIngCaja:= TfIngCaja.create(self);
    fIngCaja.Showmodal;
  Finally
    fIngCaja.Free;
  End;

end;

procedure TFPrincipal.Timer2Timer(Sender: TObject);
begin
    Statusbar1.Panels[3].Text :=DateTOStr(DM1.FechaSys)+'   '+TimeToStr(Time);
end;


procedure TFPrincipal.sbEgresosClick(Sender: TObject);
begin

 SacaMenu(sender);
 Try
    FDesEfe:= TFDesEfe.create(self);
    DM1.xOfiDes:=DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
    FDesEfe.Showmodal;
  Finally
    FDesEfe.Free;
  End;

end;

procedure TFPrincipal.BitDetalledeIngresosClick(Sender: TObject);
begin
 SacaMenu(sender);
 Try
    fRepFPago:= TfRepFPago.create(self);
    DM1.xOfiDes:=DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
    If (DM1.NivelUsuario(DM1.wUsuario) = 2) And (DM1.xOfiDes <> '01') Then
       Begin
          fRepFPago.DBLkOfiDes.Text:=DM1.xOfiDes;
          fRepFPago.DBLkOfiDes.Enabled:=False;
          fRepFPago.DBLUsuarios.Enabled:=True;
       End;

    fRepFPago.Showmodal;
  Finally
    fRepFPago.Free;
  End;
end;

procedure TFPrincipal.BitDetalledeEgresosClick(Sender: TObject);
begin
  SacaMenu(sender);
  Try
    fRDesEfe := TfRDesEfe.create(self);
    fRDesEfe.Showmodal;
  Finally
    fRDesEfe.Free;
  End;

end;

// Inicio SPP_201401_CAJ : Implementación de controles de caja
procedure TFPrincipal.BitNivelesClick(Sender: TObject);
var xSQL:String;
begin
 If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
 SacaMenu(Sender);
 Try
    DM1.cdsConsulta.Close;
    fNivAcceso:= TfNivAcceso.create(self);
    xSQL:='SELECT OFDESID,OFDESNOM,FLGCAJFRONT,TIPIMPCAJ FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
    DM1.cdsUSES.Close;
    DM1.cdsUSES.DataRequest(xSQL);
    DM1.cdsUSES.Open;
    fNivAcceso.Showmodal;
  Finally
    fNivAcceso.Free;
  End;
end;
// Fin SPP_201401_CAJ : Implementación de controles de caja

procedure TFPrincipal.BitEstIngreClick(Sender: TObject);
begin
 If (DM1.NivelUsuario(DM1.wUsuario)> 1) And (DM1.xOfiDes='01') Then
 Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(sender);
  Try
    fEstaDisticas := TfEstaDisticas.create(self);
    fEstaDisticas.Caption:='Estadisticas De Ingresos';
    fEstaDisticas.LimpiaGrid;
    fEstaDisticas.Showmodal;
  Finally
    fEstaDisticas.Free;
  End;
end;

procedure TFPrincipal.BitControlClick(Sender: TObject);
var xSQL:String;
begin
// Inicio SPP_201401_CAJ  -  Controles de caja
   If (DM1.NivelUsuario(DM1.wUsuario)=0) Or (DM1.NivelUsuario(DM1.wUsuario)=3) Then
   Else
   begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   end;

   SacaMenu(sender);
   Try
      fContApeCie := TfContApeCie.create(self);
      fContApeCie.Showmodal;
   Finally
      fContApeCie.Free;
   End;
// Fin SPP_201401_CAJ  -  Controles de caja
end;

procedure TFPrincipal.BitAperturaClick(Sender: TObject);
begin

   If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
   SacaMenu(sender);
   Try
    fAperCaja := TfAperCaja.create(Self);
    fAperCaja.lblCajero.Caption:=Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','USERNOM'));
    fAperCaja.lblOrigen.Caption:=DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','OFDESNOM');
    //MMUCHA - INICIO
    DM1.cdsHijo.Close;
    xSQL:= ' SELECT NVL(SUM(CASE WHEN NVL(A.NRO,0)>0 THEN 1 ELSE 0 END),0) AS APERTURA, '
       +  ' NVL(SUM(CASE WHEN NVL(B.NRO,0)>0 THEN 1 ELSE 0 END),0) AS CERRADA '
       +  ' FROM '
       +  ' (SELECT NVL(COUNT(*),0) AS NRO,OFDESID,MAX(FAPERTURA)FAPERTURA,''APERTURADA'' AS ESTADO '
       +  ' FROM DB2ADMIN.CAJ_CON_APE_CIE  WHERE OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS = TRUNC(SYSDATE) '
       +  ' GROUP BY OFDESID)A '
       +  ' LEFT JOIN '
       +  ' (SELECT NVL(COUNT(*),0) AS NRO,OFDESID,MAX(FECTRANS)FECTRANS, ''CERRADA'' AS ESTADO '
       +  ' FROM DB2ADMIN.CAJA902  WHERE OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS = TRUNC(SYSDATE) '
       +  ' GROUP BY OFDESID) B ON A.OFDESID=B.OFDESID ';

    DM1.cdsHijo.DataRequest(xSQL);
    DM1.cdsHijo.Open;
    
    If((DM1.cdsHijo.FieldByName('APERTURA').AsInteger = 1) AND (DM1.cdsHijo.FieldByName('CERRADA').AsInteger = 0)) Then
    Begin
       MessageDlg('EXISTE UNA CAJA ABIERTA', mtError, [mbOk], 0);
       Exit;
    End;
    //MMUCHA - FIN
    If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)
                            +' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))
                            +' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
       Begin
         fAperCaja.lblFecha.Caption:=DateToStr(DM1.FechaSys);
         fAperCaja.lblHorario.Caption:=DM1.HoraSys;
         fAperCaja.Timer1.Enabled:=True;
       End
    Else
       Begin
         fAperCaja.lblFecha.Font.Color:=clGreen;
         fAperCaja.lblFecha.Caption:=Copy(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)
                                                        +' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))
                                                        +' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')),1,10);
         fAperCaja.lblHorario.Font.Color:=clGreen;
         fAperCaja.lblHorario.Caption:=Copy(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)
                                                        +' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))

                                                        +' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')),11,10);
         fAperCaja.Timer1.Enabled:=False;
         fAperCaja.BitGrabar.Enabled:=False;
       End;

    fAperCaja.ShowModal;
  Finally
    fAperCaja.Free;
  end;

end;

procedure TFPrincipal.BitDepCuentaClick(Sender: TObject);
var xSQL:String;
begin
 If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;

  SacaMenu(sender);
  Try
    fDepCuenta := TfDepCuenta.create(self);
    // SAR 2008JC-0341 - DAD-EA-2008-103 - HPP_200901_CAJ
    xSQL:='SELECT NOFID,SUBSTR(NOFID,5,5) NOFICIO,FECINIC,FECFIN,MOVTOT,MONTO,MONDES, '
         +'       USUTRANS,FECTRANS,TIPDESEID,OFIESTADO,CREANO,CREMES,CREFDES,MODULOID '
         +'FROM CAJ_TRA_DEP '
         +'WHERE CREANO='+QuotedStr(Copy(DateToStr(DM1.FechaSys),7,4))+' '
         +'ORDER BY FECTRANS DESC';
    DM1.cdsOfDes.Close;
    DM1.cdsOfDes.DataRequest(xSQL);
    DM1.cdsOfDes.Open;
    TNumericField(DM1.cdsOfDes.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsOfDes.fieldbyname('MOVTOT')).DisplayFormat:='###,##0';
    fDepCuenta.Showmodal;
  Finally
    fDepCuenta.Free;
  End;

end;

// Inicio HPC_201502_CAJ
procedure TFPrincipal.spdRenDepClick(Sender: TObject);
var xSQL:String;
begin
 If DM1.NivelUsuario(DM1.wUsuario) > 0 Then
 Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(sender);
  Try
    fRenDepCta := TfRenDepCta.create(self);
         
    xSQL:='SELECT NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,COUNT(*) NUMASO,SUM(NVL(MONTO,0)) MONTO,USERID '
         +'FROM (SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,DOCDEPCTA,OBSDEP,FECORDPAG,ASOID, '
         +'             ASONCTA,ASODNI,ASOAPENOM,MONTO,FLGFSC '
         +'      FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '
         +'      WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND A.ORDPAGO=B.NUMORDPAG '
         +'        AND TO_CHAR(FECORDPAG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') AND TO_CHAR(FECASIG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') '
         +'        AND FECASIG IS NULL '
         +'      )'
         +'GROUP BY NROFICIO,FECASIG,ORDPAGO,FECORDPAG,DOCDEP,USERID ORDER BY FECASIG,ORDPAGO ';
    DM1.cdsPadre.Close;
    DM1.cdsPadre.DataRequest(xSQL);
    DM1.cdsPadre.Open;
    TNumericField(DM1.cdsPadre.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsPadre.fieldbyname('NUMASO')).DisplayFormat:='###,##0';

    fRenDepCta.Showmodal;
  Finally
    fRenDepCta.Free;
  End;
end;

procedure TFPrincipal.spdMovCajClick(Sender: TObject);
begin
 If (DM1.NivelUsuario(DM1.wUsuario)>1) AND (DM1.xOfiDes='01')  Then
 Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(sender);
  Try
    fMovCaja := TfMovCaja.create(self);
    fMovCaja.Showmodal;
  Finally
    fMovCaja.Free;
  End;

end;

procedure TFPrincipal.BitMovCajClick(Sender: TObject);
begin
  If (DM1.NivelUsuario(DM1.wUsuario)>1) AND (DM1.xOfiDes='01')  Then
   Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(Sender);
  Try
    fImpMovCja:= TfImpMovCja.create(self);
    fImpMovCja.Showmodal;
  Finally
    fImpMovCja.Free;
  End;
end;

procedure TFPrincipal.BitAnuladosClick(Sender: TObject);
begin
  If (DM1.NivelUsuario(DM1.wUsuario)>1) AND (DM1.xOfiDes='01')  Then
  Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(Sender);
  Try
    fComAnulados:= TfComAnulados.create(self);
    fComAnulados.Showmodal;
  Finally
    fComAnulados.Free;
  End;

end;

procedure TFPrincipal.SpdDetFrmDesClick(Sender: TObject);
begin
 If (DM1.NivelUsuario(DM1.wUsuario)> 1) And (DM1.xOfiDes='01') Then
 Else
    Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
    End;
  SacaMenu(sender);
  Try
    DM1.cdsTipDesem.Close;
    DM1.cdsTipDesem.DataRequest('SELECT *  FROM CRE104  WHERE FLGLISTA=''S'' ORDER BY TIPDESEID');
    DM1.cdsTipDesem.Open;
    DM1.cdsOfdes.Close;
    DM1.cdsOfdes.DataRequest('SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID');
    DM1.cdsOfdes.Open;

    fOperaCaja := TfOperaCaja.Create(self);
    fOperaCaja.dtpkInicio.Date := DM1.FechaSys;
    fOperaCaja.dtpkFin.Date := DM1.FechaSys;
    fOperaCaja.ShowModal;
  Finally
    DM1.cdsTipDesem.Close;
    DM1.cdsOfdes.Close;
    fOperaCaja.Free;
  End;

end;


(******************************************************************************)
procedure TFPrincipal.Verpercadpas;
Var
   xSql:String;
   xfecfin :TDate;
   xdiasexppass, xdiasduracpass:Integer;
   xdiasfaltantes:Integer;
   xpassact, xpassnue:String;
begin
   xSql := 'SELECT TO_DATE(nvl(FECINI_PWD,sysdate)) FECINI_PWD, '
          +'       TO_DATE(nvl(FECFIN_PWD,sysdate+30)) FECFIN_PWD, '
          +'       nvl(DIASEXP_PWD,7) DIASEXP_PWD, '
          +'       nvl(DIASDURAC_PWD,30) DIASDURAC_PWD, PASSWORD '
          +'  FROM TGE006 WHERE USERID = '+QuotedStr(DM1.wUsuario);

   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xfecfin        := DM1.cdsQry.FieldByName('FECFIN_PWD').AsDateTime;
   xdiasexppass   := DM1.cdsQry.FieldByName('DIASEXP_PWD').AsInteger;
   xdiasduracpass := DM1.cdsQry.FieldByName('DIASDURAC_PWD').AsInteger;
   xpassact       := DM1.cdsQry.FieldByName('PASSWORD').AsString;
   xSql := 'SELECT TO_DATE('+QuotedStr(DateToStr(xfecfin))+') - TO_DATE(SYSDATE) DIASFALTANTE FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xdiasfaltantes := DM1.cdsQry.FieldByName('DIASFALTANTE').AsInteger; // dias que faltan
   if xdiasfaltantes <= xdiasexppass Then
   Begin
      if xdiasfaltantes<=0 then
         MessageDlg('SU PASSWORD HA CADUCADO, DEBE CAMBIARLA AHORA', mtCustom, [mbOk], 0)
      else
         if xdiasfaltantes=1 then
            MessageDlg('*** FALTA 1 DíA PARA EL VENCIMIENTO DE SU PASSWORD. ***'#13'                            SE SUGIERE CAMBIARLA AHORA.', mtCustom, [mbOk], 0)
         else
            MessageDlg('*** FALTAN '+IntToStr(xdiasfaltantes)+' DÍAS PARA EL VENCIMIENTO DE SU PASSWORD. ***'#13'                            SE SUGIERE CAMBIARLA AHORA.', mtCustom, [mbOk], 0);
      DM1.cdsUser.Close;
      DM1.cdsUser.DataRequest('SELECT * FROM TGE006 WHERE USERID='''+DM1.wUsuario+'''');
      DM1.cdsUser.Open;

// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
      FCPassw := TFCPassw.Create(Self);
      FCPassw.dbeUsuario.Text := DM1.wUsuario;
      FCPassw.dbeNombre.Text  := DM1.cdsUser.FieldByname('USERNOM').AsString;
      FCPassw.dbeUsuario.Text := DM1.wUsuario;
      FCPassw.sPassword       := DM1.cdsUser.FieldByname('PASSWORD').AsString;
      FCPassw.sModulo         := DM1.wModulo;
      FCPassw.wcdsUsuarios    := DM1.cdsUser;
      Try
         FCPassw.ShowModal;
      Finally
         FCPassw.Free;
      End;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

      xSql := 'SELECT PASSWORD FROM TGE006 WHERE USERID = '+QuotedStr(DM1.wUsuario);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xpassnue := DM1.cdsQry.FieldByName('PASSWORD').AsString;
      If xpassact <> xpassnue Then
      Begin
         xSql := 'UPDATE TGE006 '
                +'SET FECINI_PWD = TO_DATE(SYSDATE), '
                +'    FECFIN_PWD = TO_DATE(SYSDATE)+'+IntToStr(xdiasduracpass)
                +' WHERE USERID = '+QuotedStr(DM1.wUsuario);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         Application.Terminate;
      End;
      If xdiasfaltantes <= 0 Then Application.Terminate;
   End
   Else
      If xdiasfaltantes <= 0 Then Application.Terminate;
end;
(******************************************************************************)
procedure TFPrincipal.bitMantCptosClick(Sender: TObject);
begin
   If DM1.NivelUsuario(DM1.wUsuario)< 2 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCIÓN !!!', mtError, [mbOk], 0);
      Exit;
   End;

   SacaMenu(Sender);
   Try
      fManCon:= TfManCon.create(self);
      fManCon.Showmodal;
   Finally
      fManCon.Free;
   End;
end;


procedure TFPrincipal.sbCobEfeClick(Sender: TObject);
var
  xSQL:String;
begin
  // Inicio SPP_201401_CAJ  -  Controles de caja
  If (DM1.NivelUsuario(DM1.wUsuario)=0) Or (DM1.NivelUsuario(DM1.wUsuario)=2) Or (DM1.NivelUsuario(DM1.wUsuario)=3) Then
  Else
  Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
  End;
  SacaMenu(Sender);
  Try
     FCobEfec:= TFCobEfec.create(self);
     FCobEfec.Showmodal;
  Finally
     FCobEfec.Free;
  End;
  // Fin SPP_201401_CAJ  -  Controles de caja
end;


procedure TFPrincipal.BitDepProsegurClick(Sender: TObject);
var
   xSQL:String;
begin
   If DM1.NivelUsuario(DM1.wUsuario)>3 Then
   begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   end;

   SacaMenu(sender);
   Try
      xSQL := 'SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
      DM1.cdsOfdes.Close;
      DM1.cdsOfdes.DataRequest(xSQL);
      DM1.cdsOfdes.Open;
      FDepProsegur := TFDepProsegur.create(self);
      FDepProsegur.Showmodal;
   Finally
      FDepProsegur.Free;
   End;
end;

procedure TFPrincipal.sbEgrEfeClick(Sender: TObject);
var
  xSQL:String;
begin
  If DM1.NivelUsuario(DM1.wUsuario)< 2 Then
  Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
  End;
  SacaMenu(Sender);
  Try
     FEgrEfec:= TFEgrEfec.create(self);
     FEgrEfec.Showmodal;
  Finally
     FEgrEfec.Free;
  End;
end;

// Inicio SPP_201401_CAJ  -  Controles de caja
procedure TFPrincipal.btnSupControlClick(Sender: TObject);
begin
  If (DM1.NivelUsuario(DM1.wUsuario)=0) Or (DM1.NivelUsuario(DM1.wUsuario)=2) Or (DM1.NivelUsuario(DM1.wUsuario)=3) Then
  Else
  Begin
       MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
       Exit;
  End;
 SacaMenu(sender);
 Try
    fSupControl:= TfSupControl.create(self);
    fSupControl.Showmodal;
  Finally
    fSupControl.Free;
  End;

end;
// Fin SPP_201401_CAJ  - Controles de Caja

//Inicio CAJ_202101_HPC
//Opción para actualizar Saldo maximo del cierre.
procedure TFPrincipal.SpeedButton1Click(Sender: TObject);
begin
   If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCIÓN !!!', mtError, [mbOk], 0);
      Exit;
   End;

   SacaMenu(Sender);
   Try
      fMaxSaldoCierre:= TfMaxSaldoCierre.create(self);
      fMaxSaldoCierre.Showmodal;
   Finally
      fMaxSaldoCierre.Free;
   End;
end;

procedure TFPrincipal.bbtnCompraDeudaClick(Sender: TObject);
begin
   If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCIÓN !!!', mtError, [mbOk], 0);
      Exit;
   End;

   SacaMenu(Sender);
   Try
      FPlanillaCD:= TFPlanillaCD.create(self);
      FPlanillaCD.Showmodal;
   Finally
      FPlanillaCD.Free;
   End;
end;

//Inicio CAJ_202301_HPC
procedure TFPrincipal.sbcambiaorigenClick(Sender: TObject);
begin
   If DM1.NivelUsuario(DM1.wUsuario)< 3 Then
   Begin
      MessageDlg('No esta autorizado para esta opción !!!', mtError, [mbOk], 0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fcamorigencajero:= TFcamorigencajero.create(self);
      Fcamorigencajero.Showmodal;
   Finally
      Fcamorigencajero.Free;
   End;
end;
//Fin CAJ_202301_HPC

Initialization
  registerclasses([TLabel, TBevel, TppLabel]);
end.


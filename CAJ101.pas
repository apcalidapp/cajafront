unit CAJ101;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ101.pas
// Formulario              : fNivAcceso
// Fecha de Creación       : 01/01/2010
// Autor                   : Eduardo Alva
// Objetivo                : Niveles de acceso por usuario
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// SPP_201401_CAJ       : Implementación de controles de caja
// HPC_201502_CAJ       :  Incluir botón de filtro N0
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, fcButton, fcImgBtn, fcShapeBtn, wwdblook, StdCtrls,
// Inicio SPP_201401_CAJ : Implementación de controles de caja
  ExtCtrls, Grids, Wwdbigrd, Wwdbgrid, Db;
// Fin SPP_201401_CAJ : Implementación de controles de caja
type
  TfNivAcceso = class(TForm)
    dtgOfiDes: TwwDBGrid;
    dtgUsuarios: TwwDBGrid;
    BitAsignar: TButton;
    pnlNivel: TPanel;
    Shape2: TShape;
    Shape1: TShape;
    lblUser: TLabel;
    lblUserNOm: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    edtDesEqpUsr: TEdit;
    dblNiveles: TwwDBLookupCombo;
    BitGraba: TfcShapeBtn;
    BitNiv1: TButton;
    BitNiv2: TButton;
    BitNiv3: TButton;
    dtgUserNiv: TwwDBGrid;
    BitQuitar: TButton;
    BitSalir: TBitBtn;
    lblNivel: TLabel;
    // Inicio SPP_201401_CAJ : Implementación de controles de caja
    pnlCajImp: TPanel;
    btnGrabar: TButton;
    btnSalir: TButton;
    Shape3: TShape;
    rdbCaja: TRadioGroup;
    rdbImpresora: TRadioGroup;
    lblOfides: TLabel;
    // Inicio HPC_201502_CAJ
    BitNiv0: TButton;
    // Fin HPC_201502_CAJ
    
    // Fin SPP_201401_CAJ : Implementación de controles de caja
    procedure BitSalirClick(Sender: TObject);
    procedure dtgOfiDesRowChanged(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitAsignarClick(Sender: TObject);
    procedure dblNivelesChange(Sender: TObject);
    procedure BitGrabaClick(Sender: TObject);
    procedure BitNiv1Click(Sender: TObject);
    procedure BitNiv2Click(Sender: TObject);
    procedure BitNiv3Click(Sender: TObject);
    procedure BitQuitarClick(Sender: TObject);
    procedure dtgUsuariosRowChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
// Inicio SPP_201401_CAJ : Implementación de controles de caja
    procedure btnSalirClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure dtgOfiDesDblClick(Sender: TObject);
    procedure rdbImpresoraClick(Sender: TObject);
    procedure rdbCajaClick(Sender: TObject);
// Inicio HPC_201502_CAJ
    procedure BitNiv0Click(Sender: TObject);
// Fin HPC_201502_CAJ
// Fin SPP_201401_CAJ : Implementación de controles de caja
  private
    { Private declarations }
    procedure CargaUsers;
    procedure CargaUsersNivel(xNivel:String);
    procedure CargaLog(xUser:String;xTrans:Char);
  public
    { Public declarations }
  end;

var
  fNivAcceso: TfNivAcceso;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfNivAcceso.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfNivAcceso.CargaLog(xUser: String; xTrans: Char);
var xSQL:String;
begin
xSQL:='INSERT INTO CAJ_NIV_AUT_USU_LOG SELECT USERID, USERNIV, USUAUT, FECAUT, '+QuotedStr(DM1.wUsuario)+',SYSDATE,'+QuotedStr(xTrans)+' FROM CAJ_NIV_AUT_USU WHERE USERID='+QuotedStr(xUser);
DM1.DCOM1.AppServer.EjecutaSql(xSQL);
end;

procedure TfNivAcceso.CargaUsers;
var xSQL:String;
begin
xSQL:='SELECT A.USERID USERID,A.USERNOM USERNOM,B.ORIGEN FROM TGE007 A,USERTABLE B,TGE006 C  WHERE GRUPOID=''GRPCAJ'' AND A.USERID=B.USERID(+) AND B.ORIGEN IS NOT NULL AND B.ORIGEN='+QuotedStr(DM1.cdsUSES.FieldByName('OFDESID').AsString)+' AND A.USERID=C.USERID(+) AND C.FECEXP IS NULL ORDER BY A.USERNOM ';
DM1.cdsDLabo.Close;
DM1.cdsDLabo.DataRequest(xSQL);
DM1.cdsDLabo.Open;
end;

procedure TfNivAcceso.CargaUsersNivel(xNivel: String);
var xSQL:String;
begin
xSQL:='SELECT A.USERID,B.USERNOM,A.USERNIV FROM CAJ_NIV_AUT_USU A,USERTABLE B WHERE A.USERID=B.USERID(+) AND A.USERNIV='+QuotedStr(xNivel)+' AND B.ORIGEN='+QuotedStr(DM1.cdsUSES.FieldByName('OFDESID').AsString) ;
DM1.cdsCtasBco.Close;
DM1.cdsCtasBco.DataRequest(xSQL);
DM1.cdsCtasBco.Open;
end;

procedure TfNivAcceso.dtgOfiDesRowChanged(Sender: TObject);
begin
CargaUsers;
end;

procedure TfNivAcceso.FormActivate(Sender: TObject);
begin
CargaUsers; CargaUsersNivel('XX');
// Inicio SPP_201401_CAJ : Implementación de controles de caja
    If DM1.cdsUSES.FieldByName('FLGCAJFRONT').AsString='S' Then rdbCaja.ItemIndex:=0;
    If DM1.cdsUSES.FieldByName('FLGCAJFRONT').AsString='N' Then rdbCaja.ItemIndex:=1;
    If DM1.cdsUSES.FieldByName('TIPIMPCAJ').AsString='M' Then rdbImpresora.ItemIndex:=0;
    If DM1.cdsUSES.FieldByName('TIPIMPCAJ').AsString='L' Then rdbImpresora.ItemIndex:=1;
// Fin SPP_201401_CAJ : Implementación de controles de caja
end;


procedure TfNivAcceso.BitAsignarClick(Sender: TObject);
var xSQL:String;
begin
// Inicio SPP_201401_CAJ : Implementación de controles de caja
  lblUser.Caption:=DM1.cdsDLabo.FieldByName('USERID').AsString;
  lblUserNom.Caption:=DM1.cdsDLabo.FieldByName('USERNOM').AsString;
  xSQL:='SELECT CODNIV,DESNIV FROM CRE_NIV_AUT WHERE CODNIV BETWEEN ''N0'' AND ''N3'' ORDER BY CODNIV';
  DM1.cdsConsulta.Close;
  DM1.cdsConsulta.DataRequest(xSQL);
  DM1.cdsConsulta.Open;
  BitGraba.Enabled:=True;
  pnlNivel.Enabled:=True;
// Fin SPP_201401_CAJ : Implementación de controles de caja

end;

procedure TfNivAcceso.dblNivelesChange(Sender: TObject);
begin
 If DM1.cdsConsulta.Locate('CODNIV',VarArrayof([dblNiveles.Text]),[]) Then
      Begin
        edtDesEqpUsr.Text  := DM1.cdsConsulta.Fieldbyname('DESNIV').AsString ;
      End
   Else
      Begin
        If Length(dblNiveles.Text) <> 2 then
           Begin
              Beep;
              edtDesEqpUsr.Text  :='';
           End;
      End;
end;

procedure TfNivAcceso.BitGrabaClick(Sender: TObject);
var xSQL,xUser:String;
    Boton:Integer;
begin
   If Length(Trim(dblNiveles.Text))=0 Then
      Begin
         MessageDlg('Debe Seleccionar Un Nivel De USUARIO !!!', mtError, [mbOk], 0);
         Exit;
      End;
   Boton := Application.MessageBox ('Seguro De GRABAR NIVEL DE AUTONOMIA ','Autonomia De Usuarios',MB_YESNO+MB_ICONQUESTION);
   If Boton = ID_YES Then
      Begin
         xUser:=DM1.cdsDLabo.FieldByName('USERID').AsString;
         If Length(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(xUser)),'CAJ_NIV_AUT_USU','USERNIV')))= 0 Then
            Begin
               xSQL:='INSERT INTO CAJ_NIV_AUT_USU(USERID, USERNIV, USUAUT, FECAUT) VALUES ('+QuotedStr(xUser)+','+QuotedStr(dblNiveles.Text)+','+QuotedStr(DM1.wUsuario)+', SYSDATE)  ';
            End
         Else
            Begin
               CargaLog(xUser,'M');
               xSQL:='UPDATE CAJ_NIV_AUT_USU SET USERNIV='+QuotedStr(dblNiveles.Text)+' WHERE USERID='+QuotedStr(Trim(xUser));
            End;
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
         CargaUsersNivel(dblNiveles.Text);
         lblNivel.Caption:=edtDesEqpUsr.Text;
         lblUser.Caption:='';   lblUserNom.Caption:=''; dblNiveles.Text:='';
         pnlNivel.Enabled:=False;
         BitGraba.Enabled:=False;
      End;
      lblUser.Caption:='';   lblUserNom.Caption:=''; dblNiveles.Text:='';
      pnlNivel.Enabled:=False;
      BitGraba.Enabled:=False;


end;

procedure TfNivAcceso.BitNiv1Click(Sender: TObject);
begin
   lblNivel.Caption:=BitNiv1.Caption;
   CargaUsersNivel('N1');

end;

procedure TfNivAcceso.BitNiv2Click(Sender: TObject);
begin
   lblNivel.Caption:=BitNiv2.Caption;
   CargaUsersNivel('N2');
end;

procedure TfNivAcceso.BitNiv3Click(Sender: TObject);
begin
   lblNivel.Caption:=BitNiv3.Caption;
   CargaUsersNivel('N3');
end;

procedure TfNivAcceso.BitQuitarClick(Sender: TObject);
var xSQL,xUser,xNivel:String;
    Boton:Integer;
begin
If dtgUserNiv.DataSource.DataSet.RecordCount=0 Then Exit;
xUser:=DM1.cdsCtasBco.FieldByName('USERID').AsString;
xNivel:=DM1.cdsCtasBco.FieldByName('USERNIV').AsString;
Boton := Application.MessageBox ('Seguro De QUITAR NIVEL DE USUARIO ','Niveles De Usuario',MB_YESNO+MB_ICONQUESTION);
If Boton = ID_YES Then
   Begin
     CargaLog(xUser,'B');
     xSQL:='DELETE FROM CAJ_NIV_AUT_USU WHERE USERID='+QuotedStr(xUser);
     DM1.DCOM1.AppServer.EjecutaSql(xSQL);
     CargaUsersNivel(xNivel);
   End;


end;

procedure TfNivAcceso.dtgUsuariosRowChanged(Sender: TObject);
begin
CargaUsersNivel('XX');
end;

procedure TfNivAcceso.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.cdsDLabo.Close;
   DM1.cdsConsulta.Close;
   DM1.cdsCtasBco.Close;
end;

// Inicio SPP_201401_CAJ : Implementación de controles de caja
procedure TfNivAcceso.btnSalirClick(Sender: TObject);
begin
   pnlCajImp.Visible:=False;
end;

procedure TfNivAcceso.btnGrabarClick(Sender: TObject);
var xCaja,xImpr,xSQL:String;
    Boton:Integer;
    Puntero: TBookmark;
begin
   If rdbCaja.ItemIndex=0 Then
      If rdbImpresora.ItemIndex=-1 Then
         Begin
            MessageDlg('ES INDISPENSABLE SELECCIONAR UN TIPO DE IMPRESORA!!!! ', mtError, [mbOk], 0);
            Exit;
         End;
   If rdbCaja.ItemIndex=0 Then xCaja:='S';
   If rdbCaja.ItemIndex=1 Then xCaja:='N';
   If rdbImpresora.ItemIndex=0 Then xImpr:='M';
   If rdbImpresora.ItemIndex=1 Then xImpr:='L';
   If rdbImpresora.ItemIndex=-1 Then xImpr:='';
   Boton := Application.MessageBox('Seguro de Grabar', 'Caja Front', MB_YESNO + MB_ICONQUESTION);
   If Boton = ID_YES Then
      Begin
          Puntero := DM1.cdsUSES.GetBookmark;
          xSQL := 'UPDATE APO110 SET FLGCAJFRONT='+QuotedStr(xCaja)+',TIPIMPCAJ='+QuotedStr(xImpr)+' WHERE OFDESID='+QuotedStr(DM1.cdsUSES.FieldByName('OFDESID').AsString);
          DM1.DCOM1.AppServer.EjecutaSql(xSQL);
          xSQL:='SELECT OFDESID,OFDESNOM,FLGCAJFRONT,TIPIMPCAJ FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
          DM1.cdsUSES.Close;
          DM1.cdsUSES.DataRequest(xSQL);
          DM1.cdsUSES.Open;
          DM1.cdsUSES.GotoBookmark(Puntero);
      End;
   pnlCajImp.Visible:=False;
end;

procedure TfNivAcceso.dtgOfiDesDblClick(Sender: TObject);
begin
lblOfides.Caption:=DM1.cdsUSES.FieldByName('OFDESNOM').AsString;
If DM1.cdsUSES.FieldByName('FLGCAJFRONT').AsString='S' Then rdbCaja.ItemIndex:=0;
If DM1.cdsUSES.FieldByName('FLGCAJFRONT').AsString='N' Then rdbCaja.ItemIndex:=1;

If DM1.cdsUSES.FieldByName('TIPIMPCAJ').AsString='M' Then rdbImpresora.ItemIndex:=0;
If DM1.cdsUSES.FieldByName('TIPIMPCAJ').AsString='L' Then rdbImpresora.ItemIndex:=1;
If Length(Trim(DM1.cdsUSES.FieldByName('TIPIMPCAJ').AsString))=0 Then rdbImpresora.ItemIndex:=-1;
pnlCajImp.Visible:=True;
end;



procedure TfNivAcceso.rdbImpresoraClick(Sender: TObject);
begin
If rdbCaja.ItemIndex=1 Then
   Begin
       btnGrabar.Enabled:=False;
       MessageDlg('ES INDISPENSABLE QUE EXISTA UNA CAJA!!!! ', mtError, [mbOk], 0);
       Exit;
   End;
   btnGrabar.Enabled:=True;
end;



procedure TfNivAcceso.rdbCajaClick(Sender: TObject);
begin
If rdbCaja.ItemIndex=1 Then rdbImpresora.ItemIndex:=-1;
end;
// Fin SPP_201401_CAJ : Implementación de controles de caja

// Inicio HPC_201502_CAJ
procedure TfNivAcceso.BitNiv0Click(Sender: TObject);
begin
   lblNivel.Caption:=BitNiv0.Caption;
   CargaUsersNivel('N0');
end;
// Fin HPC_201502_CAJ

end.

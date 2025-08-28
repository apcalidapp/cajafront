unit CAJ611;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ611
// Formulario           :   fDepIndv
// Fecha de Creación    :   01/01/2011
// Autor                :   Hugo Noriega
// Objetivo             :   Confirmación del Depositos individuales

// Actualizaciones      :
// HPC_201112_CAJ  22/09/2011 -  Poder modificar el numero de deposito en cuenta individual
// HPP_201115_CAJ       : Pase a producción a partir del pase HPC_201112_CAJ
// HPC_201502_CAJ  : Rendición de depósitos en cuenta: Reportes
// CAJ_202306_HPC  : Se adicionó redondeo y comisión
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, Db,
  ppDB, ppDBPipe, ppCtrls, ppBands, ppPrnabl, ppClass, ppVar, ppCache,
  ppComm, ppRelatv, ppProd, ppReport,
  ppParameter, ppModule, daDataModule,
  fcButton, fcImgBtn, fcShapeBtn;

type
  TfDepIndv = class(TForm)
    BitGrabar: TBitBtn;
    z2bbtnSalir: TfcShapeBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    lblNombres: TLabel;
    lblDNI: TLabel;
    lblMonto: TLabel;
    Panel4: TPanel;
    lblCuenta: TLabel;
    Label6: TLabel;
    grbDeposito: TGroupBox;
    Label1: TLabel;
    edtDocDep: TEdit;
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure BitGrabarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
 // Inicio: HPP_201115_CAJ
    procedure edtDocDepKeyPress(Sender: TObject; var Key: Char);
 // Fin: HPP_201115_CAJ
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fDepIndv: TfDepIndv;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfDepIndv.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;

// Inicio HPC_201502_CAJ
procedure TfDepIndv.BitGrabarClick(Sender: TObject);
var xSQL,xAsoId:String;
    xRegistro:TBookmark;
begin
  If Length(Trim(edtDocDep.Text))=0 Then
     Begin
       MessageDlg('DEBE INGRESAR DOCUMENTO DEL DEPOSITO!!! ', mtError,[mbOk],0);
       Exit;
     End;
     xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
     If Trim(DM1.cdsHijo.FieldByName('DOCDEPCTA').AsString)=Trim(edtDocDep.Text) Then
    {    xSQL:='UPDATE CAJ_TRA_DET SET USURES='+QuotedStr(DM1.wUsuario)+' '+
              'WHERE ASOID='+QuotedStr(xAsoId)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' '+
              'AND NUMORDPAG='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+' '+
              'AND TO_CHAR(CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') ' }

        xSQL:='UPDATE CAJ_TRA_DET SET USURES='+QuotedStr(DM1.wUsuario)+' '+
              'WHERE ASOID='+QuotedStr(xAsoId)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' '+
              'AND NUMORDPAG='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+' '+
              'AND FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString)

     Else
     {   xSQL:='UPDATE CAJ_TRA_DET SET FECDEPCTA='+QuotedStr(DateToStr(DM1.FechaSys))+', '+
              'DOCDEPCTA='+QuotedStr(edtDocDep.Text)+', USURES='+QuotedStr(DM1.wUsuario)+'  '+
              'WHERE ASOID='+QuotedStr(xAsoId)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+'  '+
              'AND NUMORDPAG='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+'  '+
              'AND TO_CHAR(CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') '; }

        xSQL:='UPDATE CAJ_TRA_DET SET FECDEPCTA='+QuotedStr(DateToStr(DM1.FechaSys))+', '+
              'DOCDEPCTA='+QuotedStr(edtDocDep.Text)+', USURES='+QuotedStr(DM1.wUsuario)+'  '+
              'WHERE ASOID='+QuotedStr(xAsoId)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+'  '+
              'AND NUMORDPAG='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+'  '+
              'AND FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString);

     DM1.DCOM1.AppServer.EjecutaSql(xSQL);
     grbDeposito.Enabled:=False;  BitGrabar.Enabled:=False;

  // Inicio: HPP_201115_CAJ
     {xSQL:='SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,DOCDEPCTA,OBSDEP,FECORDPAG,ASOID,ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
           'WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+' AND A.ORDPAGO=B.NUMORDPAG AND A.NROFICIO=B.NROFICIO AND DOCDEPCTA IS NULL AND TO_CHAR(CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'')';
     If DM1.CountReg(xSQL)=0 Then
        Begin
            xSQL:='UPDATE CAJ_ASI_DEP_USU  SET DOCDEP=''PROCESADO'' WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND ORDPAGO='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+' AND TO_CHAR(FECASIG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'')';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
        End;}
     xRegistro:=DM1.cdsHijo.GetBookmark;

{     xSQL:='SELECT USERID,USUASIG,FECASIG,A.NROFICIO,ORDPAGO,DOCDEP,DOCDEPCTA,USURES,OBSDEP,FECORDPAG,ASOID, '+
           'ASONCTA,ASODNI,ASOAPENOM,MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
           'WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+'  '+
           'AND ORDPAGO='+QuotedStr(DM1.cdsPadre.fieldbyname('ORDPAGO').AsString)+' AND A.ORDPAGO=B.NUMORDPAG AND  '+
           'A.NROFICIO=B.NROFICIO AND TO_CHAR(CREFOTORG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') '+
           'ORDER BY B.ASOAPENOM ';  }
  // Fin: HPP_201115_CAJ
//Inicio CAJ_202306_HPC
       xSQL:='SELECT A.USERID,A.USUASIG,A.FECASIG,A.NROFICIO,A.ORDPAGO,A.DOCDEP,A.OBSDEP,B.DOCDEPCTA,B.USURES,B.FECORDPAG,B.ASOID,B.ASONCTA,B.ASODNI,B.ASOAPENOM,B.MONTO, '+
             ' CASE WHEN ROUND(B.MONTO,1)-B.MONTO > 0 THEN ROUND(B.MONTO,1)-B.MONTO WHEN ROUND(B.MONTO,1)-B.MONTO = 0 THEN 0 WHEN ROUND(B.MONTO,1)-B.MONTO < 0 THEN TRUNC(B.MONTO,1)+.1-B.MONTO END REDONDEO,'+
             'NVL(COMISION,0.00) COMISION '+
             'FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
             'WHERE A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND '+
             'A.ORDPAGO=B.NUMORDPAG AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' AND FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' '+
            'AND B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString)+' ORDER BY B.ASOAPENOM';
//Final CAJ_202306_HPC            

     DM1.cdsHijo.Close;
     DM1.cdsHijo.DataRequest(xSQL);
     DM1.cdsHijo.Open;
     DM1.cdsHijo.GotoBookmark(xRegistro);
     TNumericField(DM1.cdsHijo.fieldbyname('MONTO')).DisplayFormat:='###,##0.#0';
end;
// Fin HPC_201502_CAJ

procedure TfDepIndv.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

procedure TfDepIndv.FormActivate(Sender: TObject);
begin
//   edtDocDep.SetFocus;
end;

// Inicio: HPP_201115_CAJ
procedure TfDepIndv.edtDocDepKeyPress(Sender: TObject; var Key: Char);
begin
   if Key in ['.',' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] THEN
      Key := #0;
   if Key = #13 then
      BitGrabar.SetFocus;
end;
// Fin: HPP_201115_CAJ

end.

unit CAJ401b;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401b.pas
// Formulario              : fAutCieCaja
// Fecha de Creación       :
// Autor                   : Hugo Noriega
// Objetivo                : Autorización de Cierre de caja
////////////////////////////////////////////////////////////////////////

// Actualizaciones         :
// HPC_201404_CAJ          : Cierres de Operaciones diarios a cajeros de Ofides.
// SPP_201403_CAJ          : Cambios de acuerdo a los documentos HPC_201404 y HPC_201405.
// COB_202401_CAJ          : Moficiación de la Autorización del Cierre de Caja

interface

uses
// Inicio SPP_201403_CAJ          : Cierres de Operaciones diarios a cajeros de Ofides
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, Grids, Wwdbigrd, Wwdbgrid,Db,
  StdCtrls, ExtCtrls, wwdblook, Buttons;
// Fin SPP_201403_CAJ          : Cierres de Operaciones diarios a cajeros de Ofides

type
  TfAutCieCaja = class(TForm)
    dtgUsuCaja: TwwDBGrid;
    BitAutCierre: TfcShapeBtn;
    BitDesAutCie: TfcShapeBtn;
    z2bbtnSalir: TfcShapeBtn;
    // Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
    lblTit: TLabel;
    DBLkOfiDes: TwwDBLookupCombo;
    pnlOfiDes: TPanel;
    EdtOfiDes: TEdit;
    btnMostrar: TSpeedButton;
    // Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides

    procedure z2bbtnSalirClick(Sender: TObject);
    procedure BitAutCierreClick(Sender: TObject);
    procedure BitDesAutCieClick(Sender: TObject);
    procedure dtgUsuCajaDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    // Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
    procedure btnMostrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure DBLkOfiDesNotInList(Sender: TObject; LookupTable: TDataSet;
      NewValue: String; var Accept: Boolean);
    // Fin  SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
  private
    { Private declarations }
    function VerficaEstado(xUser,xFecTrans,xOfiDes:String):Boolean;
    // Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
    procedure LimpiarGrid;
    // Fin  SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides

  public
    { Public declarations }
  end;

var
  fAutCieCaja: TfAutCieCaja;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfAutCieCaja.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfAutCieCaja.BitAutCierreClick(Sender: TObject);
var xSQL:String;
    xCaja01,xCaja02:Integer;
begin

// Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
  xSQL:='SELECT DISTINCT USUARIO,FECTRANS,OFDESID FROM CAJA900 WHERE FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString)+' AND ANULADO IS NULL ';
// Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
  xCaja01:=DM1.CountReg(xSQL);
  xSQL:='SELECT USUARIO,FECTRANS,OFDESID FROM CAJ_AUT_CIE WHERE FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString)+' AND ESTADO=''0'' ';
  xCaja02:=DM1.CountReg(xSQL);
//Inicio CAJ_202401_HPC
//If (xCaja01-xCaja02)>1  Then
  If (xCaja01-xCaja02)>0 Then

     Begin
        xSQL:='SELECT USUARIO,FECTRANS,OFDESID FROM CAJ_AUT_CIE WHERE USUARIO='+QuotedStr(DM1.cdsPadre.FieldByName('USUARIO').AsString)+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString)+' AND ESTADO<>''1'' ';
        If DM1.CountReg(xSQL)=0 Then
        Begin
            xSQL:='INSERT INTO CAJ_AUT_CIE(USUARIO,FECTRANS,OFDESID,USUAUT,FECAUT,ESTADO) VALUES ('+QuotedStr(DM1.cdsPadre.FieldByName('USUARIO').AsString)+','+QuotedStr(DateToStr(DM1.FechaSys))+','+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString)+','+QuotedStr(DM1.wUsuario)+',SYSDATE,'+QuotedStr('0')+')';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            // Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
            btnMostrarClick(self);
            {xSQL:='SELECT USUARIO,USERNOM,FECTRANS,OFDESID FROM CAJA900,USERTABLE WHERE FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' '+
                  'AND OFDESID='+QuotedStr(DM1.xOfiDes)+' AND ANULADO IS NULL AND CAJA900.USUARIO=USERTABLE.USERID';
            DM1.cdsPadre.Close;
            DM1.cdsPadre.DataRequest(xSQL);
            DM1.cdsPadre.Open;}
            // fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
        End;
     End
  Else
    //  MessageDlg(' NO SE PUEDE AUTORIZAR EL CIERRE DE TODAS LAS CAJAS!!!! ', mtError,[mbOk],0);
      MessageDlg(' NO EXISTE CAJA APERTURADA PARA AUTORIZAR EL CIERRE!!!! ', mtError,[mbOk],0);
//Final CAJ_202401_HPC 
end;

procedure TfAutCieCaja.BitDesAutCieClick(Sender: TObject);
var xSQL:String;
begin
  xSQL:='SELECT USUARIO,FECTRANS,OFDESID FROM CAJ_AUT_CIE WHERE USUARIO='+QuotedStr(DM1.cdsPadre.FieldByName('USUARIO').AsString)+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString)+' AND ESTADO<>''1'' ';
  If DM1.CountReg(xSQL)>0 Then
     Begin
      xSQL:='UPDATE CAJ_AUT_CIE SET USUANU='+QuotedStr(DM1.wUsuario)+',FECANU=SYSDATE,ESTADO=''1'' WHERE USUARIO='+QuotedStr(DM1.cdsPadre.FieldByName('USUARIO').AsString)+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.cdsPadre.FieldByName('OFDESID').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      // Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
      btnMostrarClick(self);
      {xSQL:='SELECT USUARIO,USERNOM,FECTRANS,OFDESID FROM CAJA900,USERTABLE WHERE FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' '+
            'AND OFDESID='+QuotedStr(DM1.xOfiDes)+' AND ANULADO IS NULL AND CAJA900.USUARIO=USERTABLE.USERID';
      DM1.cdsPadre.Close;
      DM1.cdsPadre.DataRequest(xSQL);
      DM1.cdsPadre.Open;}
      // fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
     End;
end;

procedure TfAutCieCaja.dtgUsuCajaDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
  If VerficaEstado(DM1.cdsPadre.FieldByName('USUARIO').AsString,DateToStr(DM1.FechaSys),DM1.cdsPadre.FieldByName('OFDESID').AsString) Then
     Begin
       dtgUsuCaja.Canvas.Font.Color := clGreen;
       dtgUsuCaja.DefaultDrawDataCell(rect,Field,State);
     End;


end;


function TfAutCieCaja.VerficaEstado(xUser, xFecTrans, xOfiDes: String): Boolean;
var xSQL:String;
begin
    Result:=False;
    xSQL:='SELECT USUARIO,FECTRANS,OFDESID FROM CAJ_AUT_CIE WHERE USUARIO='+QuotedStr(xUser)+' AND FECTRANS='+QuotedStr(xFecTrans)+' AND OFDESID='+QuotedStr(xOfiDes)+' AND ESTADO=''0'' ';
    If DM1.CountReg(xSQL) > 0 Then
       Begin
          Result:=True;
       End;
end;


// Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
procedure TfAutCieCaja.btnMostrarClick(Sender: TObject);
var
  xSQL : String;
begin
   xSQL:='SELECT DISTINCT USUARIO,USERNOM, FECTRANS,OFDESID FROM CAJA900, USERTABLE '
        + 'WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' '
        +   'AND OFDESID='  + QuotedStr(DBLkOfiDes.Text) + ' AND ANULADO IS NULL '
        +   'AND CAJA900.USUARIO=USERTABLE.USERID '
        +   'AND USUARIO NOT IN ( SELECT USUARIO FROM CAJA902 '
        +                         'WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys))
        +                          ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text) + ')';
      DM1.cdsPadre.Close;
      DM1.cdsPadre.DataRequest(xSQL);
      DM1.cdsPadre.Open;
end;
// Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides


// Inicio: SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
procedure TfAutCieCaja.FormActivate(Sender: TObject);
var
  xSQL : String;
begin
   xSQL := 'SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
   DM1.cdsOfdes.Close;
   DM1.cdsOfdes.DataRequest(xSQL);
   DM1.cdsOfdes.Open;

   LimpiarGrid;
end;
// Fin: SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides


// Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
procedure TfAutCieCaja.LimpiarGrid;
var
   xSQL : String;
begin
   xSQL:='SELECT DISTINCT USUARIO,USERNOM, FECTRANS,OFDESID FROM CAJA900, USERTABLE '
        + 'WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' '
        +   'AND OFDESID=''XY'' AND ANULADO IS NULL '
        +   'AND CAJA900.USUARIO=USERTABLE.USERID';
      DM1.cdsPadre.Close;
      DM1.cdsPadre.DataRequest(xSQL);
      DM1.cdsPadre.Open;
end;
// Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides


// Inicio SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
procedure TfAutCieCaja.DBLkOfiDesChange(Sender: TObject);
begin

   IF DBLkOfiDes.visible THEN
   BEGIN
      IF DM1.cdsOfdes.Locate('OFDESID', VarArrayof([DBLkOfiDes.Text]), []) THEN
      BEGIN
         EdtOfiDes.Text := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString;
         LimpiarGrid;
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
// Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides

// Inicio  SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
procedure TfAutCieCaja.DBLkOfiDesNotInList(Sender: TObject;
  LookupTable: TDataSet; NewValue: String; var Accept: Boolean);
begin
  Accept:=Lookuptable.locate(TwwDBCustomLookupCombo(Sender).Lookupfield,Newvalue,[]);
  if not Accept then
    TwwDBCustomLookupCombo(sender).dropdown;
end;
// Fin SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides

end.

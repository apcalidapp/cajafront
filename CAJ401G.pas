////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401G.pas
// Formulario              : FreimRecDes
// Fecha de Creación       : 21/03/2022
// Autor                   : Isaac Revilla
// Objetivo                : Reimpresiones de recibos de desembolso en efectivo.
////////////////////////////////////////////////////////////////////////
//CAJ_202201_HPC           : Formulario para reimpresión de desembolso         
//Inicio CAJ_202201_HPC
unit CAJ401G;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, Grids, Wwdbigrd, Wwdbgrid,
  wwdbdatetimepicker, StdCtrls, ExtCtrls, Buttons, wwdblook, ppBands,
  ppCtrls, ppPrnabl, ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv,
  ppDB, ppDBPipe, db, ComCtrls;

type
  TFreimRecDes = class(TForm)
    gbCtrlOto: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    DBLkOfiDes: TwwDBLookupCombo;
    btnprocesar: TBitBtn;
    Panel2: TPanel;
    EdtOfiDes: TEdit;
    DtpFecIni: TwwDBDateTimePicker;
    z2bbtnSalir: TfcShapeBtn;
    fcImpRecibo: TfcShapeBtn;
    gpbPAgos: TGroupBox;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    dbgPAgos: TwwDBGrid;
    TabSheet2: TTabSheet;
    dbgPagosDev: TwwDBGrid;
    TabSheet3: TTabSheet;
    dbgPagosDevApo: TwwDBGrid;
    TabSheet4: TTabSheet;
    dbgPagosDevExcFSC: TwwDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure DBLkOfiDesExit(Sender: TObject);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure fcImpReciboClick(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);

  private
    Procedure MstDesembolso;
    Procedure MstDesembolsoDev;
    Procedure MstDesembolsoDevApo;
    Procedure MstDesembolsoDevExcFSC;

    { Private declarations }
  public 
    { Public declarations }
  end;

var
  FreimRecDes: TFreimRecDes;

implementation

uses CAJDM1, CAJ401a;

{$R *.dfm}

procedure TFreimRecDes.FormCreate(Sender: TObject);
Var xSQL:  string;
begin
   DM1.cdsHijo.Close;
   DM1.cdsProvin.Close;
   DM1.cdsProf.Close;
   DM1.cdsPlantilla.Close;

   DM1.cdsOfdes.Close;
   xSQL:='SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
   DM1.cdsOfdes.DataRequest(xSQL);
   DM1.cdsOfdes.Open;
   EdtOfiDes.Enabled := False;
   //DBLkOfiDes.Text := DM1.xOfiDes;
   DBLkOfiDes.Enabled := True;
   DM1.xReimp := 'S';
   DtpFecIni.Date := DM1.FechaSys;
end;

procedure TFreimRecDes.DBLkOfiDesExit(Sender: TObject);
begin
   if Length(DBLkOfiDes.Text)>0 then
   begin
    DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]);
    EdtOfiDes.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
   end
   else
   begin
    EdtOfiDes.Text :='';
   end;
end;

procedure TFreimRecDes.DBLkOfiDesChange(Sender: TObject);
begin
  DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]);
  EdtOfiDes.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
end;

procedure TFreimRecDes.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;


procedure TFreimRecDes.fcImpReciboClick(Sender: TObject);
Var xTot: Currency;
    xEstado,xCodmod,xApenom,xDNI,xDesembolso:String;

begin
   If PageControl1.TabIndex = 0 Then
   begin
     xEstado:= DM1.cdsHijo.FieldByName('ASOTIPID').AsString;
     xCodmod:= DM1.cdsHijo.FieldByName('ASOCODMOD').AsString;
     xApenom:= DM1.cdsHijo.FieldByName('ASOAPENOM').AsString;
     xDNI:= DM1.cdsHijo.FieldByName('ASODNI').AsString;
     xDesembolso:= FormatFloat('###,###,###.#0', DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat);
   end;
   If PageControl1.TabIndex = 1 Then
   begin
     xEstado:= DM1.cdsProvin.FieldByName('ASOTIPID').AsString;
     xCodmod:= DM1.cdsProvin.FieldByName('ASOCODMOD').AsString;
     xApenom:= DM1.cdsProvin.FieldByName('ASOAPENOM').AsString;
     xDNI:= DM1.cdsProvin.FieldByName('ASODNI').AsString;
     xDesembolso:= FormatFloat('###,###,###.#0', DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat);
   end;
   If PageControl1.TabIndex = 2 Then
   begin
     xEstado:= DM1.cdsProf.FieldByName('ASOTIPID').AsString;
     xCodmod:= DM1.cdsProf.FieldByName('ASOCODMOD').AsString;
     xApenom:= DM1.cdsProf.FieldByName('ASOAPENOM').AsString;
     xDNI:= DM1.cdsProf.FieldByName('ASODNI').AsString;
     xDesembolso:= FormatFloat('###,###,###.#0', DM1.cdsProf.FieldByName('MONTOSOL').AsFloat);
   end;
   If PageControl1.TabIndex = 3 Then
   begin
     xEstado:= DM1.cdsPlantilla.FieldByName('ASOTIPID').AsString;
     xCodmod:= DM1.cdsPlantilla.FieldByName('ASOCODMOD').AsString;
     xApenom:= DM1.cdsPlantilla.FieldByName('ASOAPENOM').AsString;
     xDNI:= DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
     xDesembolso:= FormatFloat('###,###,###.#0', DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat);
   end;

   Try
      fPagEfe := TfPagEfe.create(self);
      DM1.xReimp := 'S';
      fPagEfe.edtEstado.Text := DM1.RecuperaDatos('APO107', 'ASOTIPID', trim(DM1.cdsHijo.FieldByName('ASOTIPID').AsString), 'ASOTIPDES');
      fPagEfe.dbeEstado.Text := xEstado;
      fPagEfe.dbeCodMod.Text := xCodmod;
      fPagEfe.dbeApeNom.Text := xApenom;
      fPagEfe.wEdtDni.Text := xDNI;
      fPagEfe.dbeTelf1.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASOTELF1');
      fPagEfe.dbeTelf2.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASOTELF2');
      fPagEfe.mDirAso.Lines.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASODIR') + '  /  ' + DM1.RecuperaDatos('APO122', 'ZIPID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ZIPID'), 'ZIPDES') + '  /  ' + DM1.RecuperaDatos('TGE121', 'DPTOID||CIUDID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'CIUDID'), 'CIUDDES') + '  /  ' + DM1.RecuperaDatos('APO158', 'DPTOID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'DPTOID'), 'DPTODES');
      fPagEfe.dbeDesembolso.Text := xDesembolso;
      fPagEfe.Showmodal;
   Finally
      fPagEfe.Free;
   End;
end;



procedure TFreimRecDes.MstDesembolso;
  Var xSql:  String;
begin
   xSql := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,'
   +' CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE CREFOTORG = '+ QuotedStr(DtpFecIni.Text)
   +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text) +' AND NVL(IMPCOM,''X'') = ''S'' ORDER BY ASOAPENOM';
  DM1.cdsHijo.Close;
  DM1.cdsHijo.DataRequest(xSql);
  DM1.cdsHijo.Open;
end;


procedure TFreimRecDes.MstDesembolsoDev;
Var xSql:String;
begin
   xSql := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB, DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,'
   +' ASOFECDEV CREFOTORG,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM DES_DEV_EFE'
   +' WHERE ASOFECDEV = ' + QuotedStr(DtpFecIni.Text)+' AND CODOFI = '+QuotedStr(DBLkOfiDes.Text)+' AND NVL(IMPCOM,''X'') = ''S'' ORDER BY ASOAPENOM';
   DM1.cdsProvin.Close;
   DM1.cdsProvin.DataRequest(xSQL);
   DM1.cdsProvin.Open;
end;

procedure TFreimRecDes.MstDesembolsoDevApo;
Var xSql:String;
begin
   xSql := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM'
   +' DES_DEV_APO_EFE WHERE ASOFECDEV=' + QuotedStr(DtpFecIni.Text) + ' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
   + ' AND NVL(IMPCOM,''X'') = ''S'' ORDER BY ASOAPENOM';
   DM1.cdsProf.Close;
   DM1.cdsProf.DataRequest(xSQL);
   DM1.cdsProf.Open;
end;

procedure TFreimRecDes.MstDesembolsoDevExcFSC;
Var xSql:String;
begin
   xSql := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,'
   +' IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM COB_DEV_EXC_FSC WHERE ASOFECDEV=' + QuotedStr(DtpFecIni.Text)+' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
   +'  AND NVL(IMPCOM,''X'') = ''S'' ORDER BY ASOAPENOM';
   DM1.cdsPlantilla.Close;
   DM1.cdsPlantilla.DataRequest(xSQL);
   DM1.cdsPlantilla.Open;
end;


procedure TFreimRecDes.btnprocesarClick(Sender: TObject);
begin
  if Length(DtpFecIni.Text)<=0 then
  begin
    MessageDlg('Seleccione la fecha', mtError, [mbOk], 0);
    Exit;
  end;

  if Length(DBLkOfiDes.Text)<=0 then
  begin
    MessageDlg('Seleccione el origen de desembolso', mtError, [mbOk], 0);
    Exit;
  end;

   MstDesembolso;
   MstDesembolsoDev;
   MstDesembolsoDevApo;
   MstDesembolsoDevExcFSC;
end;



procedure TFreimRecDes.PageControl1Change(Sender: TObject);
begin
  If TabSheet1.Showing Then DM1.xSal := 'DP'; 
  If TabSheet2.Showing Then DM1.xSal := 'DD';
  If TabSheet3.Showing Then DM1.xSal := 'DA';
  If TabSheet4.Showing Then DM1.xSal := 'DF';

  If PageControl1.TabIndex = 0 Then  Label2.Caption:='Fecha de otorgamiento';
  If PageControl1.TabIndex = 1 Then  Label2.Caption:='Fecha de otorgamiento';
  If PageControl1.TabIndex = 2 Then  Label2.Caption:='Fecha de devolución';
  If PageControl1.TabIndex = 3 Then  Label2.Caption:='Fecha de devolución';
end;

end.
//Final CAJ_202201_HPC

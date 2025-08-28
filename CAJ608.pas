////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ608.pas
// Formulario              : fDetDepCta
// Fecha de Creación       : 01/01/2010
// Autor                   : Eduardo Alva
// Objetivo                : Detalles de Orden de Desembolso

////////////////////////////////////////////////////////////////////////
// HPC_201502_CAJ  : Detalles de depósitos en cuenta

unit CAJ608;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, fcButton, fcImgBtn, fcShapeBtn,
  StdCtrls, ExtCtrls, Buttons, DBGrids, ppDB, ppDBPipe, ppCtrls, ppBands,
  ppVar, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd, ppReport;

type
  TfDetDepCta = class(TForm)
    dtgDetAso: TwwDBGrid;
    z2bbtnSalir: TfcShapeBtn;
    pnlDatos: TPanel;
    Shape1: TShape;
    lblNroOficio: TLabel;
    Label3: TLabel;
    dtgData: TDBGrid;
    BitExporta: TBitBtn;
    BitImprimir: TBitBtn;
    Depositos: TppReport;
    ppHeaderBand10: TppHeaderBand;
    ppLabel109: TppLabel;
    Titulos01: TppLabel;
    ppLabel112: TppLabel;
    ppLabel165: TppLabel;
    ppLabel168: TppLabel;
    ppSystemVariable28: TppSystemVariable;
    ppSystemVariable29: TppSystemVariable;
    ppSystemVariable30: TppSystemVariable;
    ppLabel169: TppLabel;
    ppLabel170: TppLabel;
    ppLabel172: TppLabel;
    Titulos02: TppLabel;
    ppLabel173: TppLabel;
    ppLabel174: TppLabel;
    ppLabel175: TppLabel;
    ppLine50: TppLine;
    ppLine51: TppLine;
    ppLabel176: TppLabel;
    ppLabel4: TppLabel;
    ppDBText86: TppDBText;
    ppLabel232: TppLabel;
    ppDetailBand10: TppDetailBand;
    ppDBText58: TppDBText;
    ppDBText57: TppDBText;
    ppDBText61: TppDBText;
    ppDBText59: TppDBText;
    ppDBText85: TppDBText;
    ppFooterBand10: TppFooterBand;
    ppSummaryBand10: TppSummaryBand;
    ppLine52: TppLine;
    ppLine53: TppLine;
    ppLabel177: TppLabel;
    ppLabel178: TppLabel;
    ppDBCalc50: TppDBCalc;
    ppLabel179: TppLabel;
    ppLabel216: TppLabel;
    ppLabel224: TppLabel;
    ppLabel226: TppLabel;
    dbDepositos: TppDBPipeline;
    lblNoDep: TppLabel;
    lblSiDep: TppLabel;
    lblCanDep: TppLabel;
    lblCanNDep: TppLabel;
    lblTotal: TppLabel;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    lblUsuario: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel5: TppLabel;
    ppDBText1: TppDBText;
    ppLabel8: TppLabel;
// Inicio HPC_201502_CAJ
    lblRegistros: TLabel;
// Fin HPC_201502_CAJ
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitExportaClick(Sender: TObject);
    procedure BitImprimirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fDetDepCta: TfDetDepCta;

implementation

uses CAJDM1, CAJ607;

{$R *.dfm}

procedure TfDetDepCta.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfDetDepCta.FormActivate(Sender: TObject);
var xCantidad:Integer;
    xMonto:Currency;
begin
   xCantidad:=0; xMonto:=0;
   DM1.cdsHijo.First;
   While Not DM1.cdsHijo.Eof Do
   Begin
      xMonto:= xMonto + DM1.cdsHijo.fieldbyname('MONTO').AsCurrency ;
      xCantidad:= xCantidad + 1;
      DM1.cdsHijo.Next;
   End;
   dtgDetAso.ColumnByName('ASOAPENOM').FooterValue :='Total ';
   dtgDetAso.ColumnByName('MONTO').FooterValue :=FormatFloat('###,###.#0',xMonto);
   dtgDetAso.ColumnByName('ASONCTA').FooterValue :=' '+FormatFloat('###,##0',xCantidad)+' Reg.';
end;

procedure TfDetDepCta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     fRenDepCta.BitDetalle.Enabled:=True;
     fRenDepCta.z2bbtnSalir.Enabled:=True;

end;

// Inicio HPC_201502_CAJ
procedure TfDetDepCta.BitExportaClick(Sender: TObject);
var xSQL:String;
begin
  If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
     Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
     End;
//   xSQL:='SELECT ASONCTA,ASODNI,ASOAPENOM,TO_NUMBER(MONTO) MONTO FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
//         'WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND A.ORDPAGO=B.NUMORDPAG AND TO_CHAR(HREG,''YYYY'')=TO_CHAR(SYSDATE,''YYYY'') ';
  xSQL:='SELECT DISTINCT NROFICIO,ASONCTA,ASODNI,ASOAPENOM,MONTO,DOCDEPCTA,MODULOID '+
        'FROM (SELECT A.NROFICIO,ASONCTA,ASODNI,ASOAPENOM,TO_NUMBER(B.MONTO) MONTO,DOCDEPCTA,MODULOID '+
        'FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B, CAJ_TRA_DEP C '+
        'WHERE A.FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' AND A.NROFICIO=C.NOFID AND '+
        'B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString)+' AND A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' '+
        'AND A.FECASIG=B.FECORDPAG AND A.NROFICIO=B.NROFICIO AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.ORDPAGO=B.NUMORDPAG '+
        'AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' ) ';

  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  If DM1.cdsQry.RecordCount > 0 Then
     Begin
        Try
           dtgData.DataSource:=DM1.dsQry;
           DM1.HojaExcel('DETALLES_DEPOSITOS',DM1.dsQry, dtgData);
        Except
         on Ex: Exception do
          Application.MessageBox(PChar(Ex.Message), 'ERROR', 16);
        End;
     End;
end;
// Fin HPC_201502_CAJ

// Inicio HPC_201502_CAJ
procedure TfDetDepCta.BitImprimirClick(Sender: TObject);
var xSQL:String;
    xNDep,xSDep:Currency;
    xNCDep,xSCDep:Integer;
begin
  If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
     Begin
        MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
        Exit;
     End;
{   xSQL:='SELECT ASONCTA,ASODNI,ASOAPENOM,TO_NUMBER(MONTO) MONTO,DOCDEPCTA FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B '+
         'WHERE USERID='+QuotedStr(DM1.wUsuario)+' AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.NROFICIO=B.NROFICIO AND A.ORDPAGO=B.NUMORDPAG '; }

   xSQL:='SELECT DISTINCT NROFICIO,ASONCTA,ASODNI,ASOAPENOM,MONTO,DOCDEPCTA,MODULOID '+
         'FROM (SELECT A.NROFICIO,ASONCTA,ASODNI,ASOAPENOM,TO_NUMBER(B.MONTO) MONTO,DOCDEPCTA,MODULOID '+
         'FROM CAJ_ASI_DEP_USU A, CAJ_TRA_DET B, CAJ_TRA_DEP C '+
         'WHERE A.FECASIG='+QuotedStr(DM1.cdsPadre.FieldByName('FECASIG').AsString)+' AND A.NROFICIO=C.NOFID AND '+
         'B.FECORDPAG='+QuotedStr(DM1.cdsPadre.FieldByName('FECORDPAG').AsString)+' AND A.USERID='+QuotedStr(DM1.cdsPadre.FieldByName('USERID').AsString)+' '+
         'AND A.FECASIG=B.FECORDPAG AND A.NROFICIO=B.NROFICIO AND A.NROFICIO='+QuotedStr(DM1.cdsPadre.fieldbyname('NROFICIO').AsString)+' AND A.ORDPAGO=B.NUMORDPAG '+
         'AND A.ORDPAGO='+QuotedStr(DM1.cdsPadre.FieldByName('ORDPAGO').AsString)+' ) ';

  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSQL);
  DM1.cdsQry.Open;
  If DM1.cdsQry.RecordCount > 0 Then
     Begin
        xNDep:=0;xSDep:=0; xNCDep:=0;xSCDep:=0;
        While Not DM1.cdsQry.Eof Do
        Begin
           If Length(Trim(DM1.cdsQry.FieldByName('DOCDEPCTA').AsString))=0 Then
              Begin
                 xNDep:=xNDep + DM1.cdsQry.FieldByName('MONTO').AsCurrency;  xNCDep:=xNCDep + 1;
              End
           Else
              Begin
                 xSDep:=xSDep + DM1.cdsQry.FieldByName('MONTO').AsCurrency;  xSCDep:=xSCDep + 1;
              End;

           DM1.cdsQry.Next;
        End;
        lblCanDep.Caption:= IntToStr(xSCDep)+'  Asociados';
        lblCanNDep.Caption:= IntToStr(xNCDep)+'  Asociados';
        lblTotal.Caption:= IntToStr(xNCDep+xSCDep)+'  Asociados';
        lblNoDep.Caption:=DM1.FormatoNumeros(FloatToStr(xNDep));
        lblSiDep.Caption:=DM1.FormatoNumeros(FloatToStr(xSDep));
        lblUsuario.Caption:=DM1.wUsuario;
        Depositos.Print;
        Depositos.Stop;
     End;
     DM1.cdsQry.Close;
end;
// Fin HPC_201502_CAJ

end.

unit CAJ603;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 18/09/2011
// Unidad                  : CAJ603.pas
// Formulario              : fContApeCie
// Fecha de Creación       : 30/06/2011
// Autor                   : Hugo Noriega
// Objetivo                : Control de Apertura y Cierre
////////////////////////////////////////////////////////////////////////
// Actualizaciones:
// HPP_201111_CAJ
// HPC_201210_CAJ : 18/09/2012 : Imprimir Control de Apertura y Cierres
// DPP_201210_CAJ : Se realiza el pase a producción a partir del HPC_201210_CAJ

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, fcButton, fcImgBtn,
// Inicio: DPP_201210_CAJ
  fcShapeBtn, Buttons, wwdbdatetimepicker, ppEndUsr, ppProd, ppClass,
  ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, ppPrnabl, ppCtrls, ppBands,
  ppCache, ppVar, ppParameter, ppViewr
  ,ComObj,Excel2000, DB, Wwdatsrc, DBClient, wwclient;
// Fin: DPP_201210_CAJ

type
  TfContApeCie = class(TForm)
    dbgOfDes: TwwDBGrid;
    dbgDetalle: TwwDBGrid;
    lblOrigen: TLabel;
    z2bbtnSalir: TfcShapeBtn;
// Inicio: DPP_201210_CAJ
    dtpFecha: TwwDBDateTimePicker;
    Label1: TLabel;
    btnprocesar: TBitBtn;
    bbtnRep: TBitBtn;
    ppdb1: TppDBPipeline;
    pprControl: TppReport;
    ppd1: TppDesigner;
    ppParameterList1: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine14: TppLine;
    ppLine15: TppLine;
    ppLabel12: TppLabel;
    ppLabel238: TppLabel;
    ppLabel239: TppLabel;
    ppLabel240: TppLabel;
    ppLabel241: TppLabel;
    ppLabel242: TppLabel;
    ppSystemVariable37: TppSystemVariable;
    ppSystemVariable38: TppSystemVariable;
    ppSystemVariable39: TppSystemVariable;
    ppLabel243: TppLabel;
    ppLabel244: TppLabel;
    ppLabel245: TppLabel;
    ppDBText9: TppDBText;
    ppLabel13: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLine16: TppLine;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppLine17: TppLine;
    ppFooterBand1: TppFooterBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine13: TppLine;
    BitExporta: TBitBtn;
    sdlgGuardaArchivo: TSaveDialog;
    dsDet: TwwDataSource;
    cdsDet: TwwClientDataSet;
// Fin: DPP_201210_CAJ
    procedure dbgOfDesRowChanged(Sender: TObject);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
// Inicio: DPP_201210_CAJ
    procedure btnprocesarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure bbtnRepClick(Sender: TObject);
    procedure dtpFechaEnter(Sender: TObject);
    procedure pprControlPreviewFormCreate(Sender: TObject);
    procedure BitExportaClick(Sender: TObject);
// Fin: DPP_201210_CAJ
  private
    { Private declarations }
    procedure DetalleCajas(xOfDesId:String);
  public
    { Public declarations }
     Procedure GeneraExcelControlAperturaCierre;
  end;

var
  fContApeCie: TfContApeCie;

implementation

uses CAJDM1;

{$R *.dfm}

{ TfContApeCie }

{ TfContApeCie }

procedure TfContApeCie.DetalleCajas(xOfDesId: String);
var xSQL:String;
begin
    lblOrigen.Caption:=DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
   // Inicio: DPP_201210_CAJ
    xSQL:='SELECT A.OFDESID,C.OFDESNOM,A.USERID,USERNIV,D.USERNOM,NVL(ESTADO,''NO APERTURADA'') ESTADO,FAPERTURA,FCIERRE, FECCIE '
         +'  FROM (SELECT A.USERID,USERNIV,B.OFDESID FROM CAJ_NIV_AUT_USU A,TGE006 B WHERE A.USERID=B.USERID(+) AND USERNIV=''N1'' ) A, '
         +'       (SELECT A.USUARIO,A.FECTRANS,A.OFDESID,NVL(ESTADO,''ABIERTA'') ESTADO,FAPERTURA, FCIERRE, FECREG FECCIE  '
         +'          FROM (SELECT USUARIO,FECTRANS,OFDESID,FAPERTURA,FCIERRE '
         +'                  FROM CAJ_CON_APE_CIE '
         +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+') A, '
         +'               (SELECT USUARIO,FECTRANS,OFDESID,''CERRADA'' ESTADO, FECREG '
         +'                  FROM CAJA902 '
         +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+') B  '
         +'         WHERE A.USUARIO=B.USUARIO(+) AND A.FECTRANS=B.FECTRANS(+) AND A.OFDESID=B.OFDESID(+) ) B, '
         +'       APO110 C,TGE006 D '
         +' WHERE A.USERID=B.USUARIO(+) AND A.OFDESID=B.OFDESID(+) '
         +'   AND A.OFDESID=C.OFDESID AND A.USERID=D.USERID AND D.FECEXP IS NULL AND A.OFDESID='+QuotedStr(xOfDesId)
         +' ORDER BY ESTADO ';
   // Fin: DPP_201210_CAJ
     DM1.cdsConsulta.Close;
     DM1.cdsConsulta.DataRequest(xSQL);
     DM1.cdsConsulta.Open;
end;

procedure TfContApeCie.dbgOfDesRowChanged(Sender: TObject);
begin
  DetalleCajas(DM1.cdsOfDes.FieldByName('OFDESID').AsString);
end;

procedure TfContApeCie.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfContApeCie.FormCreate(Sender: TObject);
begin
// Inicio: DPP_201210_CAJ
   dtpFecha.Date:=Date;
   DM1.cdsConsulta.INDEXFIELDNAMES:='';
// Fin: DPP_201210_CAJ
   DM1.cdsOfdes.Close;
   DM1.cdsOfdes.DataRequest('SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID');
   DM1.cdsOfdes.Open;
   DM1.cdsOfdes.First;
   DetalleCajas(DM1.cdsOfDes.FieldByName('OFDESID').AsString);
end;

procedure TfContApeCie.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   DM1.cdsOfdes.Close;
   DM1.cdsConsulta.Close;
end;

// Inicio: DPP_201210_CAJ
procedure TfContApeCie.btnprocesarClick(Sender: TObject);
begin
   DetalleCajas(DM1.cdsOfDes.FieldByName('OFDESID').AsString);
end;
// Fin: DPP_201210_CAJ

// Inicio: DPP_201210_CAJ
procedure TfContApeCie.FormKeyPress(Sender: TObject; var Key: Char);
begin
   IF Key = #13 THEN
   BEGIN
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   END;
end;
// Fin: DPP_201210_CAJ

// Inicio: DPP_201210_CAJ
procedure TfContApeCie.bbtnRepClick(Sender: TObject);
var
   xSQL : String;
begin
   if not DM1.cdsConsulta.Active then
   begin
      ShowMessage('Debe Filtrar la Fecha que desea Imprimir');
      Exit;
   end;

   xSQL:='SELECT A.OFDESID, C.OFDESNOM, A.USERID, USERNIV, D.USERNOM, NVL(ESTADO,''NO APERTURADA'') ESTADO, FAPERTURA, FCIERRE, '
        +'       FECCIE, BOVEDA, REMESA, '''+DateToStr(dtpFecha.Date)+''' FECREP '
        +'  FROM (SELECT A.USERID,USERNIV,B.OFDESID FROM CAJ_NIV_AUT_USU A,TGE006 B WHERE A.USERID=B.USERID(+) AND USERNIV=''N1'' ) A, '
        +'       (SELECT A.USUARIO,A.FECTRANS,A.OFDESID,NVL(ESTADO,''ABIERTA'') ESTADO,FAPERTURA, FCIERRE, FECREG FECCIE, BOVEDA, REMESA  '
        +'          FROM (SELECT USUARIO,FECTRANS,OFDESID,FAPERTURA,FCIERRE '
        +'                  FROM CAJ_CON_APE_CIE '
        +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date)) +') A, '
        +'               (SELECT USUARIO,FECTRANS,OFDESID,''CERRADA'' ESTADO, FECREG '
        +'                  FROM CAJA902 '
        +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+') B, '
        +'               (SELECT USUARIO, OFDESID, '
        +'                       sum( case when tip_asign_id=''BOV'' then NVL(monasign,0) else 0 end ) BOVEDA, '
        +'                       sum( case when tip_asign_id=''REM'' then NVL(monasign,0) else 0 end ) REMESA '
        +'                  FROM CAJA900 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+' and nvl(anulado,''N'')=''N'' '
        +'                 GROUP BY USUARIO, OFDESID ) E '
        +'         WHERE A.USUARIO=B.USUARIO(+) AND A.FECTRANS=B.FECTRANS(+) AND A.OFDESID=B.OFDESID(+) '
        +'           AND A.USUARIO=E.USUARIO(+) AND A.OFDESID=E.OFDESID(+) ) B, '
        +'       APO110 C,TGE006 D '
        +' WHERE A.USERID=B.USUARIO(+) AND A.OFDESID=B.OFDESID(+) '
        +'   AND A.OFDESID=C.OFDESID AND A.USERID=D.USERID AND D.FECEXP IS NULL '
        +' ORDER BY A.OFDESID, ESTADO, A.USERID ';
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;

   ppdb1.DataSource:=DM1.dsQry1;
   pprControl.Print;
   //ppd1.ShowModal;
end;
// Fin: DPP_201210_CAJ

// Inicio: DPP_201210_CAJ
procedure TfContApeCie.dtpFechaEnter(Sender: TObject);
begin
   DM1.cdsConsulta.Close;
end;
// Fin: DPP_201210_CAJ

// Inicio: DPP_201210_CAJ
procedure TfContApeCie.pprControlPreviewFormCreate(Sender: TObject);
begin
   pprControl.PreviewForm.WindowState:=WsMaximized;
   TppViewer(pprControl.PreviewForm.Viewer).ZoomPercentage:=100;
end;
// Fin: DPP_201210_CAJ

procedure TfContApeCie.BitExportaClick(Sender: TObject);
var
   xSQL : String;
begin
   if not DM1.cdsConsulta.Active then
      begin
          ShowMessage('Debe Filtrar la Fecha que desea Exportar');
          Exit;
      end;
        xSQL:='SELECT A.OFDESID, C.OFDESNOM, A.USERID, USERNIV, D.USERNOM, NVL(ESTADO,''NO APERTURADA'') ESTADO, FAPERTURA, FCIERRE, '
        +'       FECCIE, BOVEDA, REMESA, '''+DateToStr(dtpFecha.Date)+''' FECREP '
        +'  FROM (SELECT A.USERID,USERNIV,B.OFDESID FROM CAJ_NIV_AUT_USU A,TGE006 B WHERE A.USERID=B.USERID(+) AND USERNIV=''N1'' ) A, '
        +'       (SELECT A.USUARIO,A.FECTRANS,A.OFDESID,NVL(ESTADO,''ABIERTA'') ESTADO,FAPERTURA, FCIERRE, FECREG FECCIE, BOVEDA, REMESA  '
        +'          FROM (SELECT USUARIO,FECTRANS,OFDESID,FAPERTURA,FCIERRE '
        +'                  FROM CAJ_CON_APE_CIE '
        +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date)) +') A, '
        +'               (SELECT USUARIO,FECTRANS,OFDESID,''CERRADA'' ESTADO, FECREG '
        +'                  FROM CAJA902 '
        +'                 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+') B, '
        +'               (SELECT USUARIO, OFDESID, '
        +'                       sum( case when tip_asign_id=''BOV'' then NVL(monasign,0) else 0 end ) BOVEDA, '
        +'                       sum( case when tip_asign_id=''REM'' then NVL(monasign,0) else 0 end ) REMESA '
        +'                  FROM CAJA900 WHERE FECTRANS='+QuotedStr(DateToStr(dtpFecha.Date))+' and nvl(anulado,''N'')=''N'' '
        +'                 GROUP BY USUARIO, OFDESID ) E '
        +'         WHERE A.USUARIO=B.USUARIO(+) AND A.FECTRANS=B.FECTRANS(+) AND A.OFDESID=B.OFDESID(+) '
        +'           AND A.USUARIO=E.USUARIO(+) AND A.OFDESID=E.OFDESID(+) ) B, '
        +'       APO110 C,TGE006 D '
        +' WHERE A.USERID=B.USUARIO(+) AND A.OFDESID=B.OFDESID(+) '
        +'   AND A.OFDESID=C.OFDESID AND A.USERID=D.USERID AND D.FECEXP IS NULL '
        +' ORDER BY A.OFDESID, ESTADO, A.USERID ';

   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;

   Screen.Cursor := crHourGlass;
   cdsDet.Close;
   cdsDet.DataRequest(xSQL);
   cdsDet.Open;
   Screen.Cursor := crDefault;        

   GeneraExcelControlAperturaCierre
   
end;


Procedure TfContApeCie.GeneraExcelControlAperturaCierre;
Var
   wAno, wMes, wDia: Word;
   xNomArchivo: String;
   xFecha: String;
   Sheet, XLApp: Variant;
   i, xContador : Integer;

Begin
   decodedate(DM1.FechaSys, wAno, wMes, wDia);
   xFecha := inttostr(wAno) + DM1.StrZero(inttostr(wMes), 2) + DM1.StrZero(inttostr(wDia), 2);
   xNomArchivo := 'REP_APERTURA_CIERRE_'+ xFecha;
   sdlgGuardaArchivo.FileName := xNomArchivo;
////////////////////////////////////////////////////////
   If sdlgGuardaArchivo.Execute Then
   Begin

      XLApp := CreateOleObject('Excel.Application');
      XLApp.Visible := True;
      XLApp.Workbooks.Add(xlWBatWorkSheet);
      XLApp.Workbooks[1].WorkSheets[1].Name := xNomArchivo; // Se nombra a la Hoja
      Sheet := XLApp.Workbooks[1].WorkSheets[xNomArchivo]; // Focus a la Hoja
      
      i := 2;
      inc(i);
      sheet.cells[2, 1] := 'DERRAMA MAGISTERIAL';
      sheet.cells[2, 3] := 'RESUMEN DE CONTROL DE APERTURA';
      sheet.cells[2, 4] := 'Y CIERRE A NIVEL NACIONAL';
      sheet.cells[2, 6] := 'FECHA:';
      sheet.cells[2, 7] := dtpFecha.Date;
      sheet.cells[2, 1].Font.Bold := True;
      sheet.cells[2, 3].Font.Bold := True;
      sheet.cells[2, 4].Font.Bold := True;
      sheet.cells[2, 6].Font.Bold := True;
      sheet.cells[2, 7].Font.Bold := True;
      sheet.Columns[4].ColumnWidth := 30;
      sheet.Columns[5].ColumnWidth := 30;
      sheet.Columns[7].HorizontalAlignment:= xlHAlignCenter;
      sheet.cells[2, 7].NumberFormat:= 'dd/mm/yyyy';

      sheet.cells[i, 1] := 'Sistema de Caja';
      sheet.cells[i, 6] := 'PERIODO:';
      sheet.cells[i, 7] := FormatDateTime('yyyyMM',dtpFecha.Date);
      sheet.cells[i, 6].Font.Bold := True;
      sheet.cells[i, 7].Font.Bold := True;
      inc(i);inc(i);
      sheet.Columns[1].ColumnWidth := 25;
      sheet.Columns[3].ColumnWidth := 35;
      sheet.Columns[4].ColumnWidth := 30;
      sheet.Columns[7].ColumnWidth := 20;
      sheet.Columns[3].HorizontalAlignment:= xlHAlignLeft;
      sheet.Columns[4].HorizontalAlignment:= xlHAlignLeft;
      sheet.Columns[5].HorizontalAlignment:= xlHAlignLeft;
      sheet.Columns[6].HorizontalAlignment:= xlHAlignLeft;
      sheet.Columns[7].HorizontalAlignment:= xlHAlignLeft;

      For xContador := 1 To 7 Do
      Begin
         sheet.cells[i, xContador].Interior.Color := clMoneyGreen;
         sheet.cells[i, xContador].Font.Bold := True;
         sheet.cells[i, xContador].Font.Name := 'Calibri';
         sheet.cells[i, xContador].Font.Size := 12;
      End;

      sheet.cells[i, 1] := 'Origen de Operaciones';
      sheet.cells[i, 2] := 'Cajero(a)';
      sheet.cells[i, 3] := 'Fecha Apertura';
      sheet.cells[i, 4] := 'Monto Boveda';
      sheet.cells[i, 5] := 'Monto Remesa';
      sheet.cells[i, 6] := 'Fecha Cierre';
      sheet.cells[i, 7] := 'Estado de Caja';
      cdsDet.First;

      While Not cdsDet.Eof Do
      Begin
         inc(i);
         sheet.cells[i, 1] := cdsDet.FieldbyName('OFDESID').AsString +' '+ cdsDet.FieldbyName('OFDESNOM').AsString;
         sheet.cells[i, 2] := cdsDet.FieldbyName('USERID').AsString;
         sheet.cells[i, 3] := ''''+ cdsDet.FieldbyName('FAPERTURA').AsString;
         sheet.cells[i, 4] := floattostrf(cdsDet.FieldbyName('BOVEDA').AsFloat, ffNumber, 15, 2);
         sheet.cells[i, 5] := floattostrf(cdsDet.FieldbyName('REMESA').AsFloat, ffNumber, 15, 2);
         sheet.cells[i, 6] := ''''+ cdsDet.FieldbyName('FECCIE').AsString;
         sheet.cells[i, 7] := cdsDet.FieldbyName('ESTADO').AsString;
         cdsDet.Next;
      End;
      inc(i);
      Screen.Cursor := crDefault;
      Showmessage('Archivo generado correctamente');       

   End;
End;

end.

unit CAJ614;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, wwdbdatetimepicker, Buttons, wwdblook, ppDB,
  ppDBPipe, ppBands, ppClass, ppCtrls, ppVar, ppPrnabl, ppCache, ppComm,
  ppRelatv, ppProd, ppReport, Grids, Wwdbigrd, Wwdbgrid;

type
  TfOperaCaja = class(TForm)
    grpRepDes: TGroupBox;
    Panel1: TPanel;
    EdtTipDes: TEdit;
    BitPrint: TBitBtn;
    BitSalir: TBitBtn;
    dtpkInicio: TwwDBDateTimePicker;
    dtpkFin: TwwDBDateTimePicker;
    rdgSeleccion: TRadioGroup;
    chkOriOpe: TCheckBox;
    DBLkOfiDes: TwwDBLookupCombo;
    Panel2: TPanel;
    EdtOfiDes: TEdit;
    ppRepCtrCaj: TppReport;
    ppHeaderBand5: TppHeaderBand;
    ppLblTitulo1: TppLabel;
    ppLblFrmDes1: TppLabel;
    ppLabel141: TppLabel;
    ppLabel142: TppLabel;
    ppLabel143: TppLabel;
    ppLabel144: TppLabel;
    ppLabel145: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppSystemVariable4: TppSystemVariable;
    ppLabel146: TppLabel;
    ppLabel147: TppLabel;
    ppLabel148: TppLabel;
    ppDetailBand5: TppDetailBand;
    ppDBText64: TppDBText;
    ppDBText68: TppDBText;
    ppDBText69: TppDBText;
    ppDBText70: TppDBText;
    ppDBText71: TppDBText;
    ppDBText72: TppDBText;
    ppDBText73: TppDBText;
    ppDBText74: TppDBText;
    ppDBText75: TppDBText;
    ppDBText76: TppDBText;
    ppShape3: TppShape;
    ppDBText77: TppDBText;
    ppDBText1: TppDBText;
    ppSummaryBand4: TppSummaryBand;
    ppLine26: TppLine;
    ppLabel126: TppLabel;
    ppLabel127: TppLabel;
    ppLine28: TppLine;
    ppLabel137: TppLabel;
    ppLabel138: TppLabel;
    ppDBCalc82: TppDBCalc;
    ppLabel139: TppLabel;
    ppLabel140: TppLabel;
    ppDBCalc83: TppDBCalc;
    ppDBCalc1: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppGroup13: TppGroup;
    ppGroupHeaderBand13: TppGroupHeaderBand;
    ppDBText67: TppDBText;
    ppLabel104: TppLabel;
    ppLabel105: TppLabel;
    ppGroupFooterBand13: TppGroupFooterBand;
    ppLine25: TppLine;
    ppLabel124: TppLabel;
    ppLabel125: TppLabel;
    ppLabel133: TppLabel;
    ppLabel134: TppLabel;
    ppDBCalc80: TppDBCalc;
    ppLabel135: TppLabel;
    ppLabel136: TppLabel;
    ppDBCalc81: TppDBCalc;
    ppLine30: TppLine;
    ppDBCalc2: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppGroup14: TppGroup;
    ppGroupHeaderBand14: TppGroupHeaderBand;
    ppDBText66: TppDBText;
    ppDBText65: TppDBText;
    ppLabel106: TppLabel;
    ppLabel107: TppLabel;
    ppLabel108: TppLabel;
    ppLine23: TppLine;
    ppLabel109: TppLabel;
    ppLabel110: TppLabel;
    ppLabel111: TppLabel;
    ppLabel112: TppLabel;
    ppLabel113: TppLabel;
    ppLabel114: TppLabel;
    ppLabel115: TppLabel;
    ppLabel116: TppLabel;
    ppShape4: TppShape;
    ppLabel117: TppLabel;
    ppLabel118: TppLabel;
    ppShape5: TppShape;
    ppShape6: TppShape;
    ppLabel119: TppLabel;
    ppLabel120: TppLabel;
    ppLabel121: TppLabel;
    ppLine27: TppLine;
    ppLabel128: TppLabel;
    ppLabel129: TppLabel;
    ppLabel130: TppLabel;
    ppLabel131: TppLabel;
    ppLabel132: TppLabel;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppGroupFooterBand14: TppGroupFooterBand;
    ppLine24: TppLine;
    ppLabel122: TppLabel;
    ppLabel123: TppLabel;
    ppDBCalc71: TppDBCalc;
    ppDBCalc72: TppDBCalc;
    ppDBCalc73: TppDBCalc;
    ppLine29: TppLine;
    ppDBCalc3: TppDBCalc;
    ppDBDatos: TppDBPipeline;
    ppDbData: TppDBPipeline;
    ppRepNominal: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppLblTitulo: TppLabel;
    ppLblFrmDes: TppLabel;
    ppLabel63: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppSystemVariable8: TppSystemVariable;
    ppSystemVariable9: TppSystemVariable;
    ppLabel77: TppLabel;
    ppLabel78: TppLabel;
    ppLabel79: TppLabel;
    ppDetailBand4: TppDetailBand;
    ppDBText58: TppDBText;
    ppDBText59: TppDBText;
    ppDBText60: TppDBText;
    ppDBText61: TppDBText;
    ppDBText62: TppDBText;
    ppDBText63: TppDBText;
    ppSummaryBand3: TppSummaryBand;
    ppLine21: TppLine;
    ppLabel102: TppLabel;
    ppLabel103: TppLabel;
    ppLine22: TppLine;
    ppDBCalc68: TppDBCalc;
    ppDBCalc69: TppDBCalc;
    ppDBCalc70: TppDBCalc;
    ppGroup11: TppGroup;
    ppGroupHeaderBand11: TppGroupHeaderBand;
    ppDBText54: TppDBText;
    ppDBText55: TppDBText;
    ppLabel88: TppLabel;
    ppLabel91: TppLabel;
    ppGroupFooterBand11: TppGroupFooterBand;
    ppLabel100: TppLabel;
    ppLabel101: TppLabel;
    ppLine20: TppLine;
    ppDBCalc65: TppDBCalc;
    ppDBCalc66: TppDBCalc;
    ppDBCalc67: TppDBCalc;
    ppGroup12: TppGroup;
    ppGroupHeaderBand12: TppGroupHeaderBand;
    ppDBText56: TppDBText;
    ppLabel89: TppLabel;
    ppDBText57: TppDBText;
    ppLabel90: TppLabel;
    ppLabel92: TppLabel;
    ppLabel93: TppLabel;
    ppLabel94: TppLabel;
    ppLabel95: TppLabel;
    ppLabel96: TppLabel;
    ppLabel97: TppLabel;
    ppLine18: TppLine;
    ppGroupFooterBand12: TppGroupFooterBand;
    ppLine19: TppLine;
    ppLabel98: TppLabel;
    ppLabel99: TppLabel;
    ppDBCalc62: TppDBCalc;
    ppDBCalc63: TppDBCalc;
    ppDBCalc64: TppDBCalc;
    Panel3: TPanel;
    DBLkuCTipDes: TwwDBLookupCombo;
// Inicio: HPP_201101_CAJ por EALVA
    BitExporta: TBitBtn;
    dbgReporte: TwwDBGrid;
// Fin: HPP_201101_CAJ por EALVA
//
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLkuCTipDesChange(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure rdgSeleccionClick(Sender: TObject);
    procedure chkOriOpeClick(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
// Inicio: HPP_201101_CAJ por EALVA
    procedure BitExportaClick(Sender: TObject);
// Fin: HPP_201101_CAJ por EALVA
//
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fOperaCaja: TfOperaCaja;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TfOperaCaja.BitSalirClick(Sender: TObject);
begin
    Close;
end;

procedure TfOperaCaja.FormActivate(Sender: TObject);
begin
    rdgSeleccion.ItemIndex:=0;
    DBLkOfiDes.Enabled := False;
    dtpkInicio.Date:=DM1.FechaSys;
    dtpkFin.Date:=DM1.FechaSys;
    DBLkuCTipDes.Text:='04';
end;

procedure TfOperaCaja.DBLkuCTipDesChange(Sender: TObject);
begin
   If DM1.cdsTipDesem.Locate('TIPDESEID',VarArrayof([DBLkuCTipDes.Text]),[]) Then
      Begin
        EdtTipDes.Text  := DM1.cdsTipDesem.fieldbyname('TIPDESEABR').AsString ;
      End
   Else
      Begin
        if Length(DBLkuCTipDes.Text) <> 2 then
           Begin
              Beep;
              EdtTipDes.Text  :='';
           End;
      End

end;

procedure TfOperaCaja.DBLkOfiDesChange(Sender: TObject);
begin
   If DM1.cdsOfdes.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]) Then
      Begin
        EdtOfiDes.Text  := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString ;
      End
   Else
      Begin
        if Length(DBLkOfiDes.Text) <> 2 then
           Begin
              Beep;
              EdtOfiDes.Text  :='';
           End;
      End;

end;

procedure TfOperaCaja.rdgSeleccionClick(Sender: TObject);
begin
If rdgSeleccion.ItemIndex = 0 Then
   Begin
      DBLkuCTipDes.Text := '' ;  DBLkuCTipDes.Enabled := True;  chkOriOpe.Enabled := False ;
   End
Else
   Begin
      DBLkuCTipDes.Text := '04' ; DBLkuCTipDes.Enabled := False; chkOriOpe.Enabled := True ;
   End;
end;

procedure TfOperaCaja.chkOriOpeClick(Sender: TObject);
begin
If chkOriOpe.Checked = True Then
   Begin
      DBLkOfiDes.Enabled := True ;       
   End
Else
   Begin
      DBLkOfiDes.Enabled := False;
      DBLkOfiDes.Text := '' ; EdtOfiDes.Text := '' ;
   End;
end;

procedure TfOperaCaja.BitPrintClick(Sender: TObject);
var xSQL:String;
begin
If rdgSeleccion.ItemIndex = 0 Then
   Begin
      If Length(Trim(EdtTipDes.Text))=0 Then
         Begin
           MessageDlg(' Seleccione Un Tipo De Desembolso, Verifique  ', mtError,[mbOk],0);
           Exit;
         End;

      xSQL:='SELECT A.DPTOID,NVL(B.DPTODES,''POR IDENTIFICAR'') DPTODES,A.USEID, '+
            'NVL(C.USENOM,''POR IDENTIFICAR'') USENOM,A.ASOCODMOD,A.ASOAPENOM,  '+
            'A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR,A.CREFOTORG,A.USUARIO '+
            'FROM CRE301 A,TGE158 B,APO101 C  WHERE CREFOTORG BETWEEN To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'')  AND '+
            'To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') AND TIPDESEID='+QuotedStr(Trim(DBLkuCTipDes.Text))+' AND CREESTID<>''13'' AND A.DPTOID=B.DPTOID(+) AND A.UPROID=C.UPROID(+) '+
            'AND A.UPAGOID=C.UPAGOID(+) AND A.USEID=C.USEID(+) '+
            'ORDER BY A.DPTOID,A.USEID,A.CREFOTORG,A.ASOAPENOM ';


      DM1.cdsQry1.Close;
      DM1.cdsQry1.DataRequest(xSQL) ;
      DM1.cdsQry1.Open;
      If DM1.cdsQry1.RecordCount > 0 Then
           Begin
             ppDbDatos.DataSource.DataSet :=DM1.cdsQry1;
             ppLblTitulo.Caption := 'REPORTE DE CREDITOS OTORGADOS DEL '+DateToStr(dtpkInicio.Date)+' AL '+DateToStr(dtpkFin.Date);
             ppLblFrmDes.Caption := 'FORMA DE DESEMBOLSO : '+Trim(EdtTipDes.Text);
             ppRepNominal.Print;
             ppRepNominal.Cancel;
             DM1.cdsQry1.Close;
           End
        Else
           MessageDlg(' No Existe Información Para Este RANGO , Verifique  ', mtError,[mbOk],0);
           DM1.cdsQry1.Close;
        End

Else
   Begin
      //Control De Caja
      If chkOriOpe.Checked Then
         Begin
            If Length(Trim(EdtOfiDes.Text))=0 Then
               Begin
                  MessageDlg(' Seleccione Un Origen De Operaciones , Verifique  ', mtError,[mbOk],0);
                  Exit;
               End;
         End;

      If chkOriOpe.Checked Then
      xSQL:='SELECT A.OFDESID,B.OFDESNOM OFDESNOM, '+
            'SUBSTR(A.CREDID,7,2)||''-''||SUBSTR(A.CREDID,11,5) CREDITO, '+
            'A.CREFOTORG,A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.TIPCREID,A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR,A.USUARIO,CASE WHEN A.ANULACAJA=''S'' THEN ''ANULADO'' ELSE A.CRENUMCOMP END COMCAJ, '+
            'A.FECHACAJA FECCAJ,SUBSTR(A.CAJAUSU,1,8) USRCAJ,CASE WHEN A.FLGCAJA=''S'' THEN 1 ELSE 0 END DESEMB, '+
            'CASE WHEN A.FLGCAJA=''S'' THEN NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) ELSE 0 END PAGADO '+
            'FROM CRE301 A,APO110 B WHERE A.CREFOTORG BETWEEN '+
            'To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') '+
            'AND A.TIPDESEID=''04'' AND A.CREESTID<>''13'' AND '+
            'A.OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND A.OFDESID=B.OFDESID '+
            'ORDER BY A.OFDESID,A.CREFOTORG,A.ASOAPENOM'
      Else
      xSQL:='SELECT A.OFDESID,B.OFDESNOM OFDESNOM, '+
            'SUBSTR(A.CREDID,7,2)||''-''||SUBSTR(A.CREDID,11,5) CREDITO, '+
            'A.CREFOTORG,A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.TIPCREID,A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR,A.USUARIO,CASE WHEN A.ANULACAJA=''S'' THEN ''ANULADO'' ELSE A.CRENUMCOMP END COMCAJ, '+
            'A.FECHACAJA FECCAJ,SUBSTR(A.CAJAUSU,1,8) USRCAJ,CASE WHEN A.FLGCAJA=''S'' THEN 1 ELSE 0 END DESEMB, '+
            'CASE WHEN A.FLGCAJA=''S'' THEN NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) ELSE 0 END PAGADO '+
            'FROM CRE301 A,APO110 B WHERE A.CREFOTORG BETWEEN '+
            'To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') '+
            'AND A.TIPDESEID=''04'' AND A.CREESTID<>''13'' AND '+
            'A.OFDESID=B.OFDESID '+
            'ORDER BY A.OFDESID,A.CREFOTORG,A.ASOAPENOM';

      DM1.cdsQry1.Close;
      DM1.cdsQry1.DataRequest(xSQL) ;
      DM1.cdsQry1.Open;
      If DM1.cdsQry1.RecordCount > 0 Then
         Begin
             ppDbData.DataSource.DataSet :=DM1.cdsQry1;
             ppLblTitulo1.Caption := 'OPERACIONES EN CAJA POR CREDITOS APROBADOS DEL '+DateToStr(dtpkInicio.Date)+' AL '+DateToStr(dtpkFin.Date);
             ppLblFrmDes1.Caption := 'FORMA DE DESEMBOLSO : '+Trim(EdtTipDes.Text);
             ppRepCtrCaj.Print;
             ppRepCtrCaj.Cancel;
             DM1.cdsQry1.Close;
         End
      Else
           MessageDlg(' No Existe Información Para Este RANGO , Verifique  ', mtError,[mbOk],0);
           DM1.cdsQry1.Close;


   End;

end;

procedure TfOperaCaja.BitExportaClick(Sender: TObject);
var xSQL:String;
begin

// Inicio: HPP_201101_CAJ por EALVA
// Memorándum 013-2010-DM-CB - SAR2010-013 - DAD- ????
// Exportar la operaciones de caja.

Screen.Cursor:= crHourGlass;
If rdgSeleccion.ItemIndex = 0 Then
   Begin
      If Length(Trim(EdtTipDes.Text))=0 Then
         Begin
           MessageDlg(' Seleccione Un Tipo De Desembolso, Verifique  ', mtError,[mbOk],0);
           Exit;
         End;

      xSQL:='SELECT A.DPTOID,NVL(B.DPTODES,''POR IDENTIFICAR'') DPTODES,A.USEID, '+
            'NVL(C.USENOM,''POR IDENTIFICAR'') USENOM,A.ASOCODMOD,A.ASOAPENOM,  '+
            'A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR,TO_CHAR(A.CREFOTORG,''DD/MM/YYYY'') CREFOTORG,A.USUARIO '+
            'FROM CRE301 A,TGE158 B,APO101 C  WHERE CREFOTORG BETWEEN To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'')  AND '+
            'To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') AND TIPDESEID='+QuotedStr(Trim(DBLkuCTipDes.Text))+' AND CREESTID<>''13'' AND A.DPTOID=B.DPTOID(+) AND A.UPROID=C.UPROID(+) '+
            'AND A.UPAGOID=C.UPAGOID(+) AND A.USEID=C.USEID(+) '+
            'ORDER BY A.DPTOID,A.USEID,A.CREFOTORG,A.ASOAPENOM ';
      DM1.cdsQry1.Close;
      DM1.cdsQry1.DataRequest(xSQL) ;
      DM1.cdsQry1.Open;
      If DM1.cdsQry1.RecordCount > 0 Then
           Begin
             dbgReporte.DataSource := DM1.dsQry1;
             DM1.ExportaGridExcel(dbgReporte,'Nominal');
           End
        Else
           MessageDlg(' No Existe Información Para Este RANGO , Verifique  ', mtError,[mbOk],0);
           DM1.cdsQry1.Close;
        End

Else
   Begin
      If chkOriOpe.Checked Then
         Begin
            If Length(Trim(EdtOfiDes.Text))=0 Then
               Begin
                  MessageDlg(' Seleccione Un Origen De Operaciones , Verifique  ', mtError,[mbOk],0);
                  Exit;
               End;
         End;
      If chkOriOpe.Checked Then
      xSQL:='SELECT A.OFDESID,B.OFDESNOM OFDESNOM, '+
            'SUBSTR(A.CREDID,7,2)||''-''||SUBSTR(A.CREDID,11,5) CREDITO, '+
            'TO_CHAR(A.CREFOTORG,''DD/MM/YYYY'') CREFOTORG,A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.TIPCREID,A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR, '+
            'A.USUARIO,CASE WHEN A.ANULACAJA=''S'' THEN ''ANULADO'' ELSE A.CRENUMCOMP END COMCAJ, '+
            'A.FECHACAJA FECCAJ,SUBSTR(A.CAJAUSU,1,8) USRCAJ,CASE WHEN A.FLGCAJA=''S'' THEN 1 ELSE 0 END DESEMB, '+
            'CASE WHEN A.FLGCAJA=''S'' THEN NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) ELSE 0 END PAGADO '+
            'FROM CRE301 A,APO110 B WHERE A.CREFOTORG BETWEEN '+
            'To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') '+
            'AND A.TIPDESEID=''04'' AND A.CREESTID<>''13'' AND '+
            'A.OFDESID='+QuotedStr(Trim(DBLkOfiDes.Text))+' AND A.OFDESID=B.OFDESID '+
            'ORDER BY A.OFDESID,A.CREFOTORG,A.ASOAPENOM'
      Else
      xSQL:='SELECT A.OFDESID,B.OFDESNOM OFDESNOM, '+
            'SUBSTR(A.CREDID,7,2)||''-''||SUBSTR(A.CREDID,11,5) CREDITO, '+
            'TO_CHAR(A.CREFOTORG,''DD/MM/YYYY'') CREFOTORG,A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.TIPCREID,A.CREMTOOTOR CREMTOOTOR,A.CREMTONABO CREMTONABO,NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) CREMTOGIR, '+
            'A.USUARIO,CASE WHEN A.ANULACAJA=''S'' THEN ''ANULADO'' ELSE A.CRENUMCOMP END COMCAJ, '+
            'A.FECHACAJA FECCAJ,SUBSTR(A.CAJAUSU,1,8) USRCAJ,CASE WHEN A.FLGCAJA=''S'' THEN 1 ELSE 0 END DESEMB, '+
            'CASE WHEN A.FLGCAJA=''S'' THEN NVL(A.CREMTOGIR,0)-NVL(A.CREMONINS,0) ELSE 0 END PAGADO '+
            'FROM CRE301 A,APO110 B WHERE A.CREFOTORG BETWEEN '+
            'To_Date('+QuotedStr(DateToStr(dtpkInicio.Date))+',''dd/mm/yyyy'') AND To_Date('+QuotedStr(DateToStr(dtpkFin.Date))+',''dd/mm/yyyy'') '+
            'AND A.TIPDESEID=''04'' AND A.CREESTID<>''13'' AND '+
            'A.OFDESID=B.OFDESID '+
            'ORDER BY A.OFDESID,A.CREFOTORG,A.ASOAPENOM';

      DM1.cdsQry1.Close;
      DM1.cdsQry1.DataRequest(xSQL) ;
      DM1.cdsQry1.Open;
      If DM1.cdsQry1.RecordCount > 0 Then
         Begin
             dbgReporte.DataSource := DM1.dsQry1;
             DM1.ExportaGridExcel(dbgReporte,'Por_Cajero');
         End
      Else
           MessageDlg(' No Existe Información Para Este RANGO , Verifique  ', mtError,[mbOk],0);
           DM1.cdsQry1.Close;


   End;
   Screen.Cursor := crDefault;
   // Fin: HPP_201101_CAJ por EALVA
end;

end.

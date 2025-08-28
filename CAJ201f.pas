// Inicio: HPP_200904_CAJ realizado por JDCRUZ
unit CAJ201f;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, ppCtrls, ppBands,
  ppPrnabl, ppClass, ppVar, ppCache, ppProd, ppReport, ppComm, ppRelatv,
  ppDB, ppDBPipe, ppDBBDE, ppStrtch, ppSubRpt;

type
  TfDetReg = class(TForm)
    dtgDetReg: TwwDBGrid;
    BitSalir: TBitBtn;
    BitPrint: TBitBtn;
    DbDetTel: TppDBPipeline;
    DbDetTelppField1: TppField;
    DbDetTelppField2: TppField;
    DbDetTelppField3: TppField;
    DbDetTelppField4: TppField;
    DbDetTelppField5: TppField;
    DbDetTelppField6: TppField;
    DbDetTelppField7: TppField;
    DbDetTelppField8: TppField;
    RepDetTel: TppReport;
    ppHeaderBand39: TppHeaderBand;
    ppLabel796: TppLabel;
    ppLabel800: TppLabel;
    ppLabel801: TppLabel;
    ppLabel802: TppLabel;
    ppLabel803: TppLabel;
    ppLabel804: TppLabel;
    ppSystemVariable80: TppSystemVariable;
    ppSystemVariable81: TppSystemVariable;
    ppSystemVariable82: TppSystemVariable;
    ppLabel805: TppLabel;
    ppLabel806: TppLabel;
    ppLabel807: TppLabel;
    ppLabel30: TppLabel;
    ppLblCodMod1: TppLabel;
    ppLabel52: TppLabel;
    pplblNomGen1: TppLabel;
    ppLabel60: TppLabel;
    pplblUse1: TppLabel;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
    ppLabel67: TppLabel;
    ppLabel31: TppLabel;
    ppLabel45: TppLabel;
    pplblUpro1: TppLabel;
    ppDetailBand42: TppDetailBand;
    ppDBText326: TppDBText;
    ppDBText327: TppDBText;
    ppDBText328: TppDBText;
    ppDBText329: TppDBText;
    ppShape17: TppShape;
    ppShape1: TppShape;
    ppFooterBand34: TppFooterBand;
    ppGroup48: TppGroup;
    ppGroupHeaderBand48: TppGroupHeaderBand;
    ppShape2: TppShape;
    ppShape13: TppShape;
    ppShape12: TppShape;
    ppDBText322: TppDBText;
    ppDBText323: TppDBText;
    ppDBText325: TppDBText;
    ppLabel789: TppLabel;
    ppLabel790: TppLabel;
    ppLabel791: TppLabel;
    ppLabel792: TppLabel;
    ppLabel793: TppLabel;
    ppLabel794: TppLabel;
    ppLabel795: TppLabel;
    ppLabel797: TppLabel;
    ppLabel798: TppLabel;
    ppGroupFooterBand48: TppGroupFooterBand;
    ppLine6: TppLine;
    ppREstCta: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppSystemVariable2: TppSystemVariable;
    ppLine4: TppLine;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLblTitulo: TppLabel;
    ppLabel21: TppLabel;
    ppLblCodMod: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    pplblTipCre: TppLabel;
    pplblNomGen: TppLabel;
    pplblNumPre: TppLabel;
    ppLabel25: TppLabel;
    pplblFecPre: TppLabel;
    ppLabel26: TppLabel;
    pplblUse: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel41: TppLabel;
    ppLine5: TppLine;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLblOriOto: TppLabel;
    ppLabel58: TppLabel;
    ppLabel2: TppLabel;
    ppLabel20: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText7: TppDBText;
    ppDBText9: TppDBText;
    ppDBText6: TppDBText;
    ppDBText8: TppDBText;
    ppDBText16: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine1: TppLine;
    srptEstadis: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppLabel61: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppDBText25: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppSummaryBand3: TppSummaryBand;
    ppLine13: TppLine;
    ppLabel1: TppLabel;
    ppDBPAGOS: TppDBCalc;
    ppLine2: TppLine;
    ppDBDEVOL: TppDBCalc;
    ppLabel29: TppLabel;
    ppVariable1: TppVariable;
    ppDBEstCta: TppDBPipeline;
    ppdbpEstadis: TppBDEPipeline;
    procedure BitSalirClick(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
    procedure ppVariable1Calc(Sender: TObject; var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fDetReg: TfDetReg;

implementation

uses CAJDM1, CAJ201b;



{$R *.dfm}

procedure TfDetReg.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfDetReg.BitPrintClick(Sender: TObject);
var xAsoId,xCredId,xfVenc,xfCalc,xSQL :String;
    xSalAnt,xSalVen:Currency;
begin
 If dtgDetReg.DataSource.DataSet.RecordCount = 0 Then   Exit;
  DM1.xSgr:='REP';
  xAsoId:=DM1.cdsCuotas.FieldByName('ASOID').AsString;
  xCredId:=DM1.cdsCuotas.FieldByName('CREDID').AsString;
  ppLblCodMod.Caption:=DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
  pplblTipCre.Caption:=Trim(DM1.cdsSolicitud.FieldByName('TIPCREID').AsString)+'-'+DM1.RecuperaDatos('CRE110','TIPCREID',DM1.cdsSolicitud.FieldByName('TIPCREID').AsString,'TIPCREDES');
  pplblNomGen.Caption:=DM1.cdsAso.FieldByName('ASOAPENOM').AsString;
  pplblNumPre.Caption:=Copy(DM1.cdsSolicitud.FieldByName('CREDID').AsString,11,5);
  pplblUse.Caption:= Trim(fCronoPag.EdtDesUse.Text);
  pplblFecPre.Caption:=DM1.cdsSolicitud.FieldByName('CREFOTORG').AsString;
  ppLblOriOto.Caption :=Copy(DM1.cdsSolicitud.FieldByName('CREDID').AsString,1,2)+' -  '+DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(Copy(DM1.cdsSolicitud.FieldByName('CREDID').AsString,1,2))),'APO110','OFDESNOM');
  ppLblTitulo.Caption:='DETALLE DE PAGOS N°: '+pplblNumPre.Caption+'-'+Copy(pplblFecPre.Caption,7,4)+'  al: '+DateToStr(DM1.FechaSys);

  // modificado por irc
  xSQL:='SELECT CREFPAG, FORPAGABR, CREDOCPAG, CCBCOID, BANCONOM, SUM(CREMTOCOB) CREMTOCOB, COUNT(*) REGISTROS '
      + '  FROM (SELECT A.CRECUOTA, A.CREFPAG CREFPAG,A.FORPAGABR FORPAGABR,A.CREDOCPAG CREDOCPAG, A.CCBCOID CCBCOID,'
      + '               C.BANCONOM BANCONOM, 1 REGISTROS, SUM(NVL(A.CREMTOCOB,0)) CREMTOCOB'
      + '          FROM CRE310 A,CRE302 B, TGE105 C '
      + '         WHERE A.ASOID    = '+QuotedStr(xAsoId)
      + '           AND A.CREDID   = '+QuotedStr(xCredId)
      + '           AND A.CREESTID NOT IN (''13'', ''04'',''99'') '
      + '           AND A.ASOID    = B.ASOID '
      + '           AND A.CREDID   = B.CREDID '
      + '           AND A.CRECUOTA = B.CRECUOTA '
      + '           AND A.BANCOID  = C.BANCOID(+)'
      + '         GROUP BY A.CRECUOTA, A.CREFPAG,A.FORPAGABR,A.CREDOCPAG, A.CCBCOID,C.BANCONOM'
      + '       )'
      + ' GROUP BY CREFPAG, FORPAGABR, CREDOCPAG, CCBCOID, BANCONOM'
      + ' HAVING COUNT(*) > 1 '
      + ' ORDER BY CREFPAG DESC';
  
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQL);
   DM1.cdsQry2.Open;
   ppREstCta.Print;
   ppREstCta.Cancel;
end;

procedure TfDetReg.ppVariable1Calc(Sender: TObject; var Value: Variant);
begin
 Value := ppDBPAGOS.Value - ppDBDEVOL.Value;
end;

// Fin: HPP_200904_CAJ realizado por JDCRUZ

end.

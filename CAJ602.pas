unit CAJ602;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, fcButton, fcImgBtn,
  fcShapeBtn, Buttons, ppCtrls, ppBands, ppVar, ppPrnabl, ppClass, ppCache,
  ppProd, ppReport, ppDB, ppComm, ppRelatv, ppDBPipe, ppParameter;

type
  TfEstOrigen = class(TForm)
    dbgMovInd: TwwDBGrid;
    lblOrigen: TLabel;
    z2bbtnSalir: TfcShapeBtn;
    BitPrint: TBitBtn;
    dbPorCajero: TppDBPipeline;
    rpPorCajero: TppReport;
    ppHeaderBand9: TppHeaderBand;
    ppLabel108: TppLabel;
    ppLabel109: TppLabel;
    Titulos01: TppLabel;
    ppLabel159: TppLabel;
    ppLabel160: TppLabel;
    ppLabel161: TppLabel;
    ppSystemVariable25: TppSystemVariable;
    ppSystemVariable26: TppSystemVariable;
    ppSystemVariable27: TppSystemVariable;
    ppLabel162: TppLabel;
    ppLabel163: TppLabel;
    ppLabel164: TppLabel;
    Titulos02: TppLabel;
    ppDetailBand9: TppDetailBand;
    ppDBText58: TppDBText;
    ppDBText59: TppDBText;
    ppDBText60: TppDBText;
    ppDBText61: TppDBText;
    ppDBText62: TppDBText;
    ppDBText63: TppDBText;
    ppDBText64: TppDBText;
    ppFooterBand9: TppFooterBand;
    ppSummaryBand9: TppSummaryBand;


    ppLabel166: TppLabel;

    ppDBCalc21: TppDBCalc;
    ppDBCalc50: TppDBCalc;
    ppDBCalc51: TppDBCalc;
    ppDBCalc52: TppDBCalc;
    ppDBCalc53: TppDBCalc;
    ppDBCalc54: TppDBCalc;
//Inicial HPP_201103_CAJ
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppShape2: TppShape;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
//Final HPP_201103_CAJ
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fEstOrigen: TfEstOrigen;

implementation

uses CAJDM1, DB, CAJ601;

{$R *.dfm}

procedure TfEstOrigen.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;


procedure TfEstOrigen.FormActivate(Sender: TObject);
var xAsoCuo,xAsoApo,xRegTot:Int64;
    xCremtocob,xTransmto,xTotal:Currency;
//Inicial HPP_201103_CAJ
//Se adicona la creacion de dos variables para los pagos por Dev. al FSC
    xAsoFSC:Int64;
    xImp_cob_deu:Currency;
//Final HPP_201103_CAJ
begin
   xAsoCuo:=0;xAsoApo:=0;xRegTot:=0; xCremtocob:=0;xTransmto:=0;xTotal:=0;
   //Inicial HPP_201103_CAJ 
   //Incializa variable nuevas
   xImp_cob_deu:=0;xAsoFSC:=0;
   //Final HPP_201103_CAJ
    DM1.cdsCtasBco.First;
    While Not DM1.cdsCtasBco.Eof Do
    Begin
       //Inicial HPP_201103_CAJ 
       //Llena variable nueva
         xAsoFSC      :=xAsoFSC + DM1.cdsCtasBco.fieldByName('ASOFSC').AsInteger;
         xImp_cob_deu := xImp_cob_deu + DM1.cdsCtasBco.fieldByName('IMP_COB_DEU').AsCurrency;
       //Final HPP_201103_CAJ
       xAsoCuo:=xAsoCuo + DM1.cdsCtasBco.fieldByName('ASOCUO').AsInteger;
       xAsoApo:=xAsoApo + DM1.cdsCtasBco.fieldByName('ASOAPO').AsInteger;
       xRegTot:=xRegTot + DM1.cdsCtasBco.fieldByName('REGTOT').AsInteger;
       xCremtocob:=xCremtocob + DM1.cdsCtasBco.fieldByName('CREMTOCOB').AsCurrency;
       xTransmto:=xTransmto + DM1.cdsCtasBco.fieldByName('TRANSMTO').AsCurrency;
       xTotal:=xTotal + DM1.cdsCtasBco.fieldByName('TOTAL').AsCurrency;;

       DM1.cdsCtasBco.Next;
    End;

    //Inicial HPP_201103_CAJ
    //Actualiza foot de las campos nuevos de pagos de DEV. al FSC
      dbgMovInd.ColumnByName('ASOFSC').FooterValue := FormatFloat('###,##0',xAsoFSC);
      dbgMovInd.ColumnByName('IMP_COB_DEU').FooterValue :=FormatFloat('###,###.#0',xImp_cob_deu);
    //Final HPP_201103_CAJ

    dbgMovInd.ColumnByName('ASOCUO').FooterValue := FormatFloat('###,##0',xAsoCuo);
    dbgMovInd.ColumnByName('CREMTOCOB').FooterValue :=FormatFloat('###,###.#0',xCremtocob);

    dbgMovInd.ColumnByName('ASOAPO').FooterValue :=FormatFloat('###,##0',xAsoApo);
    dbgMovInd.ColumnByName('TRANSMTO').FooterValue :=FormatFloat('###,###.#0',xTransmto);

    dbgMovInd.ColumnByName('REGTOT').FooterValue :=FormatFloat('###,##0',xRegTot);
    dbgMovInd.ColumnByName('TOTAL').FooterValue :=FormatFloat('###,###.#0',xTotal);

end;


procedure TfEstOrigen.BitPrintClick(Sender: TObject);
begin
   Titulos01.Caption:='RESUMEN DE COBRANZA EFECTUADA EN EFECTIVO - '+Trim(lblOrigen.Caption);
   Titulos02.Caption:='DEL '+DateToStr(fEstaDisticas.DtpFecIni.Date)+' AL '+DateToStr(fEstaDisticas.DtpFecFin.Date)+' POR CAJERO';
   rpPorCajero.Print;
   rpPorCajero.Cancel;
end;

end.

unit CAJ401e;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401e.pas
// Formulario              : fDesEnEspera
// Fecha de Creación       :
// Autor                   : Hugo Noriega
// Objetivo                : Egresos de caja
////////////////////////////////////////////////////////////////////////
// Actualizaciones      :
// HPC_201904_CAJ    : Añadir Auditoria de Creditos


interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons,
// Inicio: HPP_201003_CAJ por JCARBONEL
  DB;
// Fin: HPP_201003_CAJ 

type
  TfDesEnEspera = class(TForm)
    dbgDesEsp: TwwDBGrid;
    BitSalir: TBitBtn;
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
// Inicio: HPP_201003_CAJ por JCARBONEL
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
// Fin: HPP_201003_CAJ
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fDesEnEspera: TfDesEnEspera;

implementation

// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
uses CAJDM1, CAJ401;
// Fin   HPC_201904_CAJ    : Añadir Auditoria de Creditos

{$R *.dfm}

procedure TfDesEnEspera.BitSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfDesEnEspera.FormActivate(Sender: TObject);
var xNumOfi:Integer;
    xMonOfi:Currency;
begin
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   xNumOfi := 0; xMonOfi := 0;
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
   If DM1.cdsQry5.RecordCount > 0 Then
   Begin
      xNumOfi := 0;  xMonOfi := 0;
      DM1.cdsQry5.First;
      While Not DM1.cdsQry5.Eof Do
      Begin
         xNumOfi := xNumOfi + 1;
         xMonOfi := xMonOfi + DM1.cdsQry5.FieldByName('MONTOSOL').AsCurrency;
         DM1.cdsQry5.Next
      End;
   End;
   dbgDesEsp.ColumnByName('ASOAPENOM').FooterValue :='Número De Créditos : '+DM1.StrSpace(FormatFloat('###,##0',xNumOfi),10);
   dbgDesEsp.ColumnByName('MONTOSOL').FooterValue :=FormatFloat('###,##0.#0',xMonOfi);
end;

// Inicio: HPP_201003_CAJ por JCARBONEL
procedure TfDesEnEspera.FormCreate(Sender: TObject);
var
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   xSQL, xTipAso : String;
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
begin
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos

   If fDesEfe.rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If fDesEfe.rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If fDesEfe.rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';

   xSQL := 'SELECT ASOCODMOD,ASOAPENOM,ASODNI,MONTOSOL,DOCUMENTO,CREFOTORG,CREDID '
          +'FROM DESEFE A '
          +'WHERE ASOTIPID  = ' + QuotedStr(xTipAso) + ' and CREFOTORG=' + QuotedStr(DateToStr(DM1.FechaSys))
          +' AND CODOFI=' + QuotedStr(DM1.xOfiDes)
          +' AND DOCUMENTO IS NULL AND ANULADO=''N'' '
        + '  AND EXISTS ( SELECT B.ASOID FROM CRE301 B WHERE A.ASOID=B.ASOID AND A.CREDID=B.CREDID AND NVL(AUD_ESTADO,''P'')=''P''  )';
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos

   DM1.cdsQry5.Close;
   DM1.cdsQry5.DataRequest(xSQL);
   DM1.cdsQry5.Open;
   TNumericField(DM1.cdsQry5.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';
end;

procedure TfDesEnEspera.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   DM1.cdsQry5.Close;
   Action := caFree;
// Fin: HPP_201003_CAJ 
end;

end.

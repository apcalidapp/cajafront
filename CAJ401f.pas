////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401f;
// Formulario              : FRedondeo 
// Fecha de Creación       :
// Autor                   : EQUIPO DE SISTEMAS
// Objetivo                : MUESTRA LOS REDONDEOS
// Actualizaciones
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


unit CAJ401f;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, DB;

type
  TFRedondeo = class(TForm)
    dbgRedondeo: TwwDBGrid;
    BitSalir: TBitBtn;
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    PROCEDURE MuestraSuma;
  public
    { Public declarations }
  end;

var
  FRedondeo: TFRedondeo;

implementation

uses CAJDM1;

{$R *.dfm}

procedure TFRedondeo.BitSalirClick(Sender: TObject);
begin
  Close;
end;


procedure TFRedondeo.FormActivate(Sender: TObject);
begin
   dbgRedondeo.DataSource:=DM1.dsRound;
   dbgRedondeo.Selected.Clear;
   dbgRedondeo.Selected.Add('TIPO'#9'4'#9'I/E');
   dbgRedondeo.Selected.Add('ORIGEN'#9'13'#9'Origen');
   dbgRedondeo.Selected.Add('NROOPE'#9'14'#9'Número');
   dbgRedondeo.Selected.Add('FOPERAC'#9'10'#9'Fecha');
   dbgRedondeo.Selected.Add('REC_TOTAL'#9'11'#9'Monto~Total~Original');
   dbgRedondeo.Selected.Add('REC_REDONDEO'#9'11'#9'Monto~Redondeado');
   dbgRedondeo.Selected.Add('REC_DESCUENTO'#9'9'#9'Redondeo');
   dbgRedondeo.ApplySelected;

   TNumericField(DM1.cdsRound.FieldByName('REC_TOTAL')).DisplayFormat     := '###,###,##0.00';
   TNumericField(DM1.cdsRound.FieldByName('REC_REDONDEO')).DisplayFormat  := '###,###,##0.00';
   TNumericField(DM1.cdsRound.FieldByName('REC_DESCUENTO')).DisplayFormat := '###,###,##0.00';

   MuestraSuma;
end;


PROCEDURE TFRedondeo.MuestraSuma;
VAR
   xTotal: Currency;
   xTotalT: Currency;
   xTotalR: Currency;
BEGIN
   xTotal := 0;
   xTotalT:= 0;
   xTotalR:= 0;
   DM1.cdsRound.First;
   WHILE NOT DM1.cdsRound.Eof DO
   BEGIN
      xTotal := xTotal   + DM1.cdsRound.FieldByName('REC_DESCUENTO').AsFloat;
      xTotalT := xTotalT + DM1.cdsRound.FieldByName('REC_TOTAL').AsFloat;
      xTotalR := xTotalR + DM1.cdsRound.FieldByName('REC_REDONDEO').AsFloat;
      DM1.cdsRound.Next;
   END;
   dbgRedondeo.ColumnByName('NROOPE').FooterValue := 'Registros:  '+FloatToStrF(DM1.cdsRound.RECORDCOUNT, ffNumber, 5, 0);
   dbgRedondeo.ColumnByName('REC_DESCUENTO').FooterValue := FloatToStrF(xTotal,  ffNumber, 20, 2);
END;



procedure TFRedondeo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   dbgRedondeo.DataSource:=nil;
end;

end.

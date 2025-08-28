unit CAJ100;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, ValEdit;

type
  TfDatReniec = class(TForm)
    pnlDatos: TPanel;
    ListaDatos: TValueListEditor;
    Shape2: TShape;
    Shape1: TShape;
    imgFirma: TImage;
    imgFoto: TImage;
    BitSalir: TBitBtn;
    procedure BitSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fDatReniec: TfDatReniec;

implementation

{$R *.dfm}

procedure TfDatReniec.BitSalirClick(Sender: TObject);
begin
   Close;
end;

end.

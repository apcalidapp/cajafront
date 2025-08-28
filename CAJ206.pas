unit CAJ206;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ206.pas
// Formulario              : FCambioAgendados
// Fecha de Creación       : 12/10/2022
// Autor                   : Hugo Noriega
// Objetivo                : Cambios de agendamiento
////////////////////////////////////////////////////////////////////////

// Actualizaciones :
// HPC_202202_CAJ  :  Cambios de agendamiento

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, DB, Wwdatsrc,
  DBClient, wwclient;

type
  TFCambioAgendados = class(TForm)
    dbgDatos: TwwDBGrid;
    BitSalir: TBitBtn;
    cdsAgendados: TwwClientDataSet;
    dsAgendados: TwwDataSource;
    btnLiberar: TBitBtn;
    Label1: TLabel;
    procedure BitSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnLiberarClick(Sender: TObject);
    procedure dbgDatosDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure MostrarDatos;
  end;

var
  FCambioAgendados: TFCambioAgendados;

implementation

uses CAJDM1;


{$R *.dfm}

procedure TFCambioAgendados.MostrarDatos;
var
  xSQL : String;
begin
  xSQL:='SELECT D.ASODNI, D.ASOAPENOMDNI, '
       +       'A.NUMPLAN, A.FECPLAN, A.ESTPLAN, A.CODBOV, '
       +       'B.ASOID, B.CREDID, B.CODCOMDEUDET, B.MONDEU, B.PAGADO, B.FECHACITA, B.HORACITA, '
       +       'X.FECHACITA FECHACITA_CRE, X.HORACITA HORACITA_CRE, E.DESBOV, ''S'' MARCA '
       +'  FROM DB2ADMIN.CAJ_PLAN_COM_DEU_CAB A, '
       +'     DB2ADMIN.CAJ_PLAN_COM_DEU_DET B, '
       +'  (    '
       +'     SELECT A.ASOAPENOM, A.CODCOMDEU, A.CODLEADDET, B.CODCOMDEUDET, A.ASOID, B.CREDID, B.CODENT, B.FECHACITA,  '
       +'     B.HORACITA, B.FECREG, NVL(B.SALDOUSU, B.SALDO) MONCOMDEU, NROCREENT, B.CODENTREC,   '
       +'     B.ZIPIDCITA, B.LUGARCITA,  A.CODESTDEU, B.FLAGCOMPRA, B.TASAENTIDAD, B.TASADERRAMA  '
       +'     FROM DB2ADMIN.SIO_COMPRA_DEUDA_CAB A, DB2ADMIN.SIO_COMPRA_DEUDA_DET B    '
       +'     WHERE A.CODCOMDEU = B.CODCOMDEU AND B.CODEST = 1 AND B.FLAGCOMPRA=''S'' '
       +'     AND B.CREDID IS NOT NULL   '
       +'   ) X,       '
       +  '     DB2ADMIN.APO201 D, '
       +  '     DB2ADMIN.CAJ_BOVEDA_MAE E '
       +' WHERE ESTPLAN IN (''I'',''E'') '
       +  '   AND A.NUMPLAN = B.NUMPLAN AND B.FECHACITA IS NOT NULL '
       +  '   AND B.FECHACITA <> X.FECHACITA '
       +  '   AND B.CODCOMDEUDET=X.CODCOMDEUDET '
       +  '   AND B.ASOID=D.ASOID '
       +  '   AND A.CODBOV=E.CODBOV '
       +' ORDER BY A.NUMPLAN';
  cdsAgendados.Close;
  cdsAgendados.DataRequest(xSQL);
  cdsAgendados.Open;

  dbgDatos.Selected.Clear;
  dbgDatos.Selected.Add('MARCA' + #9 + '04' + #9 + '( x )');
  dbgDatos.Selected.Add('NUMPLAN'   + #9 + '07' + #9 + 'Número'#9'F'#9'Planilla');
  dbgDatos.Selected.Add('FECPLAN'   + #9 + '10' + #9 + 'Fecha'#9'F'#9'Planilla');
  dbgDatos.Selected.Add('DESBOV'    + #9 + '16' + #9 + 'Bóveda'#9'F'#9'Planilla');
  dbgDatos.Selected.Add('ASODNI'    + #9 + '09' + #9 + 'D.N.I.'#9'F'#9'Docente');
  dbgDatos.Selected.Add('ASOAPENOMDNI'    + #9 + '35' + #9 + 'Apellidos y Nombres'#9'F'#9'Docente');

  dbgDatos.Selected.Add('FECHACITA'     + #9 + '10' + #9 + 'Fecha Cita'#9'F'#9'Agendamiento');
  dbgDatos.Selected.Add('HORACITA'      + #9 + '06' + #9 + 'Hora'#9'F'#9'Agendamiento');
  dbgDatos.Selected.Add('FECHACITA_CRE' + #9 + '10' + #9 + 'Fecha Cita'#9'F'#9'Nuevo Agendamiento');
  dbgDatos.Selected.Add('HORACITA_CRE'  + #9 + '06' + #9 + 'Hora'#9'F'#9'Nuevo Agendamiento');
  if cdsAgendados.RecordCount>0 then
     dbgDatos.SetControlType('MARCA', fctCheckBox, 'S;N');
  dbgDatos.ApplySelected;

end;
procedure TFCambioAgendados.BitSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFCambioAgendados.FormActivate(Sender: TObject);
begin
   MostrarDatos;
end;

procedure TFCambioAgendados.btnLiberarClick(Sender: TObject);
var
  xSQL : String;
begin
  if cdsAgendados.RecordCount<=0 then
  begin
     ShowMessage('No existen créditos con cambios de fecha de agendamiento');
     Exit;
  end;

  If MessageDlg('¿ Está seguro de liberar los créditos de las planillas ?', mtconfirmation, [mbYes, MbNo], 0) = mrYes Then
  Begin
      While not cdsAgendados.Eof do
      begin
          if cdsAgendados.FieldbyName('MARCA').AsString='S' THEN
          begin
              xSQL:='DELETE DB2ADMIN.CAJ_PLAN_COM_DEU_DET '
                   +' WHERE NUMPLAN='+cdsAgendados.FieldByName('NUMPLAN').AsString
                   +  ' AND CODCOMDEUDET =' +QuotedStr(cdsAgendados.FieldByName('CODCOMDEUDET').AsString);
              DM1.DCOM1.AppServer.EjecutaSql(xSQL);
          end;
          cdsAgendados.Next;
      End;
      ShowMessage('Créditos liberados de las planillas');
      MostrarDatos;
  End;
end;

procedure TFCambioAgendados.dbgDatosDblClick(Sender: TObject);
begin
  if cdsAgendados.RecordCount<=0 then Exit;
  cdsAgendados.Edit;
  if cdsAgendados.FieldbyName('MARCA').AsString='S' THEN
     cdsAgendados.FieldbyName('MARCA').AsString:='N'
  else
     cdsAgendados.FieldbyName('MARCA').AsString :='S';
  cdsAgendados.Post;
end;

end.

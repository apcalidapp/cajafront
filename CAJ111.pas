unit CAJ111;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, ImgList, StdCtrls, Buttons, ExtCtrls,
  DBGrids, Mask, wwdblook, Wwdbdlg,DB,DBClient, ppEndUsr, ppDB, ppDBPipe,
  ppParameter, ppBands, ppClass, ppCtrls, ppVar, ppPrnabl, ppCache, ppComm,
  ppRelatv, ppProd, ppReport;

type
  TfManCon = class(TForm)
    Panel1: TPanel;
    Panel3: TPanel;
    BitBtn3: TBitBtn;
    BitBtn1: TBitBtn;
    ImageList1: TImageList;
    dbgPrincipal: TwwDBGrid;
    dbgPrincipalIBtnAdd: TwwIButton;
    DBGrid: TDBGrid;
    GroupBox1: TGroupBox;
    BitPrint: TBitBtn;
    edFiltroCpto: TEdit;
    Label1: TLabel;
    ppPrevio: TppReport;
    ppParameterList1: TppParameterList;
    ppDBConexion: TppDBPipeline;
    ppDesignerRun: TppDesigner;
    ppHeaderBand1: TppHeaderBand;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLblTitulo: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLblPeriodo: TppLabel;
    ppLabel3: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel44: TppLabel;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLine1: TppLine;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText10: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    procedure FormCreate(Sender: TObject);
    procedure dbgPrincipalIBtnAddClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbgPrincipalDblClick(Sender: TObject);
    procedure BitPrintClick(Sender: TObject);
    procedure edFiltroCptoChange(Sender: TObject);
    procedure dbgPrincipalCalcTitleImage(Sender: TObject; Field: TField;
      var TitleImageAttributes: TwwTitleImageAttributes);
    procedure dbgPrincipalTitleButtonClick(Sender: TObject;
      AFieldName: String);
  private
    procedure cargarGridPrincipal();
    procedure DoSorting(cdsName: TClientDataset; AFieldName: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fManCon: TfManCon;

implementation

uses CAJDM1, CAJ112;

{$R *.dfm}

(******************************************************************************)
procedure TfManCon.FormCreate(Sender: TObject);
begin
   dbgPrincipal.DataSource:=DM1.dsQry1;
   DBGrid.DataSource:=DM1.dsQry1;
   cargarGridPrincipal();
end;

(******************************************************************************)
procedure TfManCon.cargarGridPrincipal();
var
   xSQL:string;
begin
//IFiltro
   xSQL:='SELECT CAJ.CPTOID, CAJ.CPTODES, CAJ.CPTOABR, CAJ.CPTOIS, '
        +'       CAJ.IMPFIJO, nvl(CAJ.IMPORTE,0) IMPORTE,'
        +'       NVL(CAJ.ACTIVO, ''S'') ACTIVO, '
        +'       CAJ.TMONID, CPTO.CUENTAID, CPTO.CTADES '
        +'  FROM CAJA201 CAJ, '
        +'       (SELECT * '
        +'           FROM TGE202 '
        +'          WHERE CIAID = ''01'') CPTO '
        +' WHERE CAJ.CUENTAID = CPTO.CUENTAID(+) '
        +' ORDER BY CAJ.CPTOID, CAJ.CUENTAID ';

   Screen.Cursor:=crHourGlass;
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;

   dbgPrincipal.Selected.Clear;
   dbgPrincipal.Selected.Add('CPTOID'#9'10'#9'CONCEPTO');
   dbgPrincipal.Selected.Add('CPTODES'#9'35'#9'DESCRIPCION~DEL CONCEPTO');
   //dbgPrincipal.Selected.Add('CPTOABR'#9'15'#9'PROV');
   dbgPrincipal.Selected.Add('CPTOIS'#9'10'#9'INGRESO/~EGRESO');
   dbgPrincipal.Selected.Add('IMPFIJO'#9'10'#9'IMPORTE~FIJO');
   dbgPrincipal.Selected.Add('IMPORTE'#9'10'#9'IMPORTE');
   dbgPrincipal.Selected.Add('ACTIVO'#9'10'#9'ACTIVO');
   dbgPrincipal.Selected.Add('TMONID'#9'10'#9'MONEDA');
   dbgPrincipal.Selected.Add('CUENTAID'#9'10'#9'CUENTA~CONTABLE');
   dbgPrincipal.Selected.Add('CTADES'#9'35'#9'DESCRIPCION DE LA~CUENTA CONTABLE');
   dbgPrincipal.ApplySelected;
   TNumericField(DM1.cdsQry1.FieldByName('IMPORTE')).DisplayFormat := '###,###,##0.00';
   dbgPrincipal.RefreshDisplay;

   Screen.Cursor:=crDefault;
end;

(******************************************************************************)
procedure TfManCon.dbgPrincipalIBtnAddClick(Sender: TObject);
begin
  fManConAgr:=TfManConAgr.create(self);
  try
     fManConAgr.Caption:='Agregar un Concepto';
     fManConAgr.xTipo:='ADD';
     if fManConAgr.showmodal=mrOk then cargarGridPrincipal();
  finally
     fManConAgr.Free;
  end;
end;

(******************************************************************************)
procedure TfManCon.FormShow(Sender: TObject);
begin
end;

(******************************************************************************)
procedure TfManCon.BitBtn3Click(Sender: TObject);
begin
    Screen.Cursor:=crHourGlass;
    DM1.HojaExcel('Reporte', DBGrid.DataSource, DBGrid);
    Screen.Cursor:=crDefault;
end;

(******************************************************************************)
procedure TfManCon.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.cdsQry1.Filtered:=False;
   DM1.cdsQry1.Filter:='';
   Action:=caFree;
end;

(******************************************************************************)
procedure TfManCon.dbgPrincipalDblClick(Sender: TObject);
var
   bmk : TBookmark;
begin
   if DM1.cdsQry1.RecordCount >0 then
   begin
      fManConAgr:=TfManConAgr.create(self);
      try
         fManConAgr.Caption:='Actualizar el Concepto - ('
                      +DM1.cdsQry1.FieldByName('CPTOID').AsString+') '
                      +DM1.cdsQry1.FieldByName('CPTODES').AsString;
         fManConAgr.xTipo:= 'EDIT';
         if fManConAgr.showmodal=mrOk then
         begin
            bmk:=DM1.cdsQry1.GetBookmark;
            cargarGridPrincipal();
            DM1.cdsQry1.GotoBookmark(bmk);
            DM1.cdsQry1.FreeBookmark(bmk);
         end;
      finally
         fManConAgr.Free;
      end;
   end;
end;

(******************************************************************************)
procedure TfManCon.BitPrintClick(Sender: TObject);
begin
   if trim(edFiltroCpto.Text)<>'' then
      ppLblPeriodo.Caption:='Filtrado con : '+ trim(edFiltroCpto.Text);
   If DM1.cdsQry1.RecordCount > 0 Then
      Begin
        ppDBConexion.DataSource:=DM1.dsQry1;
        
        // para diseñar en tiempo de ejecucion
        // ppdesignerRun.Report := ppPrevio;
        // ppdesignerRun.Show;

        // para presentar
        ppPrevio.Print;
        ppPrevio.stop;
      End;
end;

(******************************************************************************)
procedure TfManCon.edFiltroCptoChange(Sender: TObject);
begin
   DM1.cdsQry1.Filtered:=False;
   DM1.cdsQry1.Filter:='CPTOID LIKE '+ QuotedStr(trim(edFiltroCpto.Text+'%'));
   DM1.cdsQry1.Filtered:=True;
end;

(******************************************************************************)
procedure TfManCon.dbgPrincipalCalcTitleImage(Sender: TObject;
  Field: TField; var TitleImageAttributes: TwwTitleImageAttributes);
begin
  with (Sender as TwwDBGrid) do
  if Field.FieldName=TClientDataset(Datasource.Dataset).indexfieldnames then
  begin
    TitleImageAttributes.ImageIndex := 0;
  end
  else if TClientDataset(Datasource.Dataset).indexname = 'w2wTempIndex' then
  begin
     TClientDataset(Datasource.Dataset).indexdefs.Update;
     if TClientDataset(Datasource.Dataset).indexdefs.Find('w2wTempIndex').Fields = Field.Fieldname then
       TitleImageAttributes.ImageIndex := 1;
  end;
end;

(******************************************************************************)
procedure TfManCon.dbgPrincipalTitleButtonClick(Sender: TObject;
  AFieldName: String);
begin
  DoSorting(TClientDataset((Sender as TwwDBGrid).Datasource.Dataset),AFieldName);
end;

(******************************************************************************)
procedure TfManCon.DoSorting(cdsName:TClientDataset; AFieldName: String);
const
  NONSORTABLE: Set of TFieldType=[ftBlob,ftMemo,ftOraBlob,ftOraCLob];
begin
  with cdsName do
  begin
    Try
    if IsEmpty or (FieldByName(AFieldName).DataType in NONSORTABLE) then
      Exit;

    if (IndexFieldNames=AFieldName) then
    begin
       IndexDefs.Update;
       if IndexDefs.IndexOf('w2wTempIndex')>-1  then
       begin
         DeleteIndex('w2wTempIndex');
         IndexDefs.Update;
       end;
       AddIndex('w2wTempIndex',AFieldName,[ixDescending,ixCaseInsensitive],'','',0);
       IndexName:='w2wTempIndex';
    end
    else
    begin
       IndexFieldNames := AFieldName;
    end;
    Except
    End;
  end;
end;

(******************************************************************************)
end.


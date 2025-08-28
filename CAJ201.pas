unit CAJ201;

// Inicio Uso Estándares: 01/08/2011
// Unidad               : CAJ201
// Formulario           : fIngCaja
// Fecha de Creación    : 01/01/2011
// Autor                : Hugo Noriega
// Objetivo             : Selecionar Asociado que desea pagar Cuotas o Aportes

// Actualizaciones      :
// HPC_201211_COB       : 03/12/2012  Validar que antes de hacer alguna transacción se haya registrado un Monto Asignado
// DPP_201210_CAJ       : Se realiza el pase a producción a partir del HPC_201210_CAJ
// HPC_201301_CAJ       : 07/01/2012 - Para nivel 3 no debe validar monto asignado
// SPP_201301_CAJ       : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// HPC_201302_CAJ       : 07/01/2012 - Solo para el nivel 1 debe validar los monto asignado
// SPP_201302_CAJ       : Se realiza el pase a producción a partir del HPC_201302_CAJ
// HPC_201702_CAJ       : Modificación al calcular los aportes pendientes
// HPC_201801_CAJ       : Permitir el cobro de cuotas futuras de los aportes de los Docentes Activos (DO) que deseen hacerlo.
// HPC_202504_CAJ       : Se retira la condición que obliga que exista un monto asignado mayor a 0.

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, fcButton, fcImgBtn, fcShapeBtn,
  StdCtrls, ExtCtrls, Buttons, Db;

type
  TfIngCaja = class(TForm)
    rdbDni: TRadioButton;
    rdbApeNom: TRadioButton;
    shpBuscar: TShape;
    EdtBusqueda: TEdit;
    BitBuscar: TfcShapeBtn;
    dbgAsociados: TwwDBGrid;
    z2bbtnSalir: TfcShapeBtn;
    BitAportes: TfcShapeBtn;
    BitCuotas: TBitBtn;
    //INICIO HPP_201103_CAJ
    //NUEVO BOTON PARA INGRESO DE PAGOS POR DEVOLUCION AL FSC 
    BitFSC: TBitBtn;
    //FINAL HPP_201103_CAJ
    procedure rdbDniClick(Sender: TObject);
    procedure rdbApeNomClick(Sender: TObject);
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure BitBuscarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgAsociadosDblClick(Sender: TObject);
    procedure BitCuotasClick(Sender: TObject);
    procedure BitAportesClick(Sender: TObject);
    //INICIO HPP_201103_CAJ
    //NUEVO BOTON PARA INGRESO DE PAGOS POR DEVOLUCION AL FSC 
    procedure BitFSCClick(Sender: TObject);
    //SE ADICONA LOS CLOSE, INDEXFILENAME DE LAS TABLAS ABIERTAS
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    //SE ADICIONA UNA BUSQUEDA ENN EL ROWCHANGE SI TIENE APLICACIONES DE FSC
    //SE ACTIVA EL BOTON
    procedure dbgAsociadosRowChanged(Sender: TObject);
    //FINAL HPP_201103_CAJ
  private
    { Private declarations }
    procedure LimpiaGrid;
    //INICIO HPP_201103_CAJ
    //PROCEDIMIENTO QUE VERIFICA SI EL ASOCIADO TIENE FSC PENDIENTE Y/O ACTIVO
      procedure VerificaSiTieneFSC();
    //FINAL HPP_201103_CAJ
  public
    { Public declarations }
  end;

var
  fIngCaja: TfIngCaja;

implementation

//INICIO HPP_201103_CAJ
//CAJF001 ES UN FORMULARIO QUE MUESTRA LAS CUENTAS AL FSC DEL ASOCIADO
uses CAJDM1, CAJ201a, CAJ301, 
     CAJF001;
//FINAL HPP_201103_CAJ
{$R *.dfm}

procedure TfIngCaja.rdbDniClick(Sender: TObject);
begin
   shpBuscar.Width:=216; EdtBusqueda.Width:=96; BitBuscar.Left:=270; EdtBusqueda.MaxLength:=8; EdtBusqueda.Text:=''; EdtBusqueda.SetFocus;
end;

procedure TfIngCaja.rdbApeNomClick(Sender: TObject);
begin
  shpBuscar.Width:=464; EdtBusqueda.Width:=349; BitBuscar.Left:=518; EdtBusqueda.MaxLength:=28; EdtBusqueda.Text:=''; EdtBusqueda.SetFocus;
end;

procedure TfIngCaja.z2bbtnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TfIngCaja.BitBuscarClick(Sender: TObject);
var xSQL,xWhere:String;
begin
   If rdbDni.Checked Then
      xWhere:='WHERE ASODNI='+QuotedStr(EdtBusqueda.Text);
   If rdbApeNom.Checked Then
      xWhere:='WHERE ASOAPENOMDNI LIKE '+QuotedStr(EdtBusqueda.Text+'%');

   xSQL:='SELECT * FROM APO201 '+xWhere;
   DM1.cdsAso.Close;
   DM1.cdsAso.DataRequest(xSQL);
   DM1.cdsAso.Open;

end;

procedure TfIngCaja.FormActivate(Sender: TObject);
begin
LimpiaGrid; shpBuscar.Width:=216; EdtBusqueda.Width:=96; BitBuscar.Left:=270; EdtBusqueda.MaxLength:=8; EdtBusqueda.Text:=''; EdtBusqueda.SetFocus;
end;

procedure TfIngCaja.LimpiaGrid;
var xSQL:String;
begin
   xSQL:='SELECT ASOCODMOD,ASOAPENOMDNI,ASODNI,ASOTIPID FROM APO201 WHERE ASOID=''!@#$%^&^**'' ';
   DM1.cdsAso.Close;
   DM1.cdsAso.DataRequest(xSQL);
   DM1.cdsAso.Open;


end;

procedure TfIngCaja.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

procedure TfIngCaja.dbgAsociadosDblClick(Sender: TObject);
var xSQL:String;
begin
   If dbgAsociados.DataSource.DataSet.RecordCount=0 Then Exit;
   xSQL:='SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO='+QuotedStr(DM1.wUsuario)+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys))+' AND OFDESID='+QuotedStr(DM1.xOfiDes);
   If DM1.CountReg(xSQL) > 0 Then
      Begin
          MessageDlg('NO SE PUEDE REALIZAR ESTA OPERACION, LA CAJA FUE CERRADA!!!', mtError, [mbOk], 0);
          Exit;
      End;
   BitCuotas.Enabled:=True;
   BitAportes.Enabled:=True;

   //INICIO HPC 2011-00_CAJ
    //VERIFICA SI EL ASOCIADO TIENE FSC PENDIENTE Y/O ACTIVO
     VerificaSiTieneFSC();
  //FINAL HPC 2011-00_CAJ

end;

procedure TfIngCaja.BitCuotasClick(Sender: TObject);
var xAsoId,xSQL:String;
begin
xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
// Inicio: HPP_201003_CAJ por JCARBONEL
// Informe 063-2009-DM-EPS - SAR-2009-0890 - DAD-JD-2009-0173
// VALIDAR FALLECIDOS
    If (DM1.isAsociadoFallecido('ASOID',xAsoId)) Then
    BEGIN
       showmessage('Asociado es Fallecido');
       exit;
    END;
// fin: HPP_201003_CAJ

If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId),'APO201','ASOTIPID')='DO' Then
   Begin
      If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId),'APO201','AUTDESAPO')='S' Then
      Else
         Begin
            MessageDlg('ASOCIADO NO TIENE AUTORIZACION DE DESCUENTO FIRMADA!!! ', mtWarning, [mbYes], 0);
         End;
   End;


If DM1.NivelUsuario(DM1.wUsuario)> 1 Then
Else
   Begin

     If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)+' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
         Begin
             MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
             Exit;
         End;   
    End;

   // Inicio: HPC_202504_CAJ
   // Inicio: SPP_201302_CAJ       : 11/02/2013 - Solo para el nivel 1 debe validar los monto asignado
   // If DM1.NivelUsuario(DM1.wUsuario)=1 Then
   // begin
   //  xSQL := 'SELECT USUARIO,FECTRANS,OFDESID FROM CAJA900 WHERE USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND  FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' AND OFDESID=' + QuotedStr(DM1.xOfiDes) + ' AND ANULADO IS NULL AND NVL(MONASIGN,0)>0';
   //  If DM1.CountReg(xSQL) = 0 Then
   //  Begin
   //     MessageDlg('DEBE INGRESAR EL MONTO ASIGNADO PARA REGISTRAR EN ESTA CAJA !!!! ', mtError, [mbOk], 0);
   //     Exit;
   //  End;
   // end;
   // Fin: SPP_201302_CAJ       : 11/02/2013 - Solo para el nivel 1 debe validar los monto asignado
   // Fin: HPC_202504_CAJ


 Try
    FOtorPre:= TFOtorPre.create(self);
    DM1.xSgr:='CUO';
    DM1.CrgDatos;
    DM1.xOfiDes := DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
    FOtorPre.edtOfDes.Text :=DM1.xOfiDes+' -  '+DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','OFDESNOM');
    FOtorPre.Showmodal;
  Finally
    //Inicio: HPP_201103_CAJ
    DM1.xMstRn:='';
    //Fin: HPP_201103_CAJ
    FOtorPre.Free;
  End;

end;

procedure TfIngCaja.BitAportesClick(Sender: TObject);
// Inicio HPC_201702_CAJ
// Modificación al calcular los aportes pendientes
var xAsoId,xSQL,xPerIni,xPerFin,xMesIni,xMesRes:String;
// Final HPC_201702_CAJ
begin
xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;
// Inicio: HPP_201003_CAJ por JCARBONEL
// Informe 063-2009-DM-EPS - SAR-2009-0890 - DAD-JD-2009-0173
// VALIDAR FALLECIDOS
    If (DM1.isAsociadoFallecido('ASOID',xAsoId)) Then
    BEGIN
       showmessage('Asociado es Fallecido');
       exit;
    END;
// fin: HPP_201003_CAJ

If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId),'APO201','ASOTIPID')='DO' Then
   Begin
      If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId),'APO201','AUTDESAPO')='S' Then
      Else
         Begin
            MessageDlg('ASOCIADO NO TIENE AUTORIZACION DE DESCUENTO FIRMADA!!! ', mtWarning, [mbYes], 0);
         End;
   End;


// Inicio: SPP_201302_CAJ       : 11/02/2013 - Solo para el nivel 1 debe validar los monto asignado
   If DM1.NivelUsuario(DM1.wUsuario)= 1 Then
   Begin
      If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)+' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
         Begin
             MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
             Exit;
         End;
   End;

   // Inicio: HPC_202504_CAJ
   // If DM1.NivelUsuario(DM1.wUsuario)=1 Then
   // begin
   //    xSQL := 'SELECT USUARIO,FECTRANS,OFDESID FROM CAJA900 WHERE USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND  FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' AND OFDESID=' + QuotedStr(DM1.xOfiDes) + ' AND ANULADO IS NULL AND NVL(MONASIGN,0)>0';
   //    If DM1.CountReg(xSQL) = 0 Then
   //    Begin
   //       MessageDlg('DEBE INGRESAR EL MONTO ASIGNADO PARA APERTURAR ESTA CAJA !!!! ', mtError, [mbOk], 0);
   //       Exit;
   //    End;
   // end;
   // Fin: HPC_202504_CAJ

// Fin: SPP_201302_CAJ       : 11/02/2013 - Solo para el nivel 1 debe validar los monto asignado

 Try
    fCobAport:= TfCobAport.create(self);
    DM1.xSgr:='APO';
    xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
    xPerFin:=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2);
    DM1.CrgDatos;
    DM1.xOfiDes:=DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
    fCobAport.edtOfDes.Text :=DM1.xOfiDes+' -  '+DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','OFDESNOM');
    If Trim(DM1.cdsAso.fieldbyname('ASOTIPID').AsString)='DO' Then
       Begin
          If Length(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString))=0 Then
             Begin
                MessageDlg('FECHA DE NOMBREAMIENTO ESTA VACIA O NO ES VALIDA!!!', mtError, [mbOk], 0);
                Exit;
             End
          Else
             Begin
                xPerIni:=Copy(Trim(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString),7,4);
             End;
       End;
    // Inicio HPC_201702_CAJ
    // Modificación al calcular los aportes pendientes
    xMesIni := '199701';
    xMesRes := Copy(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString, 7, 4) + Copy(DM1.cdsAso.fieldbyname('ASOFRESNOM').AsString, 4, 2);
    If xMesRes > xMesIni Then
      xMesIni := xMesRes;
    xSQL:='SELECT APOANO,APOMES,C.MESDESL,APOVALOR,TRANSMTO,APOVALOR-TRANSMTO PORPAGAR,CONSEL,ORDEN FROM (SELECT APOANO,APOMES,APOVALOR,NVL(TRANSMTO,0) TRANSMTO,CONSEL,ROWNUM ORDEN '+
          'FROM APO117 A, (SELECT ASOID,TRANSANO,TRANSMES,SUM(NVL(TRANSMTO,0)) TRANSMTO,CONSEL FROM APO301 WHERE ASOID='+QuotedStr(xAsoId)+' AND TRANSINTID=''APO'' GROUP BY ASOID,TRANSANO,TRANSMES,CONSEL ) B '+
          'WHERE A.APOANO=B.TRANSANO(+) AND A.APOMES=B.TRANSMES(+) ORDER BY APOANO,APOMES ) A,TGE181 C WHERE APOVALOR<>TRANSMTO '+
// Inicio HPC_201801_CAJ
// Permitir el cobro de cuotas futuras de los aportes de los Docentes Activos (DO) que deseen hacerlo.          
           //'AND APOANO||APOMES BETWEEN '+QuotedStr(xMesIni)+' AND TO_CHAR(SYSDATE, ''YYYYMM'')'+
          'AND APOANO||APOMES >= '+QuotedStr(xMesIni)+
// Fin HPC_201801_CAJ
          //'AND APOANO||APOMES BETWEEN '+QuotedStr(xPerIni)+' AND '+QuotedStr(xPerFin)+
          ' AND APOVALOR>TRANSMTO AND A.APOMES=C.MESIDR(+) ORDER BY APOANO,APOMES ';
    // Final HPC_201702_CAJ
    DM1.cdsAportes.Close;
    DM1.cdsAportes.DataRequest(xSQL);
    DM1.cdsAportes.Open;
    TNumericField(DM1.cdsAportes.fieldbyname('APOVALOR')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('TRANSMTO')).DisplayFormat:='###,##0.#0';
    TNumericField(DM1.cdsAportes.fieldbyname('PORPAGAR')).DisplayFormat:='###,##0.#0';
    If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then fCobAport.BitGrabar.Enabled:=False;
    If DM1.cdsAso.fieldbyname('ASOTIPID').AsString<>'DO' Then fCobAport.BitGrabar.Enabled:=False;
    If DM1.cdsAso.fieldbyname('ASOTIPID').AsString<>'DO' Then fCobAport.BitMasMeses.Enabled:=False;

    fCobAport.Showmodal;
  Finally
    //Inicio: HPP_201103_CAJ
     DM1.xMstRn:='';
    //Fin: HPP_201103_CAJ
    fCobAport.Free;

//INICIO HPP_201103_CAJ
//PROCEDIMIENTO QUE VERIFICA SI EL ASOCIADO TIENE FSC PENDIENTE Y/O ACTIVO
  End;

end;

procedure TfIngCaja.VerificaSiTieneFSC;
var xsql:string;
begin
      If Dm1.NivelUsuario(Dm1.wUsuario)<=2  Then
         XSQL:='SELECT ASOID,NUM_DEU FROM COB_FSC_DEUDA_FSC_CAB WHERE ASOID='''+DM1.cdsAso.FieldByName('ASOID').AsString+''' AND ID_EST_FSC NOT IN (''21'',''12'',''04'') '
      Else
         XSQL:='SELECT ASOID,NUM_DEU FROM COB_FSC_DEUDA_FSC_CAB WHERE ASOID='''+DM1.cdsAso.FieldByName('ASOID').AsString+''' AND ID_EST_FSC NOT IN (''12'',''04'') ';

      DM1.cdsQry6.Close;
      DM1.cdsQry6.DataRequest(XSQL);
      DM1.cdsQry6.Open;
      If DM1.cdsQry6.RecordCount>0 Then BitFSC.Enabled := True else BitFSC.Enabled:= False;
end;
//FINAL HPP_201103_CAJ


//INICIO HPP_201103_CAJ
//EVENTO DEL BOTON QUE MUESTRA LAS CUENTAS DEUDORAS AL FSC POR EL ASOCIADO
procedure TfIngCaja.BitFSCClick(Sender: TObject);
var xAsoId,xSQL:String;
begin

   If DM1.NivelUsuario(DM1.wUsuario)> 1 Then
   Else
   Begin
      If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(DM1.wUsuario)+' AND OFDESID='+QuotedStr(Trim(DM1.xOfiDes))+' AND FECTRANS='+QuotedStr(DateToStr(DM1.FechaSys)) ,'CAJ_CON_APE_CIE','FAPERTURA')))=0 Then
      Begin
         MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError,[mbOk],0);
         Exit;
      End;
   End;

   xAsoId   := DM1.cdsAso.FieldByName('ASOID').AsString;
   DM1.xSgr := 'FSC';
   Try
      DM1.xMstRn := 'Fsc';
      fDeuFSC:= TfDeuFSC.create(self);
      DM1.CrgDatos;
      DM1.xOfiDes:=DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','OFDESID');
      fDeuFSC.edtOfDes.Text :=DM1.xOfiDes+' -  '+DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','OFDESNOM');
      fDeuFSC.Showmodal;
   Finally
      DM1.xMstRn:='';
      fDeuFSC.Free;
   End;
End;
//FINAL HPP_201103_CAJ



//INICIO  HPP_201103_CAJ
//EVENTO DE CLOSE DEL FORMULARIO DONDE CIERRA LAS TABLAS UTILIZADAS
procedure TfIngCaja.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Dm1.cdsAso.Close;
 Dm1.cdsAso.IndexFieldNames:='';

 Dm1.cdsAportes.Close;
 Dm1.cdsAportes.IndexFieldNames:='';

 Dm1.cdsQry6.Close;
 Dm1.cdsQry6.IndexFieldNames:='';

 Dm1.cdsDetalle.Close;
 Dm1.cdsDetalle.IndexFieldNames:='';

 Dm1.cdsDFam.Close;
 Dm1.cdsDFam.IndexFieldNames:='';

 Dm1.cdsMGrupo.Close;
 Dm1.cdsMGrupo.IndexFieldNames:='';

 Dm1.cdsQry.Close;
 Dm1.cdsQry.IndexFieldNames:='';

 Dm1.cdsFormaPago.Close;
 Dm1.cdsFormaPago.IndexFieldNames:='';

 Dm1.cdsFormPago.Close;
 Dm1.cdsFormPago.IndexFieldNames:='';

 Dm1.cdsQry2.Close;
 Dm1.cdsQry2.IndexFieldNames:='';

end;
//FINAL  HPP_201103_CAJ

//INICIO  HPP_201103_CAJ
//EVENTO DELO ROWCHANGE DE GRID DE DATOS DEL ASOCIADO
procedure TfIngCaja.dbgAsociadosRowChanged(Sender: TObject);
begin
   //INICIO  HPP_201103_CAJ
    //VERIFICA SI EL ASOCIADO TIENE FSC PENDIENTE Y/O ACTIVO
     VerificaSiTieneFSC();
  //FINAL  HPP_201103_CAJ
end;
//FINAL  HPP_201103_CAJ


end.

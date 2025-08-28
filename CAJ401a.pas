////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401a.pas
// Formulario              : fPagEfe
// Fecha de Creación       : 01/01/2010
// Autor                   : SISTEMAS
// Objetivo                : Desembolso de Créditos
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
// HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201908_CAJ   : Casilla para Huella digital

unit CAJ401a;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, Mask, wwdbedit,SIPSvcUTIL,uLkJSON,
  ExtCtrls, ppBands, ppPrnabl, ppClass, ppCtrls, ppCache, ppProd, ppReport,
  ppComm, ppRelatv, ppDB, ppDBPipe;

type
  TfPagEfe = class(TForm)
    pnlDesEfe: TPanel;
    Panel1: TPanel;
    bFirma: TBevel;
    ImaFirma: TImage;
    bFoto: TBevel;
    ImagAso: TImage;
    gbDesembolso: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lblEstDesembolso: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbeCodMod: TwwDBEdit;
    dbeEstado: TwwDBEdit;
    dbeApeNom: TwwDBEdit;
    dbeDesembolso: TwwDBEdit;
    edtEstado: TEdit;
    wEdtDni: TwwDBEdit;
    dbeTelf1: TwwDBEdit;
    dbeTelf2: TwwDBEdit;
    mDirAso: TMemo;
    z2bbtnAcepta: TfcShapeBtn;
    z2bbtnSalir: TfcShapeBtn;
    z2bbtnImprime: TfcShapeBtn;
    ppdComEfe: TppDBPipeline;
    ppRepEfe: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppLabel3: TppLabel;
    ppLabel2: TppLabel;
    ppLabel4: TppLabel;
    ppLabel19: TppLabel;
    ppLbl01: TppLabel;
    ppLbl02: TppLabel;
    ppDBMonto01: TppLabel;
    ppDBMonto02: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppLDESC1A: TppLabel;
    ppLDESC2A: TppLabel;
    ppLabel13: TppLabel;
    ppLabel15: TppLabel;
    ppLabel18: TppLabel;
    pplDocumento: TppLabel;
    pplMontosol: TppLabel;
    pplCrefotorg: TppLabel;
    pplCredid: TppLabel;
    pplAsoapenom: TppLabel;
    pplAsodni: TppLabel;
    pplUsuario: TppLabel;
    pplNumLet: TppLabel;
    ppLDESC1B: TppLabel;
    ppLDESC2B: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel14: TppLabel;
    pplDocumento2: TppLabel;
    pplMontosol2: TppLabel;
    pplCrefotorg2: TppLabel;
    pplCredid2: TppLabel;
    pplAsoapenom2: TppLabel;
    pplAsodni2: TppLabel;
    pplUsuario2: TppLabel;
    pplNumLet2: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    lblCopia01: TppLabel;
    lblCopia02: TppLabel;
    ppFooterBand1: TppFooterBand;
    pplFecha: TppLabel;
    pplFecha2: TppLabel;
    //Inicio HPP_201108_CAJ
    lblNota1: TppLabel;
    lblNota2: TppLabel;
// Inicio HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    ppRepEfe_Laser: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel29: TppLabel;
    ppLbl01_L: TppLabel;
    ppLbl02_L: TppLabel;
    ppDBMonto01_L: TppLabel;
    ppDBMonto02_L: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppLDESC1A_L: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    pplDocumento_L: TppLabel;
    pplMontosol_L: TppLabel;
    pplCrefotorg_L: TppLabel;
    pplCredid_L: TppLabel;
    pplAsoapenom_L: TppLabel;
    pplAsodni_L: TppLabel;
    pplUsuario_L: TppLabel;
    pplNumLet_L: TppLabel;
    ppLDESC1B_L: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    pplDocumento2_L: TppLabel;
    pplMontosol2_L: TppLabel;
    pplCrefotorg2_L: TppLabel;
    pplCredid2_L: TppLabel;
    pplAsoapenom2_L: TppLabel;
    pplAsodni2_L: TppLabel;
    pplUsuario2_L: TppLabel;
    pplNumLet2_L: TppLabel;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
    ppLabel67: TppLabel;
    ppLabel68: TppLabel;
    ppLabel69: TppLabel;
    ppLabel70: TppLabel;
    ppLabel71: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppLabel76: TppLabel;
    ppLabel77: TppLabel;
    ppLabel78: TppLabel;
    lblCopia01_L: TppLabel;
    lblCopia02_L: TppLabel;
    lblNota1_L: TppLabel;
    lblNota2_L: TppLabel;
    ppFooterBand2: TppFooterBand;
    pplFecha_L: TppLabel;
    pplFecha2_L: TppLabel;
    ppSummaryBand1: TppSummaryBand;
// Fin HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    //Final HPP_201108_CAJ
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    pnlRedondeo: TPanel;
    Label9: TLabel;
    dbeDesembolsoRed: TwwDBEdit;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
// Inicio HPC_201908_CAJ   : Casilla para Huella digital
    ppShape1: TppShape;
    ppShape2: TppShape;
    ppShape3: TppShape;
    ppShape4: TppShape;
// Fin  HPC_201908_CAJ   : Casilla para Huella digital
    procedure z2bbtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure z2bbtnAceptaClick(Sender: TObject);
    procedure z2bbtnImprimeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ImagAsoDblClick(Sender: TObject);
    procedure ImaFirmaDblClick(Sender: TObject);
    procedure cargarImaganesDNI;
  private
    { Private declarations }
    procedure Caja321DE(xAsoId, xDni, xPeriodo, xDocDes :String ; xImporte:Currency );
    procedure Caja321DesEfe(xAsoId, xDni, xPeriodo, xDocDes :String ; xImporte:Currency );
    function  NroComp(xPeriodo:String):String;
// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    procedure CamposLaser;
// Fin  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
  public
    { Public declarations }
    Reg : TlkJSONobject;

  end;

var
  fPagEfe: TfPagEfe;        
implementation

uses CAJDM1, CAJ401, CAJ100;

{$R *.dfm}

procedure TfPagEfe.z2bbtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure  TfPagEfe.cargarImaganesDNI;
begin
//--Ir al servicio de consulta de Reniec en General--//
  IF DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'ACT_RENIEC_MAESTRO')='S' THEN
  Begin
    Try
       Reg :=DM1.ConsultaReniec(fDesEfe.xASODNI,'000442',DM1.wUsuario,false);
    Except
       On E: Exception do
       Begin
          MessageDlg('NO ES POSIBLE CONECTAR CON EL SERVICIO CONSULTA RENIEC!', mtError,[mbOk],0);
          Reg:= nil;
          Exit;
       End;
    End;
    try
      if ( Reg.Field['ERROR'].value <> null ) then
      begin
        MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
        Exit;
      end;
    except
      on E: Exception do
      begin
      end;
    end;

    if ( (Reg.Field['ICONO'].value = 0) and (Reg.Field['MENSAJE'].value <> null) ) then
    begin
      MessageDlg(Reg.Field['MENSAJE'].Value, mtError,[mbOk],0);
      Exit;
    end;
  end
  else
  begin
     Exit;
  End;
  ShowImageFromBase64(Reg.Field['FOTO'].Value, ImagAso);
  ShowImageFromBase64(Reg.Field['FIRMAJPG'].Value, ImaFirma);
end;

procedure TfPagEfe.FormActivate(Sender: TObject);
var xAsoId,xCreDid,xNroDev:String;
begin
//INICIO PRE_202201_HPC
   // Flg activa botón para reimprimir
   If DM1.xReimp = 'S' Then
   Begin
      z2bbtnImprime.Enabled    := True;
      z2bbtnAcepta.Enabled     := False;
      lblEstDesembolso.Caption := 'REIMPRIMIR';
      lblEstDesembolso.Font.Color := clRed;
      Exit;
   End;
//FIN PRE_202201_HPC
 //DM1.xMstRn:='Efe'; DM1.CargaDatosReniec(DM1.cdsHijo.FieldByName('ASODNI').AsString );
 cargarImaganesDNI;
If DM1.xSal='DP' then
 Begin
   xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
   xCreDid:=DM1.cdsHijo.FieldByName('CREDID').AsString;

   If DM1.cdsHijo.FieldByName('FLGDES').AsString='N' Then
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'ANULADO';
        lblEstDesembolso.Font.Color := clRed;
      End
   Else If DM1.cdsHijo.FieldByName('FLGDES').AsString='S' THEN
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'DESEMBOLSADO';
        lblEstDesembolso.Font.Color := $006CAD5F;
      End
   Else if Length(Trim(DM1.cdsHijo.FieldByName('FLGDES').AsString))=0 Then
      Begin
       z2bbtnImprime.Enabled := True;
       z2bbtnAcepta.Enabled     := False;
       lblEstDesembolso.Caption     := 'POR DESEMBOLSAR';
       lblEstDesembolso.Font.Color := clNavy;
      End
   Else if DM1.cdsHijo.FieldByName('FLGDES').AsString='E' Then
      Begin

       If StrToInt(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'DESEFE','CONIMP'))<=2 Then
          Begin
              z2bbtnImprime.Enabled := True;
              z2bbtnAcepta.Enabled     := False;
          End
       Else
          Begin
              z2bbtnImprime.Enabled := False;
              z2bbtnAcepta.Enabled     := True;
          End;

       lblEstDesembolso.Caption     := 'EN VERIFICACION';
       lblEstDesembolso.Font.Color := clTeal;
      End;

 End

Else If DM1.xSal='DD' then
  Begin
   xAsoId:=DM1.cdsProvin.FieldByName('ASOID').AsString;
   xNroDev:=DM1.cdsProvin.FieldByName('ASONUMDEV').AsString;
   If DM1.cdsProvin.FieldByName('FLGDES').AsString='N' Then
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'ANULADO';
        lblEstDesembolso.Font.Color := clRed;
      End
   Else If DM1.cdsProvin.FieldByName('FLGDES').AsString='S' THEN
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'DESEMBOLSADO';
        lblEstDesembolso.Font.Color := $006CAD5F;
      End
   Else if Length(Trim(DM1.cdsProvin.FieldByName('FLGDES').AsString))=0 Then
      Begin
       z2bbtnImprime.Enabled := True;
       z2bbtnAcepta.Enabled     := False;
       lblEstDesembolso.Caption     := 'POR DESEMBOLSAR';
       lblEstDesembolso.Font.Color := clNavy;
      End
   Else if DM1.cdsProvin.FieldByName('FLGDES').AsString='E' Then
      Begin
       If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_EFE','IMPCOM')))=0 Then
          Begin
              z2bbtnImprime.Enabled := True;
              z2bbtnAcepta.Enabled     := False;
          End
       Else
          Begin
              z2bbtnImprime.Enabled := False;
              z2bbtnAcepta.Enabled     := True;
          End;

       lblEstDesembolso.Caption     := 'EN VERIFICACION';
       lblEstDesembolso.Font.Color := clTeal;
      End;

  End
Else If DM1.xSal='DA' then
  Begin
   xAsoId:=DM1.cdsProf.FieldByName('ASOID').AsString;
   xNroDev:=DM1.cdsProf.FieldByName('ASONUMDEV').AsString;
   If DM1.cdsProf.FieldByName('FLGDES').AsString='N' Then
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'ANULADO';
        lblEstDesembolso.Font.Color := clRed;
      End
   Else If DM1.cdsProf.FieldByName('FLGDES').AsString='S' THEN
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'DESEMBOLSADO';
        lblEstDesembolso.Font.Color := $006CAD5F;
      End
   Else if Length(Trim(DM1.cdsProf.FieldByName('FLGDES').AsString))=0 Then
      Begin
       z2bbtnImprime.Enabled := True;
       z2bbtnAcepta.Enabled     := False;
       lblEstDesembolso.Caption     := 'POR DESEMBOLSAR';
       lblEstDesembolso.Font.Color := clNavy;
      End
   Else if DM1.cdsProf.FieldByName('FLGDES').AsString='E' Then
      Begin
       If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_APO_EFE','IMPCOM')))=0 Then
          Begin
              z2bbtnImprime.Enabled := True;
              z2bbtnAcepta.Enabled     := False;
          End
       Else
          Begin
              z2bbtnImprime.Enabled := False;
              z2bbtnAcepta.Enabled     := True;
          End;

       lblEstDesembolso.Caption     := 'EN VERIFICACION';
       lblEstDesembolso.Font.Color := clTeal;
      End;
//Inicio HPP_201108_CAJ
  End
Else If DM1.xSal='DF' then
  Begin
   xAsoId:=DM1.cdsPlantilla.FieldByName('ASOID').AsString;
   xNroDev:=DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString;
   If DM1.cdsPlantilla.FieldByName('FLGDES').AsString='N' Then
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'ANULADO';
        lblEstDesembolso.Font.Color := clRed;
      End
   Else If DM1.cdsPlantilla.FieldByName('FLGDES').AsString='S' THEN
      Begin
        z2bbtnImprime.Enabled := False;
        z2bbtnAcepta.Enabled    := False;
        lblEstDesembolso.Caption    := 'DESEMBOLSADO';
        lblEstDesembolso.Font.Color := $006CAD5F;
      End
   Else if Length(Trim(DM1.cdsPlantilla.FieldByName('FLGDES').AsString))=0 Then
      Begin
       z2bbtnImprime.Enabled := True;
       z2bbtnAcepta.Enabled     := False;
       lblEstDesembolso.Caption     := 'POR DESEMBOLSAR';
       lblEstDesembolso.Font.Color := clNavy;
      End
   Else if DM1.cdsPlantilla.FieldByName('FLGDES').AsString='E' Then
      Begin
       If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'COB_DEV_EXC_FSC','IMPCOM')))=0 Then
           Begin
               z2bbtnImprime.Enabled := True;
               z2bbtnAcepta.Enabled     := False;
           End
        Else
           Begin
               z2bbtnImprime.Enabled := False;
               z2bbtnAcepta.Enabled     := True;
           End;
        lblEstDesembolso.Caption     := 'EN VERIFICACION';
        lblEstDesembolso.Font.Color := clTeal;
       End;
//Final HPP_201108_CAJ
  End;


end;

procedure TfPagEfe.z2bbtnAceptaClick(Sender: TObject);
var xTipo,xAno,xNumero,xAsoId,xCreDid,xSQL:String;
     xNumero2,Boton:Integer;
begin
xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
xCreDid:=DM1.cdsHijo.FieldByName('CREDID').AsString;

If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;


If MessageDlg('¿ Esta Seguro De Confirmar El DESEMBOLSO ?',mtconfirmation,[mbYes,mbNo],0)=mrYes then
Else
   Begin
      Exit;
   End;


If DM1.xSal='DP' Then
  Begin
    If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'CRE301','AUD_ESTADO')='R' Then
       Begin
          MessageDlg('Este crédito fue RECHAZADO por CONTROL OPERATIVO!!!', mtError, [mbOk], 0);
          Exit;
       End;
 
    If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'CRE301','AUD_ESTADO')='A' Then
       Begin
          MessageDlg('Este crédito debe ser APROBADO por  CONTROL OPERATIVO!!!', mtError, [mbOk], 0);
          Exit;
       End;

    If Length(Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString))>0 Then
       Begin
            If Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
               Begin
                  MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
                  Exit;
               End;
       End;


      xSQL:='UPDATE DESEFE SET FLGDES=''S'',FECDES='+QuotedStr(DateToStr(DM1.FechaSys))+',HORDES='+QuotedStr(DM1.HoraSys)+' WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      xSQL:='UPDATE CRE301 SET FLGCAJA=''S'' WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      lblEstDesembolso.Caption    := 'DESEMBOLSADO';
      lblEstDesembolso.Font.Color := $006CAD5F;
      z2bbtnAcepta.Enabled:=False;
  End

Else If DM1.xSal='DD' Then
  Begin

     If Length(Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString))>0 Then
         Begin
            If Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
               Begin
                 MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
                 Exit;
               End;
         End;



      xSQL:='UPDATE DES_DEV_EFE SET FLGDES=''S'',FECDES='+QuotedStr(DateToStr(DM1.FechaSys))+',HORDES='+QuotedStr(DM1.HoraSys)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);

      xSQL:='UPDATE MDEVCAB SET FLGCAJA=''S'' WHERE ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      lblEstDesembolso.Caption    := 'DESEMBOLSADO';
      lblEstDesembolso.Font.Color := $006CAD5F;

      z2bbtnAcepta.Enabled:=False;
  End

Else If DM1.xSal='DA' Then
  Begin

  If Length(Trim(DM1.cdsProf.FieldByName('USUARIO').AsString))>0 Then
       Begin
            If Trim(DM1.cdsProf.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
               Begin
                  MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
                  Exit;
               End;
       End;

      xSQL:='UPDATE DES_DEV_APO_EFE SET FLGDES=''S'',FECDES='+QuotedStr(DateToStr(DM1.FechaSys))+',HORDES='+QuotedStr(DM1.HoraSys)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);

      xSQL:='UPDATE MDEVCAB SET FLGCAJA=''S'' WHERE ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      lblEstDesembolso.Caption    := 'DESEMBOLSADO';
      lblEstDesembolso.Font.Color := $006CAD5F;

      z2bbtnAcepta.Enabled:=False;
// Inicio  HPP_201108_CAJ
  End
Else If DM1.xSal='DF' Then
  Begin
  If Length(Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString))>0 Then
       Begin
            If Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
               Begin
                  MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
                  Exit;
               End;
       End;
      xSQL:='UPDATE COB_DEV_EXC_FSC SET FLGDES=''S'',FECDES='+QuotedStr(DateToStr(DM1.FechaSys))+',HORDES='+QuotedStr(DM1.HoraSys)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsPlantilla.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      lblEstDesembolso.Caption    := 'DESEMBOLSADO';
      lblEstDesembolso.Font.Color := $006CAD5F;
      z2bbtnAcepta.Enabled :=False;
// Final HPP_201108_CAJ
  End;
  Caja321DE(xAsoId, DM1.RecuperaDatos('APO201','ASOID',Trim(xAsoId),'ASODNI'), Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2), xNumero ,DM1.Valores(dbeDesembolso.Text) ) ;

end;

procedure TfPagEfe.z2bbtnImprimeClick(Sender: TObject);
var xTipo,xAno,xNumero,xAsoId,xCreDid,xNroDev,xSQL:String;
    xComImp,xNumero2,Boton:Integer;
    xTot:Real;
    xEstado, xTipAso:String;
begin
//INICIO PRE_202201_HPC
   // habilita la opción para reimprimir recibos
   If DM1.xReimp <> 'S' Then
   Begin
      If DM1.NivelUsuario(DM1.wUsuario)<> 1 Then
      Begin
         MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
         Exit;
      End;
   End;
   If (DM1.xReimp = 'S') And (DM1.NivelUsuario(DM1.wUsuario) <> 3) Then
   Begin
      MessageDlg('No esta autorizado para reimprimir un recibo.', mtConfirmation, [mbAbort], 0);
      Exit;
   End;

If DM1.xSal='DP' Then
   Begin
   xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
   xCreDid:=DM1.cdsHijo.FieldByName('CREDID').AsString;

   If DM1.xReimp <> 'S' Then
   Begin
      If Length(Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString))>0 Then
      Begin
         If Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
         Begin
            MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;

   xComImp:=0;
   If Length(Trim(DM1.cdsHijo.FieldByName('FLGDES').AsString))=0 Then
   Begin
//FIN PRE_202201_HPC
    if Trim(dbeEstado.Text)='CE' then xTipo:='B' else xTipo:='4';
       xAno:=Copy(DateToStr(DM1.FechaSys),7,4);
      DM1.cdsQry5.Close;
      DM1.cdsQry5.DataRequest('SELECT CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');
       DM1.cdsQry5.Open;

       if DM1.cdsQry5.RecordCount = 0 then
          begin
            DM1.cdsQry5.Insert;
            DM1.cdsQry5.FieldByName('CREAREA').AsString    := 'COB';
            DM1.cdsQry5.FieldByName('CORREANO').AsString   := xAno;
            DM1.cdsQry5.FieldByName('TIPO').AsString       := xTipo;
            DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := '000000';
            DM1.cdsQry5.ApplyUpdates(0);
          end;

       xNumero2:= DM1.cdsQry5.FieldByName('CRENUMCOMP').AsInteger+1;
       xNumero := Format( '%.6d',[xNumero2]);
       DM1.cdsQry5.Edit;
       DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := xNumero;
       DM1.cdsQry5.ApplyUpdates(0);

       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest('Select CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');


       DM1.cdsQry.Open;

       If Trim(xNumero)>Trim(DM1.cdsQry.fieldbyname('CRENUMCOMP').AsString) Then xNumero:='';
       DM1.cdsQry.Close;


       If Length(Trim(xNumero))=0 Then
           Begin
             DM1.cdsQry5.Close;
             Screen.Cursor:=crDefault;
             MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError,[mbOk],0);
             Exit;
            End;

       DM1.cdsQry5.Close;


    DM1.cdsHijo.Edit;
    DM1.cdsHijo.FieldByName('FLGDES').AsString := 'E';
    DM1.cdsHijo.FieldByName('CONIMP').AsInteger := 1;
    DM1.cdsHijo.FieldByName('IMPCOM').AsString := 'S';
    DM1.cdsHijo.FieldByName('DOCUMENTO').AsString := xNumero;
    DM1.cdsHijo.FieldByName('FECPAGO').AsDateTime := DM1.FechaSys;
    DM1.cdsHijo.FieldByName('HORPAGO').AsString   := DM1.HoraSys;
    DM1.cdsHijo.FieldByName('USUARIO').AsString   := DM1.wUsuario;
    DM1.cdsHijo.ApplyUpdates(0);

    xSQL:='UPDATE CRE301 SET FLGCAJA=''E'',FECHACAJA='+QuotedStr(DateToStr(DM1.FechaSys))+',CRENUMCOMP='+QuotedStr(xnumero)+',CAJAUSU='+QuotedStr(DM1.wUsuario)+',HORACAJA=SYSDATE WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid);
    DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End
  Else
    Begin
//INCIO PRE_202201_HPC
      // ejecuta solo si no es reimpresión
      If DM1.xReimp <> 'S' Then
      Begin
         xComImp:=StrToInt(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'DESEFE','CONIMP')) + 1;
         xSQL:='UPDATE DESEFE SET IMPCOM=''S'',CONIMP='+IntToStr(xComImp)+' WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid);
         DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      End;
//FIN PRE_202201_HPC
    End;

    xEstado := DM1.RecuperaDatos('APO107', 'ASOTIPID',trim(DM1.cdsHijo.FieldByName('ASOTIPID').AsString),'ASOTIPDES');
    pplDocumento.Caption  := 'Comprobante de Desembolso N°  '+trim(DM1.cdsHijo.FieldByName('DOCUMENTO').AsString);
    pplMontosol.Caption   := 'Recibi de la DERRAMA MAGISTERIAL la suma de S/   '+trim(FormatFloat('###,###,###.00',DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto01.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto02.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat));
    ppLDESC1A.Caption     := 'por el préstamo Nª';
    ppLDESC1b.Caption     := 'por el préstamo Nª';
    pplCredid.Caption     := trim(DM1.cdsHijo.FieldByName('CREDID').AsString);
    pplCrefotorg.Caption  := trim(DM1.cdsHijo.FieldByName('CREFOTORG').AsString);
    pplAsoapenom.Caption  := trim(DM1.cdsHijo.FieldByName('ASOAPENOM').AsString)+' ('+xEstado+')';
    pplAsodni.Caption     :=  trim(DM1.cdsHijo.FieldByName('ASODNI').AsString);
    pplUsuario.Caption    := DM1.CrgDescrip('USERID='+QuotedStr(DM1.cdsHijo.FieldByName('USUARIO').AsString),'USERTABLE','USERNOM');
    pplFecha.Caption      := 'Jesùs Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
    ppLbl01.Caption       := 'Fec.Trans : ' +DM1.cdsHijo.FieldByName('FECPAGO').AsString+' - '+DM1.cdsHijo.FieldByName('HORPAGO').AsString;
    xTot                  := Int(DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat);
    pplNumLet.Caption     := '('+trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)),DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat))+')';

    If xComImp=2 Then
       Begin
         z2bbtnImprime.Enabled:=False;
         z2bbtnAcepta.Enabled:=True;
       End;

    pplAsodni2.Caption:=pplAsodni.Caption;
    pplDocumento2.Caption  :=   pplDocumento.Caption;
    pplMontosol2.Caption   :=   pplMontosol.Caption ;
    pplCredid2.Caption     :=   pplCredid.Caption ;
    pplCrefotorg2.Caption  :=   pplCrefotorg.Caption;
    pplAsoapenom2.Caption  :=   pplAsoapenom.Caption;
    pplUsuario2.Caption    :=   pplUsuario.Caption;
    pplFecha2.Caption      :=   pplFecha.Caption;
    ppLbl02.Caption        :=   ppLbl01.Caption;
    pplNumLet2.Caption     :=   pplNumLet.Caption;

    If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'DESEFE','IMPCOM')))>0 Then
       Begin
          If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCreDid),'DESEFE','CONIMP')>'1' Then
             Begin
                 lblCopia01.Visible:=True; lblCopia02.Visible:=True;
             End
          Else
             Begin
                 lblCopia01.Visible:=False; lblCopia02.Visible:=False;
             End

       End;

// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    CamposLaser;

    ppdComEfe.DataSource:=DM1.dsHijo;

    If DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','TIPIMPCAJ')='M' Then
       Begin
          ppRepEfe.Print;
          ppRepEfe.Cancel;
       End
    Else
       Begin
          ppRepEfe_Laser.Print;
          ppRepEfe_Laser.Cancel;
       End;
// Fin   HPC_201901_CAJ   :  Recibo de Egresos en formato Laser

    //z2bbtnImprime.Enabled := False;
    fDesEfe.z2bbtnBuscar.Enabled := True;
    fDesEfe.z2bbtnAnula.Enabled := True;
    fDesEfe.z2bbtnSalir.Enabled := True;

    //MessageDlg(' Comprobante Generado Con Exito / Debe CONFIRMAR EL DESEMBOLSO !!!!! ', mtInformation,[mbOk],0);
    {
    If xComImp<2 Then
       Begin
          Boton := Application.MessageBox ('¿Se Imprimio Correctamante?',
                                    'Sistema de Caja',MB_YESNO+MB_ICONQUESTION);
          If Boton = ID_YES Then
             Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
             End;
       End
    Else
       Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
       End;
     }
end


Else If DM1.xSal='DD' Then  //Ok
Begin
  xAsoId:=DM1.cdsProvin.FieldByName('ASOID').AsString;
  xNroDev:=DM1.cdsProvin.FieldByName('ASONUMDEV').AsString;

  If DM1.xReimp <> 'S' Then
  Begin
     If Length(Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString))>0 Then
     Begin
        If Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
           Begin
              MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
              Exit;
           End;
     End;
  end;

  xComImp:=0;
  If Length(Trim(DM1.cdsProvin.FieldByName('FLGDES').AsString))=0 Then
    Begin

    if Trim(dbeEstado.Text)='CE' then xTipo:='B' else xTipo:='4';
       xAno:=Copy(DateToStr(DM1.FechaSys),7,4);
      DM1.cdsQry5.Close;
      DM1.cdsQry5.DataRequest('SELECT CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');
       DM1.cdsQry5.Open;

       if DM1.cdsQry5.RecordCount = 0 then
          begin
            DM1.cdsQry5.Insert;
            DM1.cdsQry5.FieldByName('CREAREA').AsString    := 'COB';
            DM1.cdsQry5.FieldByName('CORREANO').AsString   := xAno;
            DM1.cdsQry5.FieldByName('TIPO').AsString       := xTipo;
            DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := '000000';
            DM1.cdsQry5.ApplyUpdates(0);
          end;

       xNumero2:= DM1.cdsQry5.FieldByName('CRENUMCOMP').AsInteger+1;
       xNumero := Format( '%.6d',[xNumero2]);
       DM1.cdsQry5.Edit;
       DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := xNumero;
       DM1.cdsQry5.ApplyUpdates(0);

       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest('Select CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');


       DM1.cdsQry.Open;


       If Trim(xNumero)>Trim(DM1.cdsQry.fieldbyname('CRENUMCOMP').AsString) Then xNumero:='';
       DM1.cdsQry.Close;


       If Length(Trim(xNumero))=0 Then
           Begin
             DM1.cdsQry5.Close;
             Screen.Cursor:=crDefault;
             MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError,[mbOk],0);
             Exit;
            End;

       DM1.cdsQry5.Close;


    DM1.cdsProvin.Edit;
    DM1.cdsProvin.FieldByName('FLGDES').AsString := 'E';
    DM1.cdsProvin.FieldByName('CONIMP').AsInteger := DM1.cdsProvin.FieldByName('CONIMP').AsInteger + 1;
    DM1.cdsProvin.FieldByName('IMPCOM').AsString := 'S';
    DM1.cdsProvin.FieldByName('DOCUMENTO').AsString := xNumero;
    DM1.cdsProvin.FieldByName('FECPAGO').AsDateTime := DM1.FechaSys;
    DM1.cdsProvin.FieldByName('HORPAGO').AsString   := DM1.HoraSys;
    DM1.cdsProvin.FieldByName('USUARIO').AsString   := DM1.wUsuario;
    DM1.cdsProvin.ApplyUpdates(0);


      xSQL:='UPDATE DES_DEV_EFE SET IMPCOM=''S'',CONIMP=1,FLGDES=''E'',DOCUMENTO= '+QuotedStr(Trim(xNumero))+',FECPAGO='+QuotedStr(Trim(DateToStr(DM1.FechaSys)))+',HORPAGO='+QuotedStr(Copy(TimeToStr(time),1,9))+',USUARIO='+QuotedStr(DM1.wUsuario)+
            ' WHERE ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString) +
            ' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);

      xSQL:='UPDATE MDEVCAB SET FLGCAJA=''E'',FECHACAJA='+QuotedStr(DateToStr(DM1.FechaSys))+',CRENUMCOMP='+QuotedStr(xnumero)+',CAJAUSU='+QuotedStr(DM1.wUsuario)+',HORACAJA=SYSDATE WHERE '+
            ' ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString) +
            ' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString) ;

      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End
  Else
    Begin
      // ejecuta solo si no es reimpresión
      If DM1.xReimp <> 'S' Then
      Begin
        xComImp:=StrToInt(DM1.CrgDescrip('ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString),'DES_DEV_EFE','CONIMP')) + 1;
        xSQL:='UPDATE DES_DEV_EFE SET IMPCOM=''S'',CONIMP='+IntToStr(xComImp)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      end;
    End;

    xEstado := DM1.RecuperaDatos('APO107', 'ASOTIPID',trim(DM1.cdsProvin.FieldByName('ASOTIPID').AsString),'ASOTIPDES');
    pplDocumento.Caption  := 'Comprobante de Pago No  '+trim(DM1.cdsProvin.FieldByName('DOCUMENTO').AsString);
    pplMontosol.Caption   := 'Recibi de la DERRAMA MAGISTERIAL la suma de S/   '+trim(FormatFloat('###,###,###.00',DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto01.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto02.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat));
    pplCredid.Caption     := trim(DM1.cdsProvin.FieldByName('ASONUMDEV').AsString);
    pplCrefotorg.Caption  := trim(DM1.cdsProvin.FieldByName('ASOFECDEV').AsString);
    pplAsoapenom.Caption  := trim(DM1.cdsProvin.FieldByName('ASOAPENOM').AsString)+' ('+xEstado+')';
    pplAsodni.Caption     :=  trim(DM1.cdsProvin.FieldByName('ASODNI').AsString);
    pplUsuario.Caption    := DM1.CrgDescrip('USERID='+QuotedStr(DM1.cdsProvin.FieldByName('USUARIO').AsString),'USERTABLE','USERNOM');
    pplFecha.Caption      := 'Jesùs Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
    ppLbl01.Caption       := 'Fec.Trans : ' +DM1.cdsProvin.FieldByName('FECPAGO').AsString+' - '+DM1.cdsProvin.FieldByName('HORPAGO').AsString;
    xTot                  := Int(DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat);
    pplNumLet.Caption     := '('+trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)),DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat))+')';

    If xComImp=2 Then
       Begin
          z2bbtnImprime.Enabled:=False;
          z2bbtnAcepta.Enabled:=True;
       End;
    pplAsodni2.Caption:=pplAsodni.Caption;
    pplDocumento2.Caption  :=   pplDocumento.Caption;
    pplMontosol2.Caption   :=   pplMontosol.Caption ;
    pplCredid2.Caption     :=   pplCredid.Caption ;
    pplCrefotorg2.Caption  :=   pplCrefotorg.Caption;
    pplAsoapenom2.Caption  :=   pplAsoapenom.Caption;
    pplUsuario2.Caption    :=   pplUsuario.Caption;
    pplFecha2.Caption      :=   pplFecha.Caption;
    ppLbl02.Caption        :=   ppLbl01.Caption;
    pplNumLet2.Caption     :=   pplNumLet.Caption;
    ppLDESC1A.Caption      :=   'por la devolución N° '; ppLDESC1B.Caption := ppLDESC1A.Caption;

    If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_EFE','IMPCOM')))>0 Then
       Begin
          If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_EFE','CONIMP')>'1' Then
             Begin
                 lblCopia01.Visible:=True; lblCopia02.Visible:=True;
             End
          Else
             Begin
                 lblCopia01.Visible:=False; lblCopia02.Visible:=False;
             End

       End;

// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    CamposLaser;

    ppdComEfe.DataSource:=DM1.dsProvin;

    If DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','TIPIMPCAJ')='M' Then
       Begin
          ppRepEfe.Print;
          ppRepEfe.Cancel;
       End
    Else
       Begin
          ppRepEfe_Laser.Print;
          ppRepEfe_Laser.Cancel;
       End;
// Fin   HPC_201901_CAJ   :  Recibo de Egresos en formato Laser

    fDesEfe.z2bbtnBuscar.Enabled := True;
    fDesEfe.z2bbtnAnula.Enabled := True;
    fDesEfe.z2bbtnSalir.Enabled := True;

    //MessageDlg(' Comprobante Generado Con Exito / Debe CONFIRMAR EL DESEMBOLSO !!!!! ', mtInformation,[mbOk],0);
    {
    If xComImp<2 Then
       Begin
          Boton := Application.MessageBox ('¿Se Imprimio Correctamante?',
                                    'Sistema de Caja',MB_YESNO+MB_ICONQUESTION);
          If Boton = ID_YES Then
             Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
             End;
       End
    Else
       Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
       End;
     }

end

Else If DM1.xSal='DA' Then  //Ok
Begin
  xAsoId:=DM1.cdsProf.FieldByName('ASOID').AsString;
  xNroDev:=DM1.cdsProf.FieldByName('ASONUMDEV').AsString;

  If DM1.xReimp <> 'S' Then
  Begin
     If Length(Trim(DM1.cdsProf.FieldByName('USUARIO').AsString))>0 Then
     Begin
        If Trim(DM1.cdsProf.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
           Begin
              MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
              Exit;
           End;
     End;
  end;

  xComImp:=0;
  If Length(Trim(DM1.cdsProf.FieldByName('FLGDES').AsString))=0 Then
    Begin

    if Trim(dbeEstado.Text)='CE' then xTipo:='B' else xTipo:='4';
       xAno:=Copy(DateToStr(DM1.FechaSys),7,4);
       DM1.cdsQry5.Close;
       DM1.cdsQry5.DataRequest('SELECT CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');
       DM1.cdsQry5.Open;

       if DM1.cdsQry5.RecordCount = 0 then
          begin
            DM1.cdsQry5.Insert;
            DM1.cdsQry5.FieldByName('CREAREA').AsString    := 'COB';
            DM1.cdsQry5.FieldByName('CORREANO').AsString   := xAno;
            DM1.cdsQry5.FieldByName('TIPO').AsString       := xTipo;
            DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := '000000';
            DM1.cdsQry5.ApplyUpdates(0);
          end;

       xNumero2:= DM1.cdsQry5.FieldByName('CRENUMCOMP').AsInteger+1;
       xNumero := Format( '%.6d',[xNumero2]);
       DM1.cdsQry5.Edit;
       DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := xNumero;
       DM1.cdsQry5.ApplyUpdates(0);

       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest('Select CREAREA,CORREANO,TIPO,CRENUMCOMP '+
                                            'From CRE206 '+
                                            'Where CREAREA=''COB'' AND '+
                                                  'CORREANO='''+xAno+''' AND '+
                                                  'TIPO='''+xtipo+''' ');


       DM1.cdsQry.Open;


       If Trim(xNumero)>Trim(DM1.cdsQry.fieldbyname('CRENUMCOMP').AsString) Then xNumero:='';
       DM1.cdsQry.Close;


       If Length(Trim(xNumero))=0 Then
           Begin
             DM1.cdsQry5.Close;
             Screen.Cursor:=crDefault;
             MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError,[mbOk],0);
             Exit;
            End;

       DM1.cdsQry5.Close;


    DM1.cdsProf.Edit;
    DM1.cdsProf.FieldByName('FLGDES').AsString := 'E';
    DM1.cdsProf.FieldByName('CONIMP').AsInteger := DM1.cdsProf.FieldByName('CONIMP').AsInteger + 1;
    DM1.cdsProf.FieldByName('IMPCOM').AsString := 'S';
    DM1.cdsProf.FieldByName('DOCUMENTO').AsString := xNumero;
    DM1.cdsProf.FieldByName('FECPAGO').AsDateTime := DM1.FechaSys;
    DM1.cdsProf.FieldByName('HORPAGO').AsString   := DM1.HoraSys;
    DM1.cdsProf.FieldByName('USUARIO').AsString   := DM1.wUsuario;
    DM1.cdsProf.ApplyUpdates(0);


      xSQL:='UPDATE DES_DEV_APO_EFE SET IMPCOM=''S'',CONIMP=1,FLGDES=''E'',DOCUMENTO= '+QuotedStr(Trim(xNumero))+',FECPAGO='+QuotedStr(Trim(DateToStr(DM1.FechaSys)))+',HORPAGO='+QuotedStr(Copy(TimeToStr(time),1,9))+',USUARIO='+QuotedStr(DM1.wUsuario)+
            ' WHERE ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString) +
            ' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);

      xSQL:='UPDATE MDEVCAB SET FLGCAJA=''E'',FECHACAJA='+QuotedStr(DateToStr(DM1.FechaSys))+',CRENUMCOMP='+QuotedStr(xnumero)+',CAJAUSU='+QuotedStr(DM1.wUsuario)+',HORACAJA=SYSDATE WHERE '+
            ' ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString) +
            ' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString) ;

      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End
  Else
    Begin
      // ejecuta solo si no es reimpresión
      If DM1.xReimp <> 'S' Then
      Begin
        xComImp:=StrToInt(DM1.CrgDescrip('ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString),'DES_DEV_APO_EFE','CONIMP')) + 1;
        xSQL:='UPDATE DES_DEV_APO_EFE SET IMPCOM=''S'',CONIMP='+IntToStr(xComImp)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsProf.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsProf.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsProf.FieldByName('ASOFECDEV').AsString);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      end;
    End;

    xEstado := DM1.RecuperaDatos('APO107', 'ASOTIPID',trim(DM1.cdsProf.FieldByName('ASOTIPID').AsString),'ASOTIPDES');
    pplDocumento.Caption  := 'Comprobante de Pago No  '+trim(DM1.cdsProf.FieldByName('DOCUMENTO').AsString);
    pplMontosol.Caption   := 'Recibi de la DERRAMA MAGISTERIAL la suma de S/   '+trim(FormatFloat('###,###,###.00',DM1.cdsProf.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto01.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsProf.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto02.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsProf.FieldByName('MONTOSOL').AsFloat));
    pplCredid.Caption     := trim(DM1.cdsProf.FieldByName('ASONUMDEV').AsString);
    pplCrefotorg.Caption  := trim(DM1.cdsProf.FieldByName('ASOFECDEV').AsString);
    pplAsoapenom.Caption  := trim(DM1.cdsProf.FieldByName('ASOAPENOM').AsString)+' ('+xEstado+')';
    pplAsodni.Caption     :=  trim(DM1.cdsProf.FieldByName('ASODNI').AsString);
    pplUsuario.Caption    := DM1.CrgDescrip('USERID='+QuotedStr(DM1.cdsProf.FieldByName('USUARIO').AsString),'USERTABLE','USERNOM');
    pplFecha.Caption      := 'Jesùs Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
    ppLbl01.Caption       := 'Fec.Trans : ' +DM1.cdsProf.FieldByName('FECPAGO').AsString+' - '+DM1.cdsProf.FieldByName('HORPAGO').AsString;
    xTot                  := Int(DM1.cdsProf.FieldByName('MONTOSOL').AsFloat);
    pplNumLet.Caption     := '('+trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)),DM1.cdsProf.FieldByName('MONTOSOL').AsFloat))+')';
    If xComImp=2 Then
       Begin
         z2bbtnImprime.Enabled:=False;
         z2bbtnAcepta.Enabled:=True;
       End;
    pplAsodni2.Caption:=pplAsodni.Caption;
    pplDocumento2.Caption  :=   pplDocumento.Caption;
    pplMontosol2.Caption   :=   pplMontosol.Caption ;
    pplCredid2.Caption     :=   pplCredid.Caption ;
    pplCrefotorg2.Caption  :=   pplCrefotorg.Caption;
    pplAsoapenom2.Caption  :=   pplAsoapenom.Caption;
    pplUsuario2.Caption    :=   pplUsuario.Caption;
    pplFecha2.Caption      :=   pplFecha.Caption;
    ppLbl02.Caption        :=   ppLbl01.Caption;
    pplNumLet2.Caption     :=   pplNumLet.Caption;
    ppLDESC1A.Caption      :=   'por la devolución N° '; ppLDESC1B.Caption := ppLDESC1A.Caption;

    If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_APO_EFE','IMPCOM')))>0 Then
       Begin
          If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'DES_DEV_APO_EFE','CONIMP')>'1' Then
             Begin
                 lblCopia01.Visible:=True; lblCopia02.Visible:=True;
             End
          Else
             Begin
                 lblCopia01.Visible:=False; lblCopia02.Visible:=False;
             End

       End;

// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    CamposLaser;
    
    ppdComEfe.DataSource:=DM1.dsProf;

    If DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','TIPIMPCAJ')='M' Then
       Begin
          ppRepEfe.Print;
          ppRepEfe.Cancel;
       End
    Else
       Begin
          ppRepEfe_Laser.Print;
          ppRepEfe_Laser.Cancel;
       End;
// Fin   HPC_201901_CAJ   :  Recibo de Egresos en formato Laser

    fDesEfe.z2bbtnBuscar.Enabled := True;
    fDesEfe.z2bbtnAnula.Enabled := True;
    fDesEfe.z2bbtnSalir.Enabled := True;

   // MessageDlg(' Comprobante Generado Con Exito / Debe CONFIRMAR EL DESEMBOLSO !!!!! ', mtInformation,[mbOk],0);
    {
    If xComImp<2 Then
       Begin
          Boton := Application.MessageBox ('¿Se Imprimio Correctamante?',
                                    'Sistema de Caja',MB_YESNO+MB_ICONQUESTION);
          If Boton = ID_YES Then
             Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
             End;
       End
    Else
       Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
       End;
     }
//Inicio HPP_201108_CAJ
End

Else If DM1.xSal='DF' Then
Begin
  xAsoId:=DM1.cdsPlantilla.FieldByName('ASOID').AsString;
  xNroDev:=DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString;

  If DM1.xReimp <> 'S' Then
  Begin
     If Length(Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString))>0 Then
     Begin
        If Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString)<>Trim(DM1.wUsuario) Then
           Begin
              MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
              Exit;
           End;
     End;
  end;
  
  xComImp:=0;
  If Length(Trim(DM1.cdsPlantilla.FieldByName('FLGDES').AsString))=0 Then
    Begin

    if Trim(dbeEstado.Text)='CE' then xTipo:='B' else xTipo:='4';
       xAno:=Copy(DateToStr(DM1.FechaSys),7,4);
       DM1.cdsQry5.Close;
       DM1.cdsQry5.DataRequest('SELECT CREAREA,CORREANO,TIPO,CRENUMCOMP From CRE206 Where CREAREA=''COB'' AND CORREANO='''+xAno+''' AND TIPO='''+xtipo+''' ');
       DM1.cdsQry5.Open;

       if DM1.cdsQry5.RecordCount = 0 then
          begin
            DM1.cdsQry5.Insert;
            DM1.cdsQry5.FieldByName('CREAREA').AsString    := 'COB';
            DM1.cdsQry5.FieldByName('CORREANO').AsString   := xAno;
            DM1.cdsQry5.FieldByName('TIPO').AsString       := xTipo;
            DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := '000000';
            DM1.cdsQry5.ApplyUpdates(0);
          end;

       xNumero2:= DM1.cdsQry5.FieldByName('CRENUMCOMP').AsInteger+1;
       xNumero := Format( '%.6d',[xNumero2]);
       DM1.cdsQry5.Edit;
       DM1.cdsQry5.FieldByName('CRENUMCOMP').AsString := xNumero;
       DM1.cdsQry5.ApplyUpdates(0);

       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest('Select CREAREA,CORREANO,TIPO,CRENUMCOMP From CRE206 Where CREAREA=''COB'' AND CORREANO='''+xAno+''' AND TIPO='''+xtipo+''' ');
       DM1.cdsQry.Open;

       If Trim(xNumero)>Trim(DM1.cdsQry.fieldbyname('CRENUMCOMP').AsString) Then xNumero:='';
       DM1.cdsQry.Close;

       If Length(Trim(xNumero))=0 Then
           Begin
             DM1.cdsQry5.Close;
             Screen.Cursor:=crDefault;
             MessageDlg(' <<<  A T E N C I O N  >>>   NO SE GENERO CORRELATIVO COMUNIQUESE CON SISTEMAS !!!!!  ', mtError,[mbOk],0);
             Exit;
            End;

       DM1.cdsQry5.Close;


    DM1.cdsPlantilla.Edit;
    DM1.cdsPlantilla.FieldByName('FLGDES').AsString    := 'E';
    DM1.cdsPlantilla.FieldByName('CONIMP').AsInteger   := DM1.cdsPlantilla.FieldByName('CONIMP').AsInteger + 1;
    DM1.cdsPlantilla.FieldByName('IMPCOM').AsString    := 'S';
    DM1.cdsPlantilla.FieldByName('DOCUMENTO').AsString := xNumero;
    DM1.cdsPlantilla.FieldByName('FECPAGO').AsDateTime := DM1.FechaSys;
    DM1.cdsPlantilla.FieldByName('HORPAGO').AsString   := DM1.HoraSys;
    DM1.cdsPlantilla.FieldByName('USUARIO').AsString   := DM1.wUsuario;
    DM1.cdsPlantilla.ApplyUpdates(0);


      xSQL:='UPDATE COB_DEV_EXC_FSC SET IMPCOM=''S'',CONIMP=1,FLGDES=''E'',DOCUMENTO= '+QuotedStr(Trim(xNumero))+',FECPAGO='+QuotedStr(Trim(DateToStr(DM1.FechaSys)))+',HORPAGO='+QuotedStr(Copy(TimeToStr(time),1,9))+',USUARIO='+QuotedStr(DM1.wUsuario)+
            ' WHERE ASOANODEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString) +
            ' AND ASOFECDEV='+ QuotedStr(DM1.cdsPlantilla.FieldByName('ASOFECDEV').AsString) ;
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);

      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End
  Else
    Begin
      // ejecuta solo si no es reimpresión
      If DM1.xReimp <> 'S' Then
      Begin
        xComImp:=StrToInt(DM1.CrgDescrip('ASOANODEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsPlantilla.FieldByName('ASOFECDEV').AsString),'COB_DEV_EXC_FSC','CONIMP')) + 1;
        xSQL:='UPDATE COB_DEV_EXC_FSC SET IMPCOM=''S'',CONIMP='+IntToStr(xComImp)+' WHERE ASOANODEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASOANODEV').AsString)+' AND ASONUMDEV='+QuotedStr(DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString)+' AND ASOFECDEV='+ QuotedStr(DM1.cdsPlantilla.FieldByName('ASOFECDEV').AsString);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      end;
    End;

    xEstado := DM1.RecuperaDatos('APO107', 'ASOTIPID',trim(DM1.cdsPlantilla.FieldByName('ASOTIPID').AsString),'ASOTIPDES');
    pplDocumento.Caption  := 'Comprobante de Pago No  '+trim(DM1.cdsPlantilla.FieldByName('DOCUMENTO').AsString);
    pplMontosol.Caption   := 'Recibi de la DERRAMA MAGISTERIAL la suma de S/   '+trim(FormatFloat('###,###,###.00',DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto01.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat));
    ppDBMonto02.Caption   :='S/ '+trim(FormatFloat('###,###,###.00',DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat));
    pplCredid.Caption     := trim(DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString);
    pplCrefotorg.Caption  := trim(DM1.cdsPlantilla.FieldByName('ASOFECDEV').AsString);
    pplAsoapenom.Caption  := trim(DM1.cdsPlantilla.FieldByName('ASOAPENOM').AsString)+' ('+xEstado+')';
    pplAsodni.Caption     :=  trim(DM1.cdsPlantilla.FieldByName('ASODNI').AsString);
    pplUsuario.Caption    := DM1.CrgDescrip('USERID='+QuotedStr(DM1.cdsPlantilla.FieldByName('USUARIO').AsString),'USERTABLE','USERNOM');
    pplFecha.Caption      := 'Jesùs Marìa,  '+FormatDateTime('d "de" mmmm "del" yyyy',now)+' - '+TimeToStr(Time);
    ppLbl01.Caption       := 'Fec.Trans : ' +DM1.cdsPlantilla.FieldByName('FECPAGO').AsString+' - '+DM1.cdsPlantilla.FieldByName('HORPAGO').AsString;
    xTot                  := Int(DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat);
    pplNumLet.Caption     := '('+trim(DM1.xIntToLletras(StrToInt(FloatToStr(xTot)),DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat))+')';
    If xComImp=2 Then
       Begin
         z2bbtnImprime.Enabled:=False;
         z2bbtnAcepta.Enabled:=True;
       End;
    pplAsodni2.Caption:=pplAsodni.Caption;
    pplDocumento2.Caption  :=   pplDocumento.Caption;
    pplMontosol2.Caption   :=   pplMontosol.Caption ;
    pplCredid2.Caption     :=   pplCredid.Caption ;
    pplCrefotorg2.Caption  :=   pplCrefotorg.Caption;
    pplAsoapenom2.Caption  :=   pplAsoapenom.Caption;
    pplUsuario2.Caption    :=   pplUsuario.Caption;
    pplFecha2.Caption      :=   pplFecha.Caption;
    ppLbl02.Caption        :=   ppLbl01.Caption;
    pplNumLet2.Caption     :=   pplNumLet.Caption;
    ppLDESC1A.Caption      :=   'Por la Dev.Exc. N° '; ppLDESC1B.Caption := ppLDESC1A.Caption;
    lblNota1.Caption       :=   ' (Devolución del Exceso, por la Devolución al FSC)';
    lblNota2.Caption       :=   ' (Devolución del Exceso, por la Devolución al FSC)';

    If Length(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'COB_DEV_EXC_FSC','IMPCOM')))>0 Then
       Begin
          If DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId)+' AND ASONUMDEV='+QuotedStr(xNroDev),'COB_DEV_EXC_FSC','CONIMP')>'1' Then
             Begin
                 lblCopia01.Visible:=True; lblCopia02.Visible:=True;
             End
          Else
             Begin
                 lblCopia01.Visible:=False; lblCopia02.Visible:=False;
             End

       End;

// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
    CamposLaser;

    ppdComEfe.DataSource:=DM1.dsPlantilla;
    lblNota1.Visible := True;
    lblNota2.Visible := True;
    lblNota1_L.Visible := True;
    lblNota2_L.Visible := True;

    If DM1.CrgDescrip('OFDESID='+QuotedStr(Trim(DM1.xOfiDes)),'APO110','TIPIMPCAJ')='M' Then
       Begin
          ppRepEfe.Print;
          ppRepEfe.Cancel;
       End
    Else
       Begin
          ppRepEfe_Laser.Print;
          ppRepEfe_Laser.Cancel;
       End;
    lblNota1.Visible := False;
    lblNota2.Visible := False;
    lblNota1_L.Visible := False;
    lblNota2_L.Visible := False;
// Fin   HPC_201901_CAJ   :  Recibo de Egresos en formato Laser

    fDesEfe.z2bbtnBuscar.Enabled := True;
    fDesEfe.z2bbtnAnula.Enabled := True;
    fDesEfe.z2bbtnSalir.Enabled := True;

    //MessageDlg(' Comprobante Generado Con Exito / Debe CONFIRMAR EL DESEMBOLSO !!!!! ', mtInformation,[mbOk],0);
    {
    If xComImp<2 Then
       Begin
          Boton := Application.MessageBox ('¿Se Imprimio Correctamante?','Sistema de Caja',MB_YESNO+MB_ICONQUESTION);
          If Boton = ID_YES Then
             Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
             End;
       End
    Else
       Begin
               z2bbtnImprime.Enabled:=False;
               z2bbtnAcepta.Enabled:=True;
       End;
    }
//Final HPP_201108_CAJ
End;


end;

procedure TfPagEfe.Caja321DE(xAsoId, xDni, xPeriodo, xDocDes: String; xImporte: Currency);
var xSQL,xAno,xMes,xDia:String;
begin
DM1.cdsNieto.Close;
xSQL:= 'SELECT CIAID,TDIARID,ECANOMM,ECNOCOMP,CLAUXID,PROV,PROVRUC,ECFCOMP,'+
                     'ECFEMICH,ECFPAGOP,FPAGOID,DOCID,ECNODOC,TMONID,ECTCAMB,ECMTOORI,'+
                     'ECMTOLOC,ECMTOEXT,BANCOID,CCBCOID,CPTOID,CUENTAID,ECGLOSA,ECLOTE,'+
                     'ECELABO,ECESTADO,ECCONTA,ECUSER,ECFREG,ECHREG,ECANO,ECMM,ECDD,'+
                     'ECSS,ECSEM,ECTRI,ECAASS,ECAASEM,ECAATRI,EC_IE,CAJARETIGV,'+
                     'AUXID,CCBCOVOUCH,EC_PROCE FROM CAJA321 WHERE PROV='+QuotedStr(Trim(xAsoId)) ;
DM1.cdsNieto.DataRequest(xSQL);
DM1.cdsNieto.Open;
DM1.cdsNieto.Insert;
DM1.cdsNieto.FieldByName('CIAID').AsString :='02';
DM1.cdsNieto.FieldByName('TDIARID').AsString :='04';
DM1.cdsNieto.FieldByName('ECANOMM').AsString :=xPeriodo;
DM1.cdsNieto.FieldByName('ECNOCOMP').AsString := NroComp(xPeriodo);
DM1.cdsNieto.FieldByName('CLAUXID').AsString :='AS';
DM1.cdsNieto.FieldByName('PROV').AsString := xAsoId;
DM1.cdsNieto.FieldByName('PROVRUC').AsString := xDni;
DM1.cdsNieto.FieldByName('ECFCOMP').AsDateTime := DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECFEMICH').AsDateTime := DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECFPAGOP').AsDateTime := DM1.FechaSys;
DM1.cdsNieto.FieldByName('FPAGOID').AsString := '01';
DM1.cdsNieto.FieldByName('DOCID').AsString :=  '38' ;
DM1.cdsNieto.FieldByName('ECNODOC').AsString :=xDocDes;
DM1.cdsNieto.FieldByName('TMONID').AsString :='N';
DM1.cdsNieto.FieldByName('ECTCAMB').AsCurrency:= StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
DM1.cdsNieto.FieldByName('ECMTOORI').AsCurrency:= xImporte;
DM1.cdsNieto.FieldByName('ECMTOLOC').AsCurrency:= xImporte ;
DM1.cdsNieto.FieldByName('ECMTOEXT').AsCurrency:= xImporte / StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
DM1.cdsNieto.FieldByName('BANCOID').AsString := '15';
DM1.cdsNieto.FieldByName('CCBCOID').AsString := 'Caja Moneda Nacional';
DM1.cdsNieto.FieldByName('CPTOID').AsString := 'ME0001';
DM1.cdsNieto.FieldByName('CUENTAID').AsString :='CTAME0001';
DM1.cdsNieto.FieldByName('ECGLOSA').AsString :='Egreso de Caja';
DM1.cdsNieto.FieldByName('ECLOTE').AsString :='000';
DM1.cdsNieto.FieldByName('ECELABO').AsString := 'EFECTCRE';
DM1.cdsNieto.FieldByName('ECESTADO').AsString := 'C' ;
DM1.cdsNieto.FieldByName('ECCONTA').AsString :=  'N' ;
DM1.cdsNieto.FieldByName('ECUSER').AsString := DM1.wUsuario;
DM1.cdsNieto.FieldByName('ECFREG').AsDateTime :=DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECHREG').AsDateTime :=DM1.FechaSys;
xAno:=Copy(DateToStr(DM1.FechaSys),7,4); xMes:=Copy(DateToStr(DM1.FechaSys),4,2); xDia:=Copy(DateToStr(DM1.FechaSys),1,2);
DM1.cdsQry.Close;
DM1.cdsQry.DataRequest('SELECT * FROM TGE114 WHERE FECANO='+QuotedStr(Trim(xAno))+' AND FECMES='+QuotedStr(Trim(xMes))+' AND FECDIA='+QuotedStr(Trim(xDia)));
DM1.cdsQry.Open;
DM1.cdsNieto.FieldByName('ECANO').AsString := xAno;
DM1.cdsNieto.FieldByName('ECMM').AsString := xMes;
DM1.cdsNieto.FieldByName('ECDD').AsString := xDia;
DM1.cdsNieto.FieldByName('ECSS').AsString := DM1.cdsQry.FieldByName('FECSS').AsString;
DM1.cdsNieto.FieldByName('ECSEM').AsString := DM1.cdsQry.FieldByName('FECSEM').AsString;
DM1.cdsNieto.FieldByName('ECTRI').AsString := DM1.cdsQry.FieldByName('FECTRIM').AsString;
DM1.cdsNieto.FieldByName('ECAASS').AsString := DM1.cdsQry.FieldByName('FECAASS').AsString;
DM1.cdsNieto.FieldByName('ECAASEM').AsString := DM1.cdsQry.FieldByName('FECAASEM').AsString;
DM1.cdsNieto.FieldByName('ECAATRI').AsString := DM1.cdsQry.FieldByName('FECAATRI').AsString;
DM1.cdsQry.Close;
DM1.cdsNieto.FieldByName('EC_IE').AsString :=  'E';
DM1.cdsNieto.FieldByName('CAJARETIGV').AsString := 'N';
DM1.cdsNieto.FieldByName('AUXID').AsString := xAsoId;
DM1.cdsNieto.FieldByName('CCBCOVOUCH').AsString :='04';
DM1.cdsNieto.FieldByName('EC_PROCE').AsString :='Y';
DM1.cdsNieto.ApplyUpdates(0);
DM1.cdsNieto.Close;

end;

procedure TfPagEfe.Caja321DesEfe(xAsoId, xDni, xPeriodo, xDocDes: String; xImporte: Currency);
var xSQL,xAno,xMes,xDia:String;
begin
DM1.cdsNieto.Close;
xSQL:= 'SELECT CIAID,TDIARID,ECANOMM,ECNOCOMP,CLAUXID,PROV,PROVRUC,ECFCOMP,'+
                     'ECFEMICH,ECFPAGOP,FPAGOID,DOCID,ECNODOC,TMONID,ECTCAMB,ECMTOORI,'+
                     'ECMTOLOC,ECMTOEXT,BANCOID,CCBCOID,CPTOID,CUENTAID,ECGLOSA,ECLOTE,'+
                     'ECELABO,ECESTADO,ECCONTA,ECUSER,ECFREG,ECHREG,ECANO,ECMM,ECDD,'+
                     'ECSS,ECSEM,ECTRI,ECAASS,ECAASEM,ECAATRI,EC_IE,CAJARETIGV,'+
                     'AUXID,CCBCOVOUCH,EC_PROCE FROM CAJA321 WHERE PROV='+QuotedStr(Trim(xAsoId)) ;
DM1.cdsNieto.DataRequest(xSQL);
DM1.cdsNieto.Open;
DM1.cdsNieto.Insert;
DM1.cdsNieto.FieldByName('CIAID').AsString :='02';
DM1.cdsNieto.FieldByName('TDIARID').AsString :='04';
DM1.cdsNieto.FieldByName('ECANOMM').AsString :=xPeriodo;
DM1.cdsNieto.FieldByName('ECNOCOMP').AsString := NroComp(xPeriodo);
DM1.cdsNieto.FieldByName('CLAUXID').AsString :='AS';
DM1.cdsNieto.FieldByName('PROV').AsString   := xAsoId;
DM1.cdsNieto.FieldByName('PROVRUC').AsString    := xDni;
DM1.cdsNieto.FieldByName('ECFCOMP').AsDateTime  := DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECFEMICH').AsDateTime := DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECFPAGOP').AsDateTime := DM1.FechaSys;
DM1.cdsNieto.FieldByName('FPAGOID').AsString := '01';
DM1.cdsNieto.FieldByName('DOCID').AsString :=  '38' ;
DM1.cdsNieto.FieldByName('ECNODOC').AsString :=xDocDes;
DM1.cdsNieto.FieldByName('TMONID').AsString :='N';
DM1.cdsNieto.FieldByName('ECTCAMB').AsCurrency:= StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
DM1.cdsNieto.FieldByName('ECMTOORI').AsCurrency:= xImporte;
DM1.cdsNieto.FieldByName('ECMTOLOC').AsCurrency:= xImporte ;
DM1.cdsNieto.FieldByName('ECMTOEXT').AsCurrency:= xImporte / StrToCurr(DM1.RecuperarTipoCambio(DM1.FechaSys));
DM1.cdsNieto.FieldByName('BANCOID').AsString := '15';
DM1.cdsNieto.FieldByName('CCBCOID').AsString := 'Caja Moneda Nacional';
DM1.cdsNieto.FieldByName('CPTOID').AsString := 'ME0001';
DM1.cdsNieto.FieldByName('CUENTAID').AsString :='CTAME0001';
DM1.cdsNieto.FieldByName('ECGLOSA').AsString :='Egreso de Caja';
DM1.cdsNieto.FieldByName('ECLOTE').AsString :='000';
DM1.cdsNieto.FieldByName('ECELABO').AsString := 'EFECTDEV';
DM1.cdsNieto.FieldByName('ECESTADO').AsString := 'C' ;
DM1.cdsNieto.FieldByName('ECCONTA').AsString :=  'N' ;
DM1.cdsNieto.FieldByName('ECUSER').AsString := DM1.wUsuario;
DM1.cdsNieto.FieldByName('ECFREG').AsDateTime :=DM1.FechaSys;
DM1.cdsNieto.FieldByName('ECHREG').AsDateTime :=DM1.FechaSys;
xAno:=Copy(DateToStr(DM1.FechaSys),7,4); xMes:=Copy(DateToStr(DM1.FechaSys),4,2); xDia:=Copy(DateToStr(DM1.FechaSys),1,2);
DM1.cdsQry.Close;
DM1.cdsQry.DataRequest('SELECT * FROM TGE114 WHERE FECANO='+QuotedStr(Trim(xAno))+' AND FECMES='+QuotedStr(Trim(xMes))+' AND FECDIA='+QuotedStr(Trim(xDia)));
DM1.cdsQry.Open;
DM1.cdsNieto.FieldByName('ECANO').AsString := xAno;
DM1.cdsNieto.FieldByName('ECMM').AsString := xMes;
DM1.cdsNieto.FieldByName('ECDD').AsString := xDia;
DM1.cdsNieto.FieldByName('ECSS').AsString := DM1.cdsQry.FieldByName('FECSS').AsString;
DM1.cdsNieto.FieldByName('ECSEM').AsString := DM1.cdsQry.FieldByName('FECSEM').AsString;
DM1.cdsNieto.FieldByName('ECTRI').AsString := DM1.cdsQry.FieldByName('FECTRIM').AsString;
DM1.cdsNieto.FieldByName('ECAASS').AsString := DM1.cdsQry.FieldByName('FECAASS').AsString;
DM1.cdsNieto.FieldByName('ECAASEM').AsString := DM1.cdsQry.FieldByName('FECAASEM').AsString;
DM1.cdsNieto.FieldByName('ECAATRI').AsString := DM1.cdsQry.FieldByName('FECAATRI').AsString;
DM1.cdsQry.Close;
DM1.cdsNieto.FieldByName('EC_IE').AsString :=  'E';
DM1.cdsNieto.FieldByName('CAJARETIGV').AsString := 'N';
DM1.cdsNieto.FieldByName('AUXID').AsString := xAsoId;
DM1.cdsNieto.FieldByName('CCBCOVOUCH').AsString :='04';
DM1.cdsNieto.FieldByName('EC_PROCE').AsString :='Y';
DM1.cdsNieto.ApplyUpdates(0);
DM1.cdsNieto.Close;


end;

function TfPagEfe.NroComp(xPeriodo: String): String;
var xComprob:String;
begin
DM1.cdsQry1.Close;
DM1.cdsQry1.DataRequest('SELECT MAX(ECNOCOMP)+1 AS TOTAL FROM CAJA321 WHERE CIAID=''02'' AND TDIARID=''04'' AND ECANOMM='+QuotedStr(Trim(xPeriodo)));
DM1.cdsQry1.Open;
If DM1.cdsQry1.FieldByName('TOTAL').AsString = '' Then
   xComprob:='1'
Else
   xComprob:=DM1.cdsQry1.FieldByName('TOTAL').AsString;

Result:= Format( '%.10d',[StrToInt(Trim(xComprob))]);
DM1.cdsQry1.Close;


end;

procedure TfPagEfe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   z2bbtnAcepta.Visible := True;
   fDesEfe.z2bbtnBuscar.Enabled := True;
   fDesEfe.z2bbtnAnula.Enabled := True;
   fDesEfe.z2bbtnSalir.Enabled := True;
   fDesEfe.z2bbtnValImp.Enabled := True;
   fDesEfe.BitConciliar.Enabled := True;

   DM1.cdsQry1.Close;
   DM1.cdsNieto.Close;
   DM1.cdsQry.Close;
   DM1.cdsQry5.Close;

// Inicio: HPP_200908_CAJ por JDCRUZ
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
// CUANDO SE DESEMBOLSABA EFECTIVO Y LUEGO SE INTENTABA COBRAR UNA CUOTA, SALIA EL MENSAJE "Field CCBCOID not found"
   action := caFree;
// Fin: HPP_200908_CAJ por JDCRUZ

end;

procedure TfPagEfe.ImagAsoDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsHijo.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;

end;

procedure TfPagEfe.ImaFirmaDblClick(Sender: TObject);
var xAsoId:String;
Begin
  xAsoId:=DM1.cdsHijo.FieldByName('ASOID').AsString;
  If Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId)),'APO201','ACTARCREN'))='S' Then
     Begin
         Try
            fDatReniec:= TfDatReniec.create(self);
            fDatReniec.ImgFoto.Picture:=ImagAso.Picture;
            fDatReniec.ImgFirma.Picture:=ImaFirma.Picture;
            DM1.CargasLista(DM1.cdsHijo.FieldByName('ASODNI').AsString);
            fDatReniec.Showmodal;
         Finally
            fDatReniec.Free;
         End;
     End;

end;

// Inicio  HPC_201901_CAJ   :  Recibo de Egresos en formato Laser
procedure TfPagEfe.CamposLaser;
Begin
    pplAsodni_L.Caption     := pplAsodni.Caption;
    pplDocumento_L.Caption  := pplDocumento.Caption;
    ppDBMonto01_L.Caption   := ppDBMonto01.Caption;
    pplMontosol_L.Caption   := pplMontosol.Caption;
    ppLDESC1A_L.Caption     := ppLDESC1A.Caption;
    pplCredid_L.Caption     := pplCredid.Caption;
    pplCrefotorg_L.Caption  := pplCrefotorg.Caption;
    pplAsoapenom_L.Caption  := pplAsoapenom.Caption;
    pplUsuario_L.Caption    := pplUsuario.Caption;
    pplFecha_L.Caption      := pplFecha.Caption;
    ppLbl01_L.Caption       := ppLbl01.Caption;
    pplNumLet_L.Caption     := pplNumLet.Caption;
    lblNota1_L.Caption      := lblNota1.Caption;

    pplAsodni2_L.Caption    := pplAsodni.Caption;
    pplDocumento2_L.Caption := pplDocumento.Caption;
    ppDBMonto02_L.Caption   := ppDBMonto02.Caption;
    pplMontosol2_L.Caption  := pplMontosol.Caption ;
    ppLDESC1b_L.Caption     := ppLDESC1b.Caption;
    pplCredid2_L.Caption    := pplCredid.Caption ;
    pplCrefotorg2_L.Caption := pplCrefotorg.Caption;
    pplAsoapenom2_L.Caption := pplAsoapenom.Caption;
    pplUsuario2_L.Caption   := pplUsuario.Caption;
    pplFecha2_L.Caption     := pplFecha.Caption;
    ppLbl02_L.Caption       := ppLbl01.Caption;
    pplNumLet2_L.Caption    := pplNumLet.Caption;
    lblNota2_L.Caption      := lblNota2.Caption;
end;
// Fin   HPC_201901_CAJ   :  Recibo de Egresos en formato Laser

end.

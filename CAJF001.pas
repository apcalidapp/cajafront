//INICIO HPP_201103_CAJ
//Formulario que muestra las nueva cuentas deudoras adquiridas por el
//Asociado al cancelar sus deudas por fallecimiento o incobrabilidad con
//el FSC. En este  formulario se podra abonar o cancelar la deuda.

unit CAJF001;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Mask, wwdbedit, wwdbdatetimepicker, StdCtrls, Grids,
  Wwdbigrd, Wwdbgrid,db, Buttons,SIPSvcUTIL,uLkJSON;

type
  TfDeuFSC = class(TForm)
    bFirma: TBevel;
    bFoto: TBevel;
    Panel4: TPanel;
    edtOfDes: TEdit;
    GroupBox2: TGroupBox;
    EdtTipAso: TEdit;
    edtSituacion: TEdit;
    Panel5: TPanel;
    dbdtpFechaSol: TwwDBDateTimePicker;
    GroupBox1: TGroupBox;
    EdtCodMod: TEdit;
    GroupBox5: TGroupBox;
    dbeApeNom: TwwDBEdit;
    GroupBox4: TGroupBox;
    EdtLugPro: TEdit;
    edtUProceso: TEdit;
    EdtUPago: TEdit;
    edtDesPago: TEdit;
    EdtCodUse: TEdit;
    edtDesUse: TEdit;
    ImagAso: TImage;
    ImaFirma: TImage;
    dbgFSC: TwwDBGrid;
    GroupBox3: TGroupBox;
    dbeDNI: TwwDBEdit;
    BitSalir: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbgFSCDblClick(Sender: TObject);
    procedure BitSalirClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cargarImaganesDNI;
  private
    { Private declarations }

    public
    Reg : TlkJSONobject;
    Procedure ConFSC;
    Procedure DetFSC;
    procedure ActfootCabFSC;
    { Public declarations }
  end;

var
  fDeuFSC: TfDeuFSC;

implementation

uses CAJDM1, COBF005;

{$R *.dfm}

procedure TfDeuFSC.ActfootCabFSC;
Var
   B: TBookmark;
   ximp_apl_fsc,ximp_cob_fsc,ximp_sal_fsc:currency;
Begin

   dbgFsc.ColumnByName('NUM_DEU').FooterValue := 'Total';

  //Guardo la posicion
   B := DM1.cdsMGrupo.GetBookmark;
   DM1.cdsMGrupo.DisableControls;
   DM1.cdsMGrupo.First;
   ximp_apl_fsc := 0;
   ximp_cob_fsc := 0;
   ximp_sal_fsc := 0;

    While Not DM1.cdsMGrupo.Eof Do
      Begin
         If Length(TRIM(DM1.cdsMGrupo.FieldByName('USER_ANULA').Asstring))=0 then
            ximp_apl_fsc := ximp_apl_fsc + DM1.cdsMGrupo.FieldByName('imp_apl_fsc').AsCurrency;
            ximp_cob_fsc := ximp_cob_fsc + DM1.cdsMGrupo.FieldByName('imp_cob_fsc').AsCurrency;
            ximp_sal_fsc := ximp_sal_fsc + DM1.cdsMGrupo.FieldByName('imp_sal_fsc').AsCurrency;
            DM1.cdsMGrupo.Next
      End;

      dbgFsc.ColumnByName('imp_apl_fsc').FooterValue := FormatCurr('###,##0.#0', ximp_apl_fsc);
      dbgFsc.ColumnByName('imp_cob_fsc').FooterValue := FormatCurr('###,##0.#0', ximp_cob_fsc);
      dbgFsc.ColumnByName('imp_sal_fsc').FooterValue := FormatCurr('###,##0.#0', ximp_sal_fsc);

  //Me posiciono nuevamente en el posicion marcada
   DM1.cdsMGrupo.GotoBookmark(B);
   DM1.cdsMGrupo.EnableControls;
   DM1.cdsMGrupo.FreeBookmark(B);
end;

procedure TfDeuFSC.ConFSC;

VAR XSQL:STRING;
begin
   dbgFSC.Selected.clear;
   dbgFSC.Selected.Add('NUM_DEU'#9'11'#9'Num.Deuda'#9#9);
   dbgFSC.Selected.Add('NRO_REF_FSC'#9'15'#9'Num.Acta'#9#9);
   dbgFSC.Selected.Add('FORPAGODES'#9'30'#9'Forma de Pago'#9#9);
   dbgFSC.Selected.Add('FEC_APL_FSC'#9'10'#9'Fec.Aplica'#9#9);
   dbgFSC.Selected.Add('IMP_APL_FSC'#9'10'#9'Imp.Aplica'#9#9);
   dbgFSC.Selected.Add('ESTDES'#9'13'#9'Estado'#9#9);
   dbgFSC.Selected.Add('USU_APL_FSC'#9'15'#9'Usu.Aplico'#9#9);
   dbgFSC.Selected.Add('IMP_COB_FSC'#9'10'#9'Imp.Cobra'#9#9);
   dbgFSC.Selected.Add('ULT_FEC_COB'#9'10'#9'Ult.Fec.Cob.'#9#9);
   dbgFSC.Selected.Add('IMP_SAL_FSC'#9'10'#9'Saldo'#9#9);
   dbgFSC.DataSource := Dm1.dsMGrupo;

   XSQL:='SELECT A.ASOID,A.NUM_DEU,A.NRO_REF_FSC,A.FEC_REF_FSC,B.FORPAGODES,A.FEC_APL_FSC,A.IMP_APL_FSC,C.ESTDES,'+
         'A.USU_APL_FSC,A.IMP_COB_FSC,A.ULT_FEC_COB,A.IMP_SAL_FSC,FORPAGID,A.ID_EST_FSC,A.OBS_FSC,A.FREG_ANULA,A.USER_ANULA,OBS_ANULA '+
         ' FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C '+
         ' WHERE ASOID='''+Dm1.cdsAso.fieldbyname('ASOID').AsString+''' AND A.FORPAGID=B.FORPAGOID AND A.ID_EST_FSC=C.ESTID ' ;
   Dm1.cdsMGrupo.Close;
   Dm1.cdsMGrupo.DataRequest(XSQL);
   Dm1.cdsMGrupo.Open;
   TNumericField(Dm1.cdsMGrupo.fieldbyname('IMP_APL_FSC')).DisplayFormat:='###,###.#0';
   TNumericField(Dm1.cdsMGrupo.fieldbyname('IMP_SAL_FSC')).DisplayFormat:='###,###.#0';
   TNumericField(Dm1.cdsMGrupo.fieldbyname('IMP_COB_FSC')).DisplayFormat:='###,###.#0';
   ActfootCabFSC;

end;

procedure TfDeuFSC.FormActivate(Sender: TObject);
begin

  dbdtpFechaSol.Date:=DM1.FechaSys;
  //DM1.CargaDatosReniec(DM1.cdsAso.FieldByName('ASODNI').AsString );
  cargarImaganesDNI;
end;

procedure  TfDeuFSC.cargarImaganesDNI;
begin
//--Ir al servicio de consulta de Reniec en General--//
  IF DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'ACT_RENIEC_MAESTRO')='S' THEN
  Begin
    Try
       Reg :=DM1.ConsultaReniec(DM1.cdsAso.FieldByName('ASODNI').AsString,'000443',DM1.wUsuario,false);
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

procedure TfDeuFSC.FormCreate(Sender: TObject);
begin
 ConFSC;
 ActfootCabFSC
end;

procedure TfDeuFSC.dbgFSCDblClick(Sender: TObject);

begin

   If (DM1.cdsMGrupo.FieldByName('ID_EST_FSC').asstring = '13') OR
      (DM1.cdsMGrupo.FieldByName('ID_EST_FSC').asstring = '04') Then
   Begin
     ShowMessage('Aplicación con el FSC ANULADO');
     Exit;
   End;
   //Detalle del FSC
   DetFSC;
   ActfootCabFSC;
   Try
      fDetalleDevFSC := TfDetalleDevFSC.create(Self);
      fDetalleDevFSC.ShowModal;
   Finally
      fDetalleDevFSC.Free;
   End;
end;




procedure TfDeuFSC.DetFSC;
VAR XSQL:STRING;
begin
 XSQL:='SELECT ASOID,NUM_DEU,COR_COB_DEU,TIP_MOV_DEU,IMP_COB_DEU,USU_COB_DEU,FEC_COB_DEU,HOR_COB_DEU,BANCOID,CCBCOID,CNTFLAG,OFI_CREACION,'+
     //'CASE WHEN (NVL(IMP_EXC_DEV,0)>0) AND (NVL(IMP_EXC_APL,0)>0) THEN IMP_EXC_DEV END DEVOLUCION ,'+
       'CASE WHEN  NVL(IMP_EXC_DEV,0)>0 THEN IMP_EXC_DEV END DEVOLUCION ,'+
       'CASE WHEN NVL(IMP_EXC_APL,0)>0 THEN IMP_EXC_APL END APLICACION ,'+
       'CASE WHEN NVL(IMP_EXC_DEV,0)=0 THEN IMP_COB_DEU END COBRADO ,'+
       'NROOPE,FOPERAC,AREAID,FORPAGID,FORPAGABR,EST_COB_COD,EST_COB_DES,OFI_CREACION,ANO_COB,MES_COB,FEC_CRE_COB_FSC,'+
       'IMP_EXC_DEV,IMP_EXC_APL,IMP_EXC_DEV,NUM_DEV_EXC,OBS_COB_DEU,OFDESNOM '+
       ' FROM '+
       'COB_FSC_PAGOS_AL_FSC A,APO110 B WHERE ASOID='''+Dm1.cdsMGrupo.FieldByName('ASOID').AsString+''' AND NUM_DEU='''+Dm1.cdsMGrupo.FieldByName('NUM_DEU').AsString+''' AND EST_COB_COD NOT IN (''13'',''04'') AND '+
       ' OFI_CREACION=OFDESID(+) '+
       ' ORDER BY COR_COB_DEU ';
 Dm1.cdsDetalle.Close;
 Dm1.cdsDetalle.DataRequest(xsql);
 Dm1.cdsDetalle.Open;
end;

procedure TfDeuFSC.BitSalirClick(Sender: TObject);
begin
Close;
end;

procedure TfDeuFSC.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

end.
//FINAL HPP_201103_CAJ

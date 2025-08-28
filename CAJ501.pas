////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ501.pas
// Formulario              : fRepFPago
// Fecha de Creación       : 01/01/2011
// Autor                   : Hugo Noriega
// Objetivo                : Reporte de Ingresos de Caja
////////////////////////////////////////////////////////////////////////
// HPC_201407_CAJ: Se retira la condición para que no muestre los pagos que han sido devueltos.
// SPP_201405_CAJ: Se realiza el pase a prducción a partir del HPC_201407_CAJ.

unit CAJ501;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, wwdblook, ppDB, ppDBPipe, ppBands,
  ppClass, ppCtrls, ppVar, ppPrnabl, ppCache, ppComm, ppRelatv, ppProd,
  ppReport, wwdbdatetimepicker, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls,
  ppDBBDE, ppStrtch, ppSubRpt, ppEndUsr, ppParameter;

type
  TfRepFPago = class(TForm)
    grbRepfPago: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    LblUsuarios: TLabel;
    DBLUsuarios: TwwDBLookupCombo;
    DBLkOfiDes: TwwDBLookupCombo;
    EdtOfiDes: TEdit;
    lblOfides: TLabel;
    DtpFecFin: TwwDBDateTimePicker;
    DtpFecIni: TwwDBDateTimePicker;
    rgtiping: TRadioGroup;
    btnprocesar: TBitBtn;
    BitSalir: TBitBtn;
    ppBDEPipeline1: TppBDEPipeline;
    ppRepfPago: TppReport;
    ppDesigner1: TppDesigner;
    ppDBRefPago: TppDBPipeline;
    ppParameterList1: TppParameterList;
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
    ppLblUser: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand1: TppSummaryBand;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLabel24: TppLabel;
    ppShape1: TppShape;
    ppLabel25: TppLabel;
    ppShape2: TppShape;
    ppLabel26: TppLabel;
    ppShape3: TppShape;
    ppLabel27: TppLabel;
    ppShape4: TppShape;
    ppLabel28: TppLabel;
    ppShape5: TppShape;
    ppLabel29: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppLine7: TppLine;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppDBCalc5: TppDBCalc;
    ppLine8: TppLine;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppDBCalc6: TppDBCalc;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLine9: TppLine;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText13: TppDBText;
    ppLabel30: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppDBCalc2: TppDBCalc;
    ppLine3: TppLine;
    ppLabel8: TppLabel;
    ppLabel10: TppLabel;
    ppDBCalc4: TppDBCalc;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLine6: TppLine;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppDBText1: TppDBText;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLine1: TppLine;
    ppLine4: TppLine;
    ppLabel23: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppDBCalc1: TppDBCalc;
    ppLine2: TppLine;
    ppLabel7: TppLabel;
    ppLabel9: TppLabel;
    ppLine5: TppLine;
    ppDBCalc3: TppDBCalc;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppRepfPagoXUsr: TppReport;
    ppParameterList2: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppLblTituloXUsr: TppLabel;
    ppLblUserXUsr: TppLabel;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppSummaryBand3: TppSummaryBand;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppLabel45: TppLabel;
    ppShape6: TppShape;
    ppLabel46: TppLabel;
    ppShape7: TppShape;
    ppLabel47: TppLabel;
    ppShape8: TppShape;
    ppLabel48: TppLabel;
    ppShape9: TppShape;
    ppLabel49: TppLabel;
    ppShape10: TppShape;
    ppLabel50: TppLabel;
    ppDetailBand4: TppDetailBand;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppDBText23: TppDBText;
    ppDBText24: TppDBText;
    ppSummaryBand4: TppSummaryBand;
    ppLine10: TppLine;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppDBText25: TppDBText;
    ppLabel51: TppLabel;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppDBCalc7: TppDBCalc;
    ppLine11: TppLine;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppDBCalc8: TppDBCalc;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLine12: TppLine;
    ppGroup5: TppGroup;
    ppGroupHeaderBand5: TppGroupHeaderBand;
    ppDBText26: TppDBText;
    ppLabel56: TppLabel;
    ppLabel57: TppLabel;
    ppLabel58: TppLabel;
    ppLabel59: TppLabel;
    ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLabel62: TppLabel;
    ppGroupFooterBand5: TppGroupFooterBand;
    ppDBCalc9: TppDBCalc;
    ppLine15: TppLine;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppLine16: TppLine;
    ppDBCalc10: TppDBCalc;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
// inicio: HPP_201104_CAJ
    ppDBText28: TppDBText;
    ppShape12: TppShape;
    ppLabel41: TppLabel;
    ppShape11: TppShape;
    ppLabel40: TppLabel;
    ppDBText27: TppDBText;
// fin: HPP_201104_CAJ
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BitSalirClick(Sender: TObject);
    procedure DBLkOfiDesChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure rgtipingClick(Sender: TObject);
    procedure DBLkOfiDesExit(Sender: TObject);
    procedure DtpFecIniExit(Sender: TObject);
  private
    procedure filtrarUsuarios;
    procedure filtrarOfDes;
    function isUsuarioMayorQueUno: boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRepFPago: TfRepFPago;

implementation

uses CAJDM1;

{$R *.dfm}

(******************************************************************************)

procedure TfRepFPago.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End;
end;

(******************************************************************************)

procedure TfRepFPago.BitSalirClick(Sender: TObject);
begin
  Close;
end;

(******************************************************************************)

procedure TfRepFPago.btnprocesarClick(Sender: TObject);
Var
   xSQL, xSql1, xUsuario : String;
begin
  (*  se cambio esto porque salian errores y para el nivel 2 no mostraba el reporte
      el original se coloco al final de este archivo.. *)
  If Length(Trim(EdtOfiDes.Text))=0 Then
     Begin
        MessageDlg('DEBE SELECCIONAR UN ORIGEN !!!', mtError, [mbOk], 0);
        Exit;
     End;

  (*
  If Length(Trim(DBLUsuarios.Text))=0 Then
     Begin
        MessageDlg('DEBE SELECCIONAR UN CAJERO(A) !!!', mtError, [mbOk], 0);
        Exit;
     End;
  *)

// Inicio: HPP_200908_CAJ - por JDCRUZ
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
    // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
    IF (DM1.NivelUsuario(DM1.wUsuario) = 1) And (Length(Trim(DBLUsuarios.Text))=0) THEN
    BEGIN
        MessageDlg('DEBE SELECCIONAR UN CAJERO(A) !!!', mtError, [mbOk], 0);
        Exit;
    END;
// Fin: HPP_200908_CAJ

  Screen.Cursor := crHourGlass;
  DM1.cdsFPago.Close;
  case rgtiping.ItemIndex of

    0 : begin // cuotas
         xSQL := 'SELECT A.USUARIO, ''( ''||A.USUARIO||'' )  ''||B.USERNOM USERNOM, '
                +'       A.CREFPAG, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.CREDOCPAG, '
                +'       SUM(A.CREMTOCOB) AS CREMTOCOB,COUNT(A.USUARIO) REGISTROS '
                +'  FROM CRE310 A, TGE006 B '
                +' WHERE A.CREFPAG BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') '
                +'               AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') ';

          if trim(DBLUsuarios.Text)<>'' then
            xSQL:=xSQL+'   AND A.USUARIO='+QuotedStr(Trim(DBLUsuarios.Text));

         xSQL:=xSQL+' AND A.OFDESID    ='+QuotedStr(Trim(DBLkOfiDes.Text))
                 +'   AND A.FORPAGID   =''02'' '
                 +'   AND A.CREESTID   <>''13'' '
                 +'   AND A.TRANSINTID =''CUO'' '
                 // Inicio: SPP_201405_CAJ
                 // +'   AND A.CREFLAGDEV IS NULL '
                 // Fin: SPP_201405_CAJ
                 +'   AND B.USERID     =A.USUARIO '
                 +' GROUP BY A.USUARIO, B.USERNOM, A.CREFPAG, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.CREDOCPAG '
                 +' ORDER BY A.USUARIO, A.CREFPAG, A.CREDOCPAG';
          DM1.cdsFPago.DataRequest(xSQL);
          DM1.cdsFPago.Open;
          If DM1.cdsFPago.RecordCount > 0 Then
            Begin
              //esto se muestra al final del reporte
              xSql1 := 'SELECT A.USUARIO, B.ASODNI, A.CREFPAG, A.USEID, A.ASOCODMOD, '
// inicio: HPP_201104_CAJ
//                      +'       A.ASOAPENOM, A.CREDOCPAG, A.CREMTOCOB AS MONTOSOL, '
                      +'       A.ASOAPENOM, A.CREDOCPAG, sum(A.CREMTOCOB) AS MONTOSOL, '
// fin: HPP_201104_CAJ
                      +'       A.CREMENANU AS MOTANUL, COUNT(*) REGISTROS'
                      +'  FROM COB901 A, APO201 B, CRE310 C '
                      +' WHERE A.CREFPAG BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') '
                      +'                     AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') ';
                  if trim(DBLUsuarios.Text)<>'' then
                      xSql1:=xSql1+' AND A.USUARIO = '+QuotedStr(Trim(DBLUsuarios.Text));

              xSql1:=xSql1+' AND A.FORPAGID = ''02'' '
                      +'   AND A.CREESTID   = ''13'' '
                      +'   AND A.TRANSINTID = ''CUO'' '
                      +'   AND A.CREFLAGDEV IS NULL '
                      +'   AND A.ASOID      = B.ASOID '
                      +'   AND A.ASOID      = C.ASOID '
                      +'   AND A.CREDID     = C.CREDID'
                      +'   AND A.CRECUOTA   = C.CRECUOTA'
                      +'   AND A.FORPAGID   = C.FORPAGID'
                      +'   AND NVL(C.OFDESID,''01'') ='+QuotedStr(Trim(DBLkOfiDes.Text))
// inicio: HPP_201104_CAJ
//                      +' GROUP BY A.USUARIO, B.ASODNI, A.CREFPAG, A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.CREDOCPAG, A.CREMTOCOB, A.CREMENANU'
                      +' GROUP BY A.USUARIO, B.ASODNI, A.CREFPAG, A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.CREDOCPAG, A.CREMENANU'
// fin: HPP_201104_CAJ
                      +' ORDER BY A.CREFPAG,A.CREDOCPAG';

              DM1.cdsReporte1.Close;
              DM1.cdsReporte1.DataRequest(xSql1);
              DM1.cdsReporte1.Open;
              if DM1.cdsReporte1.RecordCount=0 then
                begin
                   xSQL1 := 'SELECT ''   ''  USUARIO,  '
                           +'       ''        '' ASODNI, '
                           +'       TO_DATE('+QuotedStr(DateToStr(DtpFecIni.Date))+') CREFPAG, '
                           +'       ''          '' USEID, '
                           +'       ''          '' ASOCODMOD, '
                           +'       ''                                                  '' ASOAPENOM, '
                           +'       ''          '' CREDOCPAG, '
                           +'       0.00 MONTOSOL, '
                           +'       ''                                          '' MOTANUL, '
                           +'       0 REGISTROS '
                           +'FROM DUAL';
                   DM1.cdsReporte1.Close;
                   DM1.cdsReporte1.DataRequest(xSql1);
                   DM1.cdsReporte1.Open;
                end;

              ppLblTitulo.Caption := 'COBRANZA EFECTUADA DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date)+'- CUOTAS EN EFECTIVO';
              ppLblUser.Caption := 'ORIGEN DE OPERACIONES : '+Trim(EdtOfiDes.Text);
            End
          Else
            begin
              Screen.Cursor := crDefault;
              MessageDlg('NO EXISTE INFORMACION PARA ESOS CRITERIOS !!!', mtError, [mbOk], 0);
              exit;
            end;
        end;

    1 : begin // aportes
          xSQL:='SELECT A.USUARIO, ''( ''||A.USUARIO||'' )  ''||B.USERNOM USERNOM, '
               +'       A.TRANSFOPE CREFPAG, A.USEID, A.ASOCODMOD, A.ASOAPENOM, '
               +'       A.TRANSNOPE CREDOCPAG, '
               +'       SUM(A.TRANSMTO) AS CREMTOCOB, COUNT(A.USUARIO) REGISTROS '
               +'FROM APO301 A, TGE006 B '
               +'WHERE A.TRANSFOPE >= '+QuotedStr(DateToStr(DtpFecIni.Date))
               +'  AND A.TRANSFOPE <= '+QuotedStr(DateToStr(DtpFecFin.Date));

           if trim(DBLUsuarios.Text)<>'' then
             xSQL:=xSQL+'  AND A.USUARIO='+QuotedStr(Trim(DBLUsuarios.Text));

           xSQL:=xSQL+'  AND A.OFDESID ='+QuotedStr(Trim(DBLkOfiDes.Text))
               +'  AND A.FORPAGOID  = ''02'' '
               +'  AND A.TRANSINTID = ''APO'' '
               +'  AND B.USERID     = A.USUARIO '
               +'GROUP BY A.USUARIO, B.USERNOM, A.TRANSFOPE, A.USEID, A.ASOCODMOD, '
               +'         A.ASOAPENOM, A.TRANSNOPE '
               +'ORDER BY A.USUARIO, A.TRANSFOPE, A.TRANSNOPE ';
          DM1.cdsFPago.DataRequest(xSQL);
          DM1.cdsFPago.Open;

          If DM1.cdsFPago.RecordCount>0 Then
            Begin
              // ESTO SE MUESTRA AL FINAL DEL REPORTE
              xSql1 := 'SELECT A.USUARIO, A.ASOCODMOD, A.ASOAPENOM, B.ASODNI, '
                      +'       A.TRANSMTO MONTOSOL, A.OBSANULA MOTANUL '
                      +'  FROM APO313 A, APO201 B '
                      +' WHERE A.TRANSFOPE >= '+QuotedStr(DtpFecIni.Text)
                      +'   AND A.TRANSFOPE <= '+QuotedStr(DtpFecFin.Text);

                 if trim(DBLUsuarios.Text)<>'' then
                    xSql1:=xSql1 +' AND A.USUARIO = '+QuotedStr(DBLUsuarios.Text);

                    xSql1:=xSql1 +' AND A.OFDESID    = '+QuotedStr(DBLkOfiDes.Text)
                                 +' AND A.FORPAGOID  = ''02'' '
                                 +' AND A.TRANSINTID = ''APO'' '
                                 +' AND A.ASOID      = B.ASOID';
              DM1.cdsReporte1.Close;
              DM1.cdsReporte1.DataRequest(xSql1);
              DM1.cdsReporte1.Open;
              if DM1.cdsReporte1.RecordCount=0 then
              begin
                   xSQL1 := 'SELECT ''    '' USUARIO, '
                           +'       ''          '' ASOCODMOD, '
                           +'       ''                                                            '' ASOAPENOM, '
                           +'       ''        '' ASODNI, '
                           +'       0.00 MONTOSOL, '
                           +'       ''                                                            '' MOTANUL '
                           +'FROM DUAL';
                   DM1.cdsReporte1.Close;
                   DM1.cdsReporte1.DataRequest(xSql1);
                   DM1.cdsReporte1.Open;
              end;

              ppLblTitulo.Caption := 'COBRANZA EFECTUADA DEL '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date)+'-  APORTES EN EFECTIVO';
              ppLblUser.Caption := 'ORIGEN DE OPERACIONES : '+Trim(EdtOfiDes.Text);
            end
          else
            MessageDlg('NO EXISTE INFORMACION PARA ESOS CRITERIOS !!!', mtError, [mbOk], 0);
        end;

//INICIAL HPC-2011-001_CAJ
//OPCION PARA FILTRAR LOS DATOS DE INGRESOS POR DEVOLUCION AL FSC PARA MOSTRRA REPORTE
    2 : begin // Devolucion al FSC

         xSQL := 'SELECT A.USU_COB_DEU USUARIO, ''( ''||A.USU_COB_DEU||'' )  ''||B.USERNOM USERNOM, '
                +'       A.FOPERAC CREFPAG, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE CREDOCPAG, '
                +'       SUM(A.IMP_COB_DEU) AS CREMTOCOB,COUNT(A.USU_COB_DEU) REGISTROS '
                +'  FROM COB_FSC_PAGOS_AL_FSC A, TGE006 B '
                +' WHERE A.FOPERAC BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') '
                +'                    AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') ';

          if trim(DBLUsuarios.Text)<>'' then
            xSQL:=xSQL+'   AND A.USU_COB_DEU='+QuotedStr(Trim(DBLUsuarios.Text));

         xSQL:=xSQL+' AND A.OFI_CREACION    ='+QuotedStr(Trim(DBLkOfiDes.Text))
                 +'   AND A.FORPAGID   =''02'' '
                 +'   AND A.EST_COB_COD   <>''13'' '
                 +'   AND A.TIP_MOV_DEU  IN (''COB'',''EXC'') '
                 // Inicio: SPP_201405_CAJ
                 // +' AND A.NUM_DEV_EXC IS NULL'
                 // Fin: SPP_201405_CAJ
                 +'   AND B.USERID     =A.USU_COB_DEU '
                 +' GROUP BY A.USU_COB_DEU, B.USERNOM, A.FOPERAC, A.USEID, A.ASOCODMOD, A.ASOAPENOM, A.NROOPE '
                 +' ORDER BY A.USU_COB_DEU, A.FOPERAC, A.NROOPE';
          DM1.cdsFPago.DataRequest(xSQL);
          DM1.cdsFPago.Open;
          If DM1.cdsFPago.RecordCount > 0 Then
            Begin
              //esto se muestra al final del reporte
               xSql1 := 'SELECT A.USU_COB_DEU USUARIO, B.ASODNI, A.FOPERAC CREFPAG, A.USEID, A.ASOCODMOD, '
                      +'       A.ASOAPENOM, A.NROOPE CREDOCPAG, A.IMP_COB_DEU AS MONTOSOL, '
                      +'       A.OBS_COB_ANU AS MOTANUL, COUNT(*) REGISTROS'
                      +'  FROM COB_FSC_PAGOS_AL_FSC A, APO201 B '
                      +' WHERE A.FOPERAC BETWEEN To_Date('+QuotedStr(DateToStr(DtpFecIni.Date))+',''dd/mm/yyyy'') '
                      +'                     AND To_Date('+QuotedStr(DateToStr(DtpFecFin.Date))+',''dd/mm/yyyy'') ';
                  if trim(DBLUsuarios.Text)<>'' then
                      xSql1:=xSql1+' AND A.USU_COB_DEU = '+QuotedStr(Trim(DBLUsuarios.Text));

              xSql1:=xSql1+' AND A.FORPAGID = ''02'' '
                      +'   AND A.EST_COB_COD   = ''13'' '
                      +'   AND A.TIP_MOV_DEU IN (''COB'',''EXC'') '
                      +'   AND A.NUM_DEV_EXC IS  NULL '
                      +'   AND A.ASOID      = B.ASOID '
                      +'   AND NVL(A.OFI_CREACION,''01'') ='+QuotedStr(Trim(DBLkOfiDes.Text))
                      +' GROUP BY A.USU_COB_DEU, B.ASODNI, A.FOPERAC, A.USEID,A.ASOCODMOD,A.ASOAPENOM,A.NROOPE, A.IMP_COB_DEU, A.OBS_COB_ANU'
                      +' ORDER BY A.FOPERAC,A.NROOPE';

              DM1.cdsReporte1.Close;
              DM1.cdsReporte1.DataRequest(xSql1);
              DM1.cdsReporte1.Open;
              if DM1.cdsReporte1.RecordCount=0 then
                begin
                   xSQL1 := 'SELECT ''   ''  USUARIO,  '
                           +'       ''        '' ASODNI, '
                           +'       TO_DATE('+QuotedStr(DateToStr(DtpFecIni.Date))+') CREFPAG, '
                           +'       ''          '' USEID, '
                           +'       ''          '' ASOCODMOD, '
                           +'       ''                                                  '' ASOAPENOM, '
                           +'       ''          '' CREDOCPAG, '
                           +'       0.00 MONTOSOL, '
                           +'       ''                                          '' MOTANUL, '
                           +'       0 REGISTROS '
                           +'FROM DUAL';
                   DM1.cdsReporte1.Close;
                   DM1.cdsReporte1.DataRequest(xSql1);
                   DM1.cdsReporte1.Open;
                end;

              ppLblTitulo.Caption := 'COBRANZA EFECTUADA POR DEVOLUCION AL FSC '+DateToStr(DtpFecIni.Date)+' AL '+DateToStr(DtpFecFin.Date)+'- CUOTAS EN EFECTIVO';
              ppLblUser.Caption := 'ORIGEN DE OPERACIONES : '+Trim(EdtOfiDes.Text);
            End
          Else
            begin
              Screen.Cursor := crDefault;
              MessageDlg('NO EXISTE INFORMACION PARA ESOS CRITERIOS !!!', mtError, [mbOk], 0);
              exit;
            end;
        end;
//FINAL HPC-2011-001_CAJ



  end;
  ppLblTituloXUsr.Caption:=ppLblTitulo.Caption;
  ppLblUserXUsr.Caption:=ppLblUser.Caption;

  if trim(DBLUsuarios.Text)<>'' then
    begin
      ppRepfPagoXUsr.Print;
      ppRepfPagoXUsr.Cancel;
    end
  else
    begin
      ppRepfPago.Print;
      ppRepfPago.Cancel;
    end;

  Screen.Cursor := crDefault;
end;

(******************************************************************************)

procedure TfRepFPago.DBLkOfiDesChange(Sender: TObject);
begin
   If DM1.cdsQry6.Locate('OFDESID',VarArrayof([DBLkOfiDes.Text]),[]) then
       EdtOfiDes.Text  := DM1.cdsQry6.fieldbyname('OFDESNOM').AsString
   else
      EdtOfiDes.Text  :='';
end;

(******************************************************************************)
function TfRepFPago.isUsuarioMayorQueUno():boolean;
begin
    Result:=(DM1.NivelUsuario(DM1.wUsuario) > 1) And (DM1.xOfiDes='01');
end;
(******************************************************************************)

procedure TfRepFPago.FormCreate(Sender: TObject);
var xSQL:String;
begin
    DtpFecIni.Date := DM1.FechaSys;
    DtpFecFin.Date := DM1.FechaSys;
// Inicio: HPP_200908_CAJ - por JDCRUZ
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
    // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
    (*
    If not isUsuarioMayorQueUno() Then
      begin
         DBLUsuarios.Text:=DM1.wUsuario;
         DBLUsuarios.Enabled := False;
      end;
    *)
    DBLkOfiDes.enabled:= false;
    DBLUsuarios.Enabled := False;
    if ((DM1.NivelUsuario(DM1.wUsuario) = 3)
         OR ((DM1.NivelUsuario(DM1.wUsuario) = 2)
              AND (DM1.xOfiDes='01'))) then
    begin
       DBLkOfiDes.enabled:= true;
       DBLUsuarios.Enabled := true;
    end
    else if ((DM1.NivelUsuario(DM1.wUsuario) = 2)AND (DM1.xOfiDes<>'01') ) then
    begin
       DBLUsuarios.Enabled := true;
    end
    else IF (DM1.NivelUsuario(DM1.wUsuario) = 1) then
    begin
         DBLkOfiDes.enabled:= true;
         DBLUsuarios.Text:=DM1.wUsuario;
    end;
// Fin: HPP_200908_CAJ

   filtrarOfDes();
end;

(******************************************************************************)
procedure TfRepFPago.filtrarOfDes;
VAR xSQL:STRING;
begin

// Inicio: HPP_200908_CAJ - por JDCRUZ
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
    // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
    (*
       if isUsuarioMayorQueUno then
          begin
            DBLUsuarios.Text:='';
            // PARA Q NO SALGA ERROR CUANDO ESTA CERRADO EL CLIENTDATASET
            DM1.cdsCtasBco.Close;
            DM1.cdsCtasBco.DataRequest('SELECT '' '' USERID FROM DUAL WHERE 1=2');
            DM1.cdsCtasBco.Open;
          end;
       DBLkOfiDes.Enabled:=false;
    *)

       DM1.cdsQry6.Close;
       case rgtiping.ItemIndex of
            0 : begin   // CUOTAS

                  (*
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES, '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM CRE310 '
                       +'          WHERE (CREFPAG BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                             AND '+QuotedStr(DtpFecFin.Text)+') ';

                       if not isUsuarioMayorQueUno then
                         xSQL:=xSQL+'AND USUARIO = '+QuotedStr(trim(DBLUsuarios.Text));

                  xSQL:=xSQL+'       AND FORPAGID = ''02'' '
                       +'            AND CREESTID NOT IN (''04'', ''13'', ''99'')'
                       +'            AND TRANSINTID=''CUO'' '
                       +'            AND CREFLAGDEV IS NULL '
                       +'            AND OFDESID IS NOT NULL '
                       +'        ) OFDES_CUO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_CUO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';
                       *)

                if ((DM1.NivelUsuario(DM1.wUsuario) = 3)
                     OR ((DM1.NivelUsuario(DM1.wUsuario) = 2)
                          AND (DM1.xOfiDes='01'))) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES, '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM CRE310 '
                       +'          WHERE (CREFPAG BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                       +'            AND FORPAGID = ''02'' '
                       +'            AND CREESTID NOT IN (''04'', ''13'', ''99'')'
                       +'            AND TRANSINTID=''CUO'' '
                       +'            AND CREFLAGDEV IS NULL '
                       +'            AND OFDESID IS NOT NULL '
                       +'        ) OFDES_CUO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_CUO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';
                end
                ELSE if ((DM1.NivelUsuario(DM1.wUsuario) = 2)AND (DM1.xOfiDes<>'01') ) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES '
                       +' WHERE OFDES.OFDESID='+QuotedStr(DM1.xOfiDes);
                end
                ELSE IF (DM1.NivelUsuario(DM1.wUsuario) = 1) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES, '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM CRE310 '
                       +'          WHERE (CREFPAG BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                       +'            AND USUARIO = '+QuotedStr(trim(DBLUsuarios.Text))
                       +'            AND FORPAGID = ''02'' '
                       +'            AND CREESTID NOT IN (''04'', ''13'', ''99'')'
                       +'            AND TRANSINTID=''CUO'' '
                       +'            AND CREFLAGDEV IS NULL '
                       +'            AND OFDESID IS NOT NULL '
                       +'        ) OFDES_CUO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_CUO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';

                end


                end;
            1 : begin  // APORTES
                  (*
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES,  '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM APO301 '
                       +'          WHERE FORPAGOID=''02'' '
                       +'            AND TRANSINTID = ''APO'' ';

                       if not isUsuarioMayorQueUno then
                         xSQL:=xSQL+'AND USUARIO = '+QuotedStr(trim(DBLUsuarios.Text));

                  xSQL:=xSQL+'       AND (TRANSFOPE BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                              AND '+QuotedStr(DtpFecFin.Text) +') '
                       +'            AND OFDESID IS NOT NULL '
                       +'         ) OFDES_APO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_APO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';

                    *)

                if ((DM1.NivelUsuario(DM1.wUsuario) = 3)
                      OR ((DM1.NivelUsuario(DM1.wUsuario) = 2)
                           AND (DM1.xOfiDes='01'))) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES,  '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM APO301 '
                       +'          WHERE FORPAGOID=''02'' '
                       +'            AND TRANSINTID = ''APO'' '
                       +'            AND (TRANSFOPE BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                               AND '+QuotedStr(DtpFecFin.Text) +') '
                       +'            AND OFDESID IS NOT NULL '
                       +'         ) OFDES_APO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_APO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';
                end
                ELSE if ((DM1.NivelUsuario(DM1.wUsuario) = 2)AND (DM1.xOfiDes<>'01') ) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES  '
                       +' WHERE OFDES.OFDESID='+QuotedStr(DM1.xOfiDes);
                end
                ELSE IF (DM1.NivelUsuario(DM1.wUsuario) = 1) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES,  '
                       +'       (SELECT DISTINCT OFDESID '
                       +'           FROM APO301 '
                       +'          WHERE FORPAGOID=''02'' '
                       +'            AND TRANSINTID = ''APO'' '
                       +'            AND USUARIO = '+QuotedStr(trim(DBLUsuarios.Text))
                       +'            AND (TRANSFOPE BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                              AND '+QuotedStr(DtpFecFin.Text) +') '
                       +'            AND OFDESID IS NOT NULL '
                       +'         ) OFDES_APO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_APO.OFDESID '
                       +' ORDER BY OFDES.OFDESID';

                end

                end;

           //INICIAL HPP_201103_CAJ
           //OPCION PARA FILTRAR LOS PAGOS DE DEVOLUCION AL FSC
            2 : begin   // DEVOLUCIONES AL FSC

                if ((DM1.NivelUsuario(DM1.wUsuario) = 3) OR ((DM1.NivelUsuario(DM1.wUsuario) = 2)  AND (DM1.xOfiDes='01'))) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES, '
                       +'       (SELECT DISTINCT OFI_CREACION '
                       +'           FROM COB_FSC_PAGOS_AL_FSC '
                       +'          WHERE (FOPERAC BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                       +'            AND FORPAGID = ''02'' '
                       +'            AND EST_COB_COD NOT IN (''04'', ''13'', ''99'')'
                       +'            AND TIP_MOV_DEU IN (''COB'',''EXC'') '
                       +'            AND NUM_DEV_EXC IS NULL '
                       +'            AND OFI_CREACION IS NOT NULL '
                       +'        ) OFDES_CUO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_CUO.OFI_CREACION '
                       +' ORDER BY OFDES.OFDESID';
                end
                ELSE if ((DM1.NivelUsuario(DM1.wUsuario) = 2)AND (DM1.xOfiDes<>'01') ) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES '
                       +' WHERE OFDES.OFDESID='+QuotedStr(DM1.xOfiDes);
                end
                ELSE IF (DM1.NivelUsuario(DM1.wUsuario) = 1) then
                begin
                  xSQL:='SELECT OFDES.OFDESID, OFDES.OFDESNOM '
                       +'  FROM APO110 OFDES, '
                       +'       (SELECT DISTINCT OFI_CREACION '
                       +'           FROM COB_FSC_PAGOS_AL_FSC '
                       +'          WHERE (FOPERAC BETWEEN '+QuotedStr(DtpFecIni.Text)
                       +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                       +'            AND USU_COB_DEU = '+QuotedStr(trim(DBLUsuarios.Text))
                       +'            AND FORPAGID = ''02'' '
                       +'            AND EST_COB_COD NOT IN (''04'', ''13'', ''99'')'
                       +'            AND TIP_MOV_DEU IN (''COB'',''EXC'') '
                         +'          AND NUM_DEV_EXC IS NULL '
                       +'            AND OFI_CREACION IS NOT NULL '
                       +'        ) OFDES_CUO '
                       +' WHERE SUBSTR(OFDES.OFDESID, 1, 1) <> ''M'' '
                       +'   AND OFDES.OFDESID = OFDES_CUO.OFI_CREACION '
                       +' ORDER BY OFDES.OFDESID';

                end

               END;

          //FINAL HPP_201103_CAJ

       end;
       Screen.Cursor:=crHourGlass;
       DM1.cdsQry6.DataRequest(xSQL);
       DM1.cdsQry6.Open;
       Screen.Cursor:=crDefault;

       if (DM1.cdsQry6.RecordCount<=0) then
         begin
           lblOfides.Caption:='No existen desembolsos en Oficinas';
           lblOfides.Font.Color:=clRed;
         end
       else
         begin
           lblOfides.Caption:='Origen de desembolso';
           lblOfides.Font.Color:=clWindowText;
           DBLkOfiDes.Text:=DM1.cdsQry6.fieldbyname('OFDESID').AsString;
           DBLkOfiDesChange(DBLkOfiDes);
           DBLkOfiDesExit(DBLkOfiDes);
         end
// Fin: HPP_200908_CAJ

end;

(******************************************************************************)

procedure TfRepFPago.filtrarUsuarios();
VAR xSQL:STRING;
begin
    DM1.cdsCtasBco.Close;
    case rgtiping.ItemIndex of
            0 : begin   // CUOTAS
                xSQL:='SELECT A.USERID USERID '
                     +'  FROM CAJ_NIV_AUT_USU A,TGE006 B '
                     +' WHERE A.USERID=B.USERID '
                     +'   AND B.USERID IN '
                     +'       (SELECT DISTINCT USUARIO '
                     +'           FROM CRE310 '
                     +'          WHERE (CREFPAG BETWEEN '+QuotedStr(DtpFecIni.Text)
                     +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                     +'            AND OFDESID  = '+QuotedStr(DBLkOfiDes.Text)
                     +'            AND FORPAGID = ''02'' '
                     +'            AND CREESTID NOT IN (''04'', ''13'', ''99'') '
                     +'            AND TRANSINTID=''CUO'' '
                     +'            AND CREFLAGDEV IS NULL '
                     +'        )  '
                     +' ORDER BY USERID';
                end;
            1 : begin  // APORTES
                xSQL:='SELECT A.USERID USERID '
                     +'  FROM CAJ_NIV_AUT_USU A,TGE006 B '
                     +' WHERE A.USERID=B.USERID '
                     +'   AND B.USERID IN '
                     +'       (SELECT DISTINCT USUARIO '
                     +'           FROM APO301 '
                     +'          WHERE TRANSINTID = ''APO'' '
                     +'            AND FORPAGOID=''02'' '
                     +'            AND OFDESID ='+QuotedStr(DBLkOfiDes.Text)
                     +'            AND TRANSFOPE BETWEEN '+QuotedStr(DtpFecIni.Text)
                     +'                              AND '+QuotedStr(DtpFecFin.Text)+')  '
//INICIAL HPC-2011-001_CAJ
//FILTA LOS USUARIO SEGUN LOS PAGOS DE DEVOLUCION AL FSC
                     +' ORDER BY USERID';
                end;
            2 : begin  // DEVOLUCION AL FSC
                xSQL:='SELECT A.USERID USERID '
                     +'  FROM CAJ_NIV_AUT_USU A,TGE006 B '
                     +' WHERE A.USERID=B.USERID '
                     +'   AND B.USERID IN '
                     +'       (SELECT DISTINCT USU_COB_DEU '
                     +'           FROM COB_FSC_PAGOS_AL_FSC '
                     +'          WHERE (FOPERAC BETWEEN '+QuotedStr(DtpFecIni.Text)
                     +'                             AND '+QuotedStr(DtpFecFin.Text)+') '
                     +'            AND OFI_CREACION  = '+QuotedStr(DBLkOfiDes.Text)
                     +'            AND FORPAGID = ''02'' '
                     +'            AND EST_COB_COD NOT IN (''04'', ''13'', ''99'') '
                     +'            AND TIP_MOV_DEU IN (''COB'',''EXC'') '
                     +'            AND NUM_DEV_EXC IS NULL '
                     +'        )  '
                     +' ORDER BY USERID';
                end;
//FINAL HPC-2011-001_CAJ
    end;
    Screen.Cursor:=crHourGlass;
    DM1.cdsCtasBco.DataRequest(xSQL);
    DM1.cdsCtasBco.Open;
    Screen.Cursor:=crDefault;
    if DM1.cdsCtasBco.RecordCount<=0 then
      begin
         LblUsuarios.Caption:='No existen Usuarios para esas Fechas';
         LblUsuarios.Font.Color:=clRed;
      end
    else
      begin
         LblUsuarios.Caption:='Usuarios';
         LblUsuarios.Font.Color:=clWindowText;
      end
end;

(******************************************************************************)
procedure TfRepFPago.DtpFecIniExit(Sender: TObject);
begin
    filtrarOfDes();
end;

(******************************************************************************)
procedure TfRepFPago.rgtipingClick(Sender: TObject);
begin
    filtrarOfDes();
end;

(******************************************************************************)

procedure TfRepFPago.DBLkOfiDesExit(Sender: TObject);
begin
// Inicio: HPP_200908_CAJ - por JDCRUZ
// MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
    // PERMITIR ACCESO AL NIVEL 2 DE CAJA (SOLO PODRA VER LA INFORMACION DE SU ORIGEN DE OPERACIONES-NIVEL 2 DE LIMA, PUEDE VER TODO, AL IGUAL QUE NIVEL3)
    (*
    if (trim(DBLkOfiDes.Text)<>'') and isUsuarioMayorQueUno then
      filtrarUsuarios();
    *)
     if (trim(DBLkOfiDes.Text)<>'') and (DM1.NivelUsuario(DM1.wUsuario) >= 2) then
      filtrarUsuarios();
// Fin: HPP_200908_CAJ
end;


end.


Unit CAJ401;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ401.pas
// Formulario              : fDesEfe
// Fecha de Creación       :
// Autor                   : Hugo Noriega
// Objetivo                : Egresos de caja
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPP_00002_CAJ  Modificación - Eduardo Alva - Pase
// HPP_200902_CAJ
// HPP_200906_CAJ F2 - SAR 2009-0470 - DAD-JD-2009-0101: JUVER DE LA CRUZ
//           Fecha : 11/06/2009
//           Se agregó un IF antes de invocar a la función DM1.ControlaEfectivo
//           Se restringió la anulación de desembolso y anulación de cuotas sólo para Nivel 3

// HPP_200908_CAJ por JDCRUZ
//          MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137
//          CUANDO SE DESEMBOLSABA EFECTIVO Y LUEGO SE INTENTABA COBRAR UNA CUOTA, SALIA EL MENSAJE "Field CCBCOID not found"

// HPP_200911_CAJ por JDCRUZ
//             se retiro timer porque está en desuso
//          Memorándum 051-2009-DM-CB - SAR2009-0969 - DAD-JD-2009-0173
//             se modificó el if porque hacia una comparacion a un clientdataset equivocado

// HPP_201001_CAJ por JDCRUZ
//          SAR-2010-0098 - DAD-JD-2010-0005-CAJ
//          SOLICITUD DE JSANCHEZ: BLOQUEAR A LOS CAJEROS DE NIVEL UNO QUE TIENEN ACCESO A CREDITOS
//          NO PUEDEN DESEMBOLSAR
// HPP_201002_CAJ por JDCRUZ
//          AJUSTE DEL PASE ANTERIOR

// HPP_201003_CAJ por JCARBONEL
//          Informe 063-2009-DM-EPS - SAR-2009-0890 - DAD-JD-2009-0173
//          VALIDAR FALLECIDOS
// HPP_201108_CAJ : 10/05/2011   DAF-2011-042-COB
// HPC_201204_CAJ : No considera <<bloqueo de componentes cuando tiene acceso a módulo de Créditos>>
//                  para Nivel 3
// DPP_201205_CAJ : Se realiza el pase a producción a partir del pase HPC_201204_CAJ
// HPC_201304_CAJ : Habilitar opción de anulación de desembolsos en efectivo a nivel nacional
// SPP_201304_CAJ : Se realiza el pase a producción a partir del documento HPC_201304_CAJ
// HPC_201404_CAJ : Cierres de Operaciones diarios a cajeros de Ofides.
// SPP_201403_CAJ : Cambios de acuerdo a los documentos HPC_201404 y HPC_201405.
// HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201904_CAJ    : Añadir Auditoria de Creditos
// HPC_201905_CAJ    : Corregir error al desembolsar Crédito en Efectivo
// CAJ_202201_HPC : Mejoras en el modulo de Caja  
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, fcButton, fcImgBtn,
   fcShapeBtn, ExtCtrls, wwdbdatetimepicker, Db, ppBands, ppVar, ppPrnabl,
   ppClass, ppCtrls, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDB,
   ppDBPipe, Buttons, ComCtrls, Mask, wwdbedit;

Type
   TfDesEfe = Class(TForm)
      gpbPAgos: TGroupBox;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      dbgPAgos: TwwDBGrid;
      TabSheet2: TTabSheet;
      dbgPagosDev: TwwDBGrid;
      TabSheet3: TTabSheet;
      dbgPagosDevApo: TwwDBGrid;
      rdgEstAso: TRadioGroup;
      rdgEstDes: TRadioGroup;
      grpFecDes: TGroupBox;
      dbdtFecOtorga: TwwDBDateTimePicker;
      Z2sbtnMstReg: TfcShapeBtn;
      grpBusAso: TGroupBox;
      z2bbtnBuscar: TfcShapeBtn;
      edtBuscar: TEdit;
      grbSrb000: TGroupBox;
      Label1: TLabel;
      Label2: TLabel;
      bitGrabar: TfcShapeBtn;
      DtpFecPag: TwwDBDateTimePicker;
      EdtDocPag: TEdit;
      BitMaxMon: TBitBtn;
      BitCajeros: TfcShapeBtn;
      z2bbtnAnula: TfcShapeBtn;
      BitConciliar: TBitBtn;
      z2bbtnValImp: TfcShapeBtn;
      z2bbtnSalir: TfcShapeBtn;
      Timer1: TTimer;
      pnlMaxMto: TPanel;
      BitClose: TfcShapeBtn;
      GroupBox2: TGroupBox;
      dtgMaxMot: TwwDBGrid;
      StaticText2: TStaticText;
      PanGrabar: TPanel;
      Label4: TLabel;
      Label5: TLabel;
      dbeMtoOto: TwwDBEdit;
      BitSave: TfcShapeBtn;
      rdbApeNom: TRadioButton;
      rdbDni: TRadioButton;
      shpBuscar: TShape;
      EdtBusqueda: TEdit;
      BitBuscar: TfcShapeBtn;
      lblRegistros: TLabel;
      TabSheet4: TTabSheet;
      dbgPagosDevExcFSC: TwwDBGrid;
//INICIO CAJ_202201_HPC
      // botón crear la forma de reimpresión de recibos
      fcsreirecefe: TfcShapeBtn;
//FIN CAJ_202201_HPC
      Procedure z2bbtnSalirClick(Sender: TObject);
      Procedure Z2sbtnMstRegClick(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure PageControl1Change(Sender: TObject);
      Procedure BitBuscarClick(Sender: TObject);
      Procedure BitSaveClick(Sender: TObject);
      Procedure BitCloseClick(Sender: TObject);
      Procedure dtgMaxMotDblClick(Sender: TObject);
      Procedure dbgPAgosDblClick(Sender: TObject);
      Procedure dbgPAgosDrawDataCell(Sender: TObject; Const Rect: TRect;
         Field: TField; State: TGridDrawState);
      Procedure Timer1Timer(Sender: TObject);
      Procedure rdbApeNomClick(Sender: TObject);
      Procedure rdbDniClick(Sender: TObject);
      Procedure dbgPagosDevDrawDataCell(Sender: TObject; Const Rect: TRect;
         Field: TField; State: TGridDrawState);
      Procedure dbgPagosDevApoDrawDataCell(Sender: TObject;
         Const Rect: TRect; Field: TField; State: TGridDrawState);
      Procedure dbeMtoOtoExit(Sender: TObject);
      Procedure dbeMtoOtoKeyPress(Sender: TObject; Var Key: Char);
      Procedure dbgPagosDevDblClick(Sender: TObject);
      Procedure dbgPagosDevApoDblClick(Sender: TObject);
      Procedure rdgEstDesClick(Sender: TObject);
      Procedure BitMaxMonClick(Sender: TObject);
      Procedure BitCajerosClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure FormCreate(Sender: TObject);
      Procedure edtBuscarChange(Sender: TObject);
      Procedure edtBuscarKeyPress(Sender: TObject; Var Key: Char);
      Procedure EdtDocPagExit(Sender: TObject);
      Procedure bitGrabarClick(Sender: TObject);
      Procedure z2bbtnAnulaClick(Sender: TObject);
      Procedure BitConciliarClick(Sender: TObject);
      Procedure z2bbtnValImpClick(Sender: TObject);
      Procedure BitPrintClick(Sender: TObject);
      Procedure lblRegistrosClick(Sender: TObject);
      Procedure rdgEstAsoClick(Sender: TObject);
      Procedure dbgPagosDevExcFSCDblClick(Sender: TObject);
      Procedure dbgPagosDevExcFSCDrawDataCell(Sender: TObject;
         Const Rect: TRect; Field: TField; State: TGridDrawState);
//INICIO CAJ_202201_HPC
      // Procedimiento para ejecutar la creación de la forma de reimpresión de recibos efectivos
      procedure fcsreirecefeClick(Sender: TObject);
//FIN CAJ_202201_HPC
   Private
    { Private declarations }
      Procedure GrabaDesembolso;
      Procedure GrabaDesembolsoDev;
      Procedure GrabaDesembolsoDevApo;
      Procedure GrabaDesembolsoDevExcFsc;
      Procedure GrabaLog(xCodSec, xIdAgp: String);
   Public
    { Public declarations }
      xASODNI:String;
      Procedure MstDesembolso(xTipAso, xOfiDes: String; xMst: Integer);
      Procedure MstDesembolsoEfe(xTipAso, xOfiDes, xTp: String; xMst: Integer);
      Procedure MstDesembolsoDev(xTipAso, xOfiDes: String; xMst: Integer);
      Procedure MstDesembolsoDevApo(xTipAso, xOfiDes: String; xMst: Integer);
      Procedure MstDesembolsoDevExcFSC(xTipAso, xOfiDes: String; xMst: Integer);
      Function TotMstDesembolso(xTipAso, xOfiDes: String; xMst: Integer): Int64;

   End;

Var
   fDesEfe: TfDesEfe;

Implementation
//INICIO CAJ_202201_HPC
// Se añade la unidad CAJ401G
Uses CAJDM1, CAJ401a, CAJ401b, CAJ201e, CAJ401c, CAJ401d, CAJ401e, CAJ402,
  CAJ401G;
//FIN CAJ_202201_HPC
{$R *.dfm}

Procedure TfDesEfe.MstDesembolso(xTipAso, xOfiDes: String; xMst: Integer);
Var
   xSQL: String;
   xNumOfi: Integer;
   xMonOfi: Currency;
Begin
   xMonOfi := 0;
   xNumOfi := 0;
   Case xMst Of
      0: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND (FLGDES IS NULL OR FLGDES=''E'') ORDER BY ASOAPENOM';
      1: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND FLGDES=''S''  ORDER BY ASOAPENOM';
      2: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' ORDER BY ASOAPENOM';
   End;
   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;
   TNumericField(DM1.cdsHijo.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';
   If DM1.cdsHijo.RecordCount > 0 Then
   Begin
      DM1.cdsHijo.First;
      While Not DM1.cdsHijo.Eof Do
      Begin
         xNumOfi := xNumOfi + 1;
         xMonOfi := xMonOfi + DM1.cdsHijo.FieldByName('MONTOSOL').AsCurrency;
         DM1.cdsHijo.Next
      End;
   End;
   Case xMst Of
      0: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Prestamos Por Desembolsar : ';
      1: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Prestamos Desembolsados : ';
      2: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Todos Los Prestamos : ';
   End;
   dbgPAgos.ColumnByName('ASODNI').FooterValue := DM1.StrSpace(FormatFloat('###,##0', xNumOfi), 10);
   dbgPAgos.ColumnByName('MONTOSOL').FooterValue := FormatFloat('###,###.#0', xMonOfi);

End;

Procedure TfDesEfe.MstDesembolsoDev(xTipAso, xOfiDes: String; xMst: Integer);
Var
   xSQL: String;
   xNumOfi: Integer;
   xMonOfi: Currency;
   xbusqueda: String;
Begin
   xbusqueda := '';
   If Trim(EdtBusqueda.Text) <> '' Then
      xbusqueda := ' AND ASODNI = ' + QuotedStr(Trim(EdtBusqueda.Text));

   Case xMst Of
      0: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,'
         + '       DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,ASOFECDEV CREFOTORG,'
            + '       ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP '
            + '  FROM DES_DEV_EFE '
            + ' WHERE ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND'
            + '       ASOFECDEV = ' + QuotedStr(dbdtFecOtorga.Text) + ' AND'
            + '       CODOFI    = ' + QuotedStr(xOfiDes) + ' AND '
            + '       (FLGDES IS NULL OR FLGDES=''E'')' + xbusqueda + ' ORDER BY ASOAPENOM';
      1: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,'
         + '       DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,ASOFECDEV CREFOTORG,'
            + '       ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP '
            + '  FROM DES_DEV_EFE '
            + ' WHERE ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND'
            + '       ASOFECDEV = ' + QuotedStr(dbdtFecOtorga.Text) + ' AND '
            + '       CODOFI    = ' + QuotedStr(xOfiDes) + ' AND '
            + '       FLGDES    = ''S'' ' + xbusqueda + ' ORDER BY ASOAPENOM';
      2: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,'
         + '       DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,ASOFECDEV CREFOTORG,'
            + '       ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP '
            + '  FROM DES_DEV_EFE '
            + ' WHERE ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND'
            + '       ASOFECDEV = ' + QuotedStr(dbdtFecOtorga.Text) + ' AND'
            + '       CODOFI    = ' + QuotedStr(xOfiDes) + ' ' + xbusqueda + ' ORDER BY ASOAPENOM';
   End;

   DM1.cdsProvin.Close;
   DM1.cdsProvin.DataRequest(xSQL);
   DM1.cdsProvin.Open;

   TNumericField(DM1.cdsProvin.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';
   DM1.cdsProvin.First;
   While Not DM1.cdsProvin.Eof Do
   Begin
      xNumOfi := xNumOfi + 1;
      xMonOfi := xMonOfi + DM1.cdsProvin.FieldByName('MONTOSOL').AsCurrency;
      DM1.cdsProvin.Next
   End;
   Case xMst Of
      0: dbgPagosDev.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones por Desembolsar : ';
      1: dbgPagosDev.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones Desembolsados : ';
      2: dbgPagosDev.ColumnByName('ASOAPENOM').FooterValue := 'Todas Las Devoluciones : ';
   End;
   dbgPagosDev.ColumnByName('ASODNI').FooterValue := DM1.StrSpace(FormatFloat('###,##0', xNumOfi), 10);
   dbgPagosDev.ColumnByName('MONTOSOL').FooterValue := FormatFloat('###,###.#0', xMonOfi);
End;

Procedure TfDesEfe.MstDesembolsoDevApo(xTipAso, xOfiDes: String; xMst: Integer);
Var
   xSQL: String;
   xNumOfi: Integer;
   xMonOfi: Currency;
   xbusqueda: String;
Begin
   If Trim(EdtBusqueda.Text) <> '' Then
      xbusqueda := ' AND ASODNI = ' + QuotedStr(Trim(EdtBusqueda.Text));

   Case xMst Of
      0: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'DES_DEV_APO_EFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND (FLGDES IS NULL OR FLGDES=''E'') ' + xbusqueda + ' ORDER BY ASOAPENOM';
      1: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'DES_DEV_APO_EFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND FLGDES=''S'' ' + xbusqueda + ' ORDER BY ASOAPENOM';
      2: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'DES_DEV_APO_EFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' ' + xbusqueda + ' ORDER BY ASOAPENOM';
   End;

   DM1.cdsProf.Close;
   DM1.cdsProf.DataRequest(xSQL);
   DM1.cdsProf.Open;
   dbgPagosDevApo.DataSource := dm1.dsProf;
   TNumericField(DM1.cdsProf.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';

   DM1.cdsProf.First;
   While Not DM1.cdsProf.Eof Do
   Begin
      xNumOfi := xNumOfi + 1;
      xMonOfi := xMonOfi + DM1.cdsProf.FieldByName('MONTOSOL').AsCurrency;
      DM1.cdsProf.Next
   End;
   Case xMst Of
      0: dbgPagosDevApo.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones por Desembolsar : ';
      1: dbgPagosDevApo.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones Desembolsados : ';
      2: dbgPagosDevApo.ColumnByName('ASOAPENOM').FooterValue := 'Todas Las Devoluciones : ';
   End;
   dbgPagosDevApo.ColumnByName('ASODNI').FooterValue := DM1.StrSpace(FormatFloat('###,##0', xNumOfi), 10);
   dbgPagosDevApo.ColumnByName('MONTOSOL').FooterValue := FormatFloat('###,###.#0', xMonOfi);
End;

Procedure TfDesEfe.MstDesembolsoEfe(xTipAso, xOfiDes, xTp: String; xMst: Integer);
Var
   xSQL, xWhere: String;
   xNumOfi: Integer;
   xMonOfi: Currency;
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   xWhere2 : String;
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
Begin
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   xWhere2:=' AND A.ASOID=B.ASOID(+) AND A.CREDID=B.CREDID(+) AND NVL(AUD_ESTADO,''P'')=''P'' ';
   xMonOfi := 0;
   xNumOfi := 0;
   Case xMst Of
      0:
         Begin
            If DM1.xTp = 'N' Then
            Begin
               xWhere := ' AND A.ASOAPENOM LIKE ' + QuotedStr(Trim(EdtBusqueda.Text) + '%');
            End
            Else
               If DM1.xTp = 'D' Then
               Begin
                  xWhere := ' AND A.ASODNI LIKE ' + QuotedStr(Trim(EdtBusqueda.Text));
               End;
            If (DM1.NivelUsuario(DM1.wUsuario) > 1) And (DM1.xOfiDes = '01') Then
// Inicio  HPC_201905_CAJ    : Corregir error al desembolsar Crédito en Efectivo
               xSQL := 'SELECT A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.ASOTIPID, A.ASOAPENOM, MONTOSOL, MONTODOL, TIPCAMB, '
                  + '       DOCUMENTO, FECPAGO, HORPAGO, A.USUARIO, ANULADO, A.CREDID, A.ASODNI, A.CREFOTORG, A. ASOCODPAGO, '
                  + '       FLGDES, IMPCOM, FECDES, HORDES, CONIMP, CODOFI '
                  + '  FROM DESEFE A, CRE301 B '
                  + ' WHERE A.ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND'
                  + '       A.CREFOTORG = ' + QuotedStr(dbdtFecOtorga.Text) + ' AND'
                  + '       (FLGDES IS NULL OR FLGDES=''E'') AND ANULADO NOT IN (''S'')  ' + xWhere
                  + xWhere2
                  + ' ORDER BY A.ASOAPENOM'
// Fin   HPC_201905_CAJ    : Corregir error al desembolsar Crédito en Efectivo
            Else
               xSQL := 'SELECT A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.ASOTIPID, A.ASOAPENOM, MONTOSOL, MONTODOL, TIPCAMB,'
                  + '       DOCUMENTO, FECPAGO, HORPAGO, A.USUARIO, ANULADO, A.CREDID, A.ASODNI, A.CREFOTORG, A.ASOCODPAGO, '
                  + '       FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI '
                  + '  FROM DESEFE A, CRE301 B '
                  + ' WHERE A.ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND'
                  + '       A.CREFOTORG = ' + QuotedStr(dbdtFecOtorga.Text) + ' AND'
                  + '       CODOFI    = ' + QuotedStr(xOfiDes) + ' AND '
                  + '       (FLGDES IS NULL OR FLGDES=''E'') AND ANULADO NOT IN (''S'')  ' + xWhere
                  + xWhere2
                  + ' ORDER BY A.ASOAPENOM';
         End;
      1:
         Begin
            If DM1.xTp = 'N' Then
            Begin
               xWhere := ' AND ASOAPENOM LIKE ' + QuotedStr(Trim(EdtBusqueda.Text) + '%');
            End
            Else
               If DM1.xTp = 'D' Then
               Begin
                  xWhere := ' AND ASODNI LIKE ' + QuotedStr(Trim(EdtBusqueda.Text));
               End;
            If (DM1.NivelUsuario(DM1.wUsuario) > 1) And (DM1.xOfiDes = '01') Then
               xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND FLGDES=''S'' AND ANULADO NOT IN (''S'') ' + xWhere + ' ORDER BY ASOAPENOM'
            Else
               xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND FLGDES=''S'' AND ANULADO NOT IN (''S'') ' + xWhere + ' ORDER BY ASOAPENOM';
         End;
      2:
         Begin
            If DM1.xTp = 'N' Then
            Begin
               xWhere := ' AND ASOAPENOM LIKE ' + QuotedStr(Trim(EdtBusqueda.Text) + '%');
            End
            Else
               If DM1.xTp = 'D' Then
               Begin
                  xWhere := ' AND ASODNI LIKE ' + QuotedStr(Trim(EdtBusqueda.Text));
               End;
            If (DM1.NivelUsuario(DM1.wUsuario) > 1) And (DM1.xOfiDes = '01') Then
               xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND ANULADO NOT IN (''S'') ' + xWhere + ' ORDER BY ASOAPENOM'
            Else
               xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP,CODOFI FROM DESEFE WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND ANULADO NOT IN (''S'') ' + xWhere + ' ORDER BY ASOAPENOM';
         End;
   End;
   DM1.cdsHijo.Close;
   DM1.cdsHijo.DataRequest(xSQL);
   DM1.cdsHijo.Open;
   TNumericField(DM1.cdsHijo.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';
   If DM1.cdsHijo.RecordCount > 0 Then
   Begin
      DM1.cdsHijo.First;
      While Not DM1.cdsHijo.Eof Do
      Begin
         xNumOfi := xNumOfi + 1;
         xMonOfi := xMonOfi + DM1.cdsHijo.FieldByName('MONTOSOL').AsCurrency;
         DM1.cdsHijo.Next
      End;
   End;
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
   Case xMst Of
      0: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Prestamos Por Desembolsar : ';
      1: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Prestamos Desembolsados : ';
      2: dbgPAgos.ColumnByName('ASOAPENOM').FooterValue := 'Todos Los Prestamos : ';
   End;
   dbgPAgos.ColumnByName('ASODNI').FooterValue := DM1.StrSpace(FormatFloat('###,##0', xNumOfi), 10);
   dbgPAgos.ColumnByName('MONTOSOL').FooterValue := FormatFloat('###,###.#0', xMonOfi);
End;

Function TfDesEfe.TotMstDesembolso(xTipAso, xOfiDes: String; xMst: Integer): Int64;
Var
   xSQL: String;
   xRegistros: Int64;
Begin
// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   xSQL:='SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,CREDID,ASODNI,CREFOTORG,ASOCODPAGO,FLGDES,IMPCOM,FECDES,HORDES,CONIMP '
        + ' FROM DESEFE A WHERE ASOTIPID  = ' + QuotedStr(xTipAso) + ' AND CREFOTORG=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND (FLGDES IS NULL OR FLGDES=''E'') '
        + '  AND EXISTS ( SELECT B.ASOID FROM CRE301 B WHERE A.ASOID=B.ASOID AND A.CREDID=B.CREDID AND NVL(AUD_ESTADO,''P'')=''P''  )';
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xRegistros := DM1.cdsQry.RecordCount;
   DM1.cdsQry.Close;
   Result := xRegistros;

End;

Procedure TfDesEfe.z2bbtnSalirClick(Sender: TObject);
Begin
   DM1.cdsNieto.Close;
   DM1.cdsDLabo.Close;
   DM1.cdsQry1.close;
   DM1.cdsQry5.close;
   DM1.cdsQry2.close;
   DM1.cdsTMoneda.Close;
   DM1.cdsHijo.Close;
   DM1.cdsProvin.Close;
   Close;
End;

Procedure TfDesEfe.Z2sbtnMstRegClick(Sender: TObject);
Var
   xTipAso: String;
Begin
   If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
   Else
   Begin
      If Length(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)), 'CAJ_CON_APE_CIE', 'FAPERTURA'))) = 0 Then
      Begin
         MessageDlg('CAJA NO APERTURADA PARA EL DIA DE HOY!! ', mtError, [mbOk], 0);
         Exit;
      End;
   End;
   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';
   MstDesembolso(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

End;

Procedure TfDesEfe.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   End;
End;

Procedure TfDesEfe.PageControl1Change(Sender: TObject);
Begin
   If TabSheet1.Showing Then DM1.xSal := 'DP';
   If TabSheet2.Showing Then DM1.xSal := 'DD';
   If TabSheet3.Showing Then DM1.xSal := 'DA';

End;

Procedure TfDesEfe.BitBuscarClick(Sender: TObject);
Var
   xSQL, xTipAso: String;
Begin
   xSQL := 'SELECT USUARIO,FECTRANS FROM CAJA902 WHERE USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' AND OFDESID=' + QuotedStr(DM1.xOfiDes);
   If DM1.CountReg(xSQL) > 0 Then
   Begin
      MessageDlg('NO SE PUEDE REALIZAR ESTA OPERACION, LA CAJA FUE CERRADA!!!', mtError, [mbOk], 0);
      Exit;
   End;
   If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
   Else
   Begin
      If Length(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND OFDESID=' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)), 'CAJ_CON_APE_CIE', 'FCIERRE'))) > 0 Then
      Begin
         MessageDlg('CAJA YA FUE CERRADA PARA EL DIA DE HOY!! ', mtError, [mbOk], 0);
         Exit;
      End;
      xSQL := 'SELECT USUARIO,FECTRANS,OFDESID FROM CAJA900 WHERE USUARIO=' + QuotedStr(DM1.wUsuario) + ' AND  FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' AND OFDESID=' + QuotedStr(DM1.xOfiDes) + ' AND ANULADO IS NULL';

      If DM1.CountReg(xSQL) = 0 Then
      Begin
         MessageDlg('DEBE INGRESAR EL MONTO ASIGNADO PARA APERTURAR ESTA CAJA !!!! ', mtError, [mbOk], 0);
         Exit;
      End;
   End;

   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';

   If PageControl1.TabIndex = 0 Then MstDesembolsoEfe(xTipAso, DM1.xOfiDes, DM1.xTp, rdgEstDes.ItemIndex);
   If PageControl1.TabIndex = 1 Then MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   If PageControl1.TabIndex = 2 Then MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   If PageControl1.TabIndex = 3 Then MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

End;

Procedure TfDesEfe.BitSaveClick(Sender: TObject);
Var
   Puntero: TBookmark;
   xSQL: String;
Begin
   If DM1.Valores(dbeMtoOto.Text) = DM1.Valores(DM1.cdsSitCta.fieldbyname('MAXMTOEFE').AsString) Then
   Begin
      MessageDlg(' EL MONTO ASIGANDO NO HA SUFRIDO NINGUN CAMBIO ', mtError, [mbOk], 0);
      dtgMaxMot.Enabled := True;
      PanGrabar.Visible := False;
   End
   Else
   Begin
      GrabaLog('0', DM1.cdsSitCta.FieldByName('IDAGP').AsString);
      Puntero := DM1.cdsSitCta.GetBookmark;
      xSQL := 'UPDATE CRE411 '
         + ' SET MAXMTOEFE = ' + FloatToStr(DM1.Valores(dbeMtoOto.Text)) + ' WHERE IDAGP=' + QuotedStr(DM1.cdsSitCta.fieldbyname('IDAGP').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      dtgMaxMot.Enabled := True;
      PanGrabar.Visible := False;
      xSQL := 'SELECT IDAGP,DESCRIPCION,MAXMTOEFE FROM CRE411 WHERE IDAGP IN (''01'',''02'') ';
      DM1.cdsSitCta.Close;
      DM1.cdsSitCta.DataRequest(xSQL);
      DM1.cdsSitCta.Open;
      TNumericField(DM1.cdsSitCta.fieldbyname('MAXMTOEFE')).DisplayFormat := '###,###.#0';
      DM1.cdsSitCta.GotoBookmark(Puntero);
      GrabaLog('1', DM1.cdsSitCta.FieldByName('IDAGP').AsString);
      MessageDlg(' EL MONTO SE CAMBIO CON EXITO ', mtInformation, [mbOk], 0);
      dtgMaxMot.SetFocus;

   End;

End;

Procedure TfDesEfe.GrabaDesembolso;
Var
   Puntero: TBookmark;
   xAsoId: String;
Begin
   If dbgPAgos.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoId := DM1.cdsHijo.FieldByName('ASOID').AsString;
   Puntero := DM1.cdsHijo.GetBookmark;
   fPagEfe := tfPagEfe.Create(Self);
   Try
      If (Length(Trim(DM1.RecuperaDatos('SRB000', 'ASOID', xAsoId, 'CREDID'))) > 0) And (Trim(DM1.RecuperaDatos('SRB000', 'ASOID', xAsoId, 'DOCDEPO')) = '') And (Trim(DM1.RecuperaDatos('SRB000', 'ASOID', xAsoId, 'ESTDEP')) = '02') Then
      Begin
         MessageDlg('Debe Ingresar La Fecha y Documento Del Deposito Preferente', mtError, [mbOk], 0);
         grbSrb000.Visible := True;
         Exit;
      End;
      z2bbtnBuscar.Enabled := False;
      z2bbtnAnula.Enabled := False;
      z2bbtnSalir.Enabled := False;
      z2bbtnValImp.Enabled := False;
      BitConciliar.Enabled := False;
      DM1.xSgr := 'DEF';

      fPagEfe.edtEstado.Text := DM1.RecuperaDatos('APO107', 'ASOTIPID', trim(DM1.cdsHijo.FieldByName('ASOTIPID').AsString), 'ASOTIPDES');
      fPagEfe.dbeEstado.Text := DM1.cdsHijo.FieldByName('ASOTIPID').AsString;
      fPagEfe.dbeCodMod.Text := DM1.cdsHijo.FieldByName('ASOCODMOD').AsString;
      fPagEfe.dbeApeNom.Text := DM1.cdsHijo.FieldByName('ASOAPENOM').AsString;
      fPagEfe.wEdtDni.Text := DM1.cdsHijo.FieldByName('ASODNI').AsString;
      fPagEfe.dbeTelf1.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASOTELF1');
      fPagEfe.dbeTelf2.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASOTELF2');
      fPagEfe.mDirAso.Lines.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ASODIR') + '  /  ' + DM1.RecuperaDatos('APO122', 'ZIPID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'ZIPID'), 'ZIPDES') + '  /  ' + DM1.RecuperaDatos('TGE121', 'DPTOID||CIUDID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'CIUDID'), 'CIUDDES') + '  /  ' + DM1.RecuperaDatos('APO158', 'DPTOID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsHijo.FieldByName('ASOID').AsString), 'DPTOID'), 'DPTODES');
      fPagEfe.dbeDesembolso.Text := FormatFloat('###,###,###.#0', DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat);

// Inicio HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
      fPagEfe.pnlRedondeo.Visible:=False;
      if DM1.FRoundUp_ORA(DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat,1)<>DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat then
      begin
         fPagEfe.dbeDesembolsoRed.Text := FormatFloat('###,###,###.#0', DM1.FRoundUp_ORA(DM1.cdsHijo.FieldByName('MONTOSOL').AsFloat,1));
         fPagEfe.pnlRedondeo.Visible:=True;
      end;
// Fin HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos

      If Trim(DM1.CrgDescrip('ASOID=' + QuotedStr(Trim(xAsoId)), 'APO201', 'ACTARCREN')) = 'S' Then
      Else
      Begin
         MessageDlg('ASOCIADO NO VALIDADO CON RENIEC / NO Procede Desembolso !!! ', mtError, [mbYes], 0);
         Exit;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Ft') Then
      Begin
         MessageDlg('ASOCIADO SIN FOTO / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Fr') Then
      Begin
         MessageDlg('ASOCIADO SIN FIRMA / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      DM1.xMstRn := 'Efe';
      //DM1.CargaDatosReniec(DM1.cdsHijo.FieldByName('ASODNI').AsString);
      fPagEfe.Showmodal;
   Finally
      fPagEfe.Free;

// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
      lblRegistros.Caption := 'Registros : ' + IntToStr(TotMstDesembolso(DM1.cdsHijo.FieldByName('ASOTIPID').AsString, DM1.xOfiDes, rdgEstDes.ItemIndex));
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
   End;
   If dbgPAgos.DataSource.DataSet.RecordCount > 0 Then DM1.cdsHijo.First;

End;

Procedure TfDesEfe.GrabaDesembolsoDev;
Var
   Puntero: TBookmark;
   xAsoId: String;
Begin

   If dbgPagosDev.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoId := DM1.cdsProvin.FieldByName('ASOID').AsString;
   Puntero := DM1.cdsProvin.GetBookmark;
   fPagEfe := tfPagEfe.Create(Self);
   Try
      z2bbtnBuscar.Enabled := False;
      z2bbtnAnula.Enabled := False;
      z2bbtnSalir.Enabled := False;
      z2bbtnValImp.Enabled := False;
      BitConciliar.Enabled := False;
      DM1.xSgr := 'DEF';
      fPagEfe.edtEstado.Text := DM1.RecuperaDatos('APO107', 'ASOTIPID', trim(DM1.cdsProvin.FieldByName('ASOTIPID').AsString), 'ASOTIPDES');
      fPagEfe.dbeEstado.Text := DM1.cdsProvin.FieldByName('ASOTIPID').AsString;
      fPagEfe.dbeCodMod.Text := DM1.cdsProvin.FieldByName('ASOCODMOD').AsString;
      fPagEfe.dbeApeNom.Text := DM1.cdsProvin.FieldByName('ASOAPENOM').AsString;
      fPagEfe.wEdtDni.Text := DM1.cdsProvin.FieldByName('ASODNI').AsString;
      fPagEfe.dbeDesembolso.Text := FormatFloat('###,###,###.#0', DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat);
      fPagEfe.dbeTelf1.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'ASOTELF1');
      fPagEfe.dbeTelf2.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'ASOTELF2');
      fPagEfe.mDirAso.Lines.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'ASODIR') + '  /  ' + DM1.RecuperaDatos('APO122', 'ZIPID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'ZIPID'), 'ZIPDES') + '  /  ' + DM1.RecuperaDatos('TGE121', 'DPTOID||CIUDID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'CIUDID'), 'CIUDDES') + '  /  ' + DM1.RecuperaDatos('APO158', 'DPTOID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProvin.FieldByName('ASOID').AsString), 'DPTOID'), 'DPTODES');

// Inicio HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
      fPagEfe.pnlRedondeo.Visible:=False;
      if DM1.FRoundUp_ORA(DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat,1)<>DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat then
      begin
         fPagEfe.dbeDesembolsoRed.Text := FormatFloat('###,###,###.#0', DM1.FRoundUp_ORA(DM1.cdsProvin.FieldByName('MONTOSOL').AsFloat,1));
         fPagEfe.pnlRedondeo.Visible:=True;
      end;
// Fin  HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos


      If Trim(DM1.CrgDescrip('ASOID=' + QuotedStr(Trim(xAsoId)), 'APO201', 'ACTARCREN')) = 'S' Then
      Else
      Begin
         MessageDlg('ASOCIADO NO VALIDADO CON RENIEC / NO Procede Desembolso !!! ', mtError, [mbYes], 0);
         Exit;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Ft') Then
      Begin
         MessageDlg('ASOCIADO SIN FOTO / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Fr') Then
      Begin
         MessageDlg('ASOCIADO SIN FIRMA / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      DM1.xMstRn := 'Efe';
      //DM1.CargaDatosReniec(DM1.cdsProvin.FieldByName('ASODNI').AsString);
      fPagEfe.Showmodal;
   Finally
      fPagEfe.Free;
   End;

End;

Procedure TfDesEfe.GrabaDesembolsoDevApo;
Var
   Puntero: TBookmark;
   xAsoId: String;
Begin

   If dbgPagosDevApo.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoId := DM1.cdsProf.FieldByName('ASOID').AsString;
   Puntero := DM1.cdsProf.GetBookmark;
   fPagEfe := tfPagEfe.Create(Self);
   Try
      z2bbtnBuscar.Enabled := False;
      z2bbtnAnula.Enabled := False;
      z2bbtnSalir.Enabled := False;
      z2bbtnValImp.Enabled := False;
      BitConciliar.Enabled := False;
      DM1.xSgr := 'DEF';

      fPagEfe.edtEstado.Text := DM1.RecuperaDatos('APO107', 'ASOTIPID', trim(DM1.cdsProf.FieldByName('ASOTIPID').AsString), 'ASOTIPDES');
      fPagEfe.dbeEstado.Text := DM1.cdsProf.FieldByName('ASOTIPID').AsString;
      fPagEfe.dbeCodMod.Text := DM1.cdsProf.FieldByName('ASOCODMOD').AsString;
      fPagEfe.dbeApeNom.Text := DM1.cdsProf.FieldByName('ASOAPENOM').AsString;
      fPagEfe.wEdtDni.Text := DM1.cdsProf.FieldByName('ASODNI').AsString;
      fPagEfe.dbeDesembolso.Text := FormatFloat('###,###,###.#0', DM1.cdsProf.FieldByName('MONTOSOL').AsFloat);
      fPagEfe.dbeTelf1.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'ASOTELF1');
      fPagEfe.dbeTelf2.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'ASOTELF2');
      fPagEfe.mDirAso.Lines.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'ASODIR') + '  /  ' + DM1.RecuperaDatos('APO122', 'ZIPID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'ZIPID'), 'ZIPDES') + '  /  ' + DM1.RecuperaDatos('TGE121', 'DPTOID||CIUDID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'CIUDID'), 'CIUDDES') + '  /  ' + DM1.RecuperaDatos('APO158', 'DPTOID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsProf.FieldByName('ASOID').AsString), 'DPTOID'), 'DPTODES');

// Inicio HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
      fPagEfe.pnlRedondeo.Visible:=False;
      if DM1.FRoundUp_ORA(DM1.cdsProf.FieldByName('MONTOSOL').AsFloat,1)<>DM1.cdsProf.FieldByName('MONTOSOL').AsFloat then
      begin
         fPagEfe.dbeDesembolsoRed.Text := FormatFloat('###,###,###.#0', DM1.FRoundUp_ORA(DM1.cdsProf.FieldByName('MONTOSOL').AsFloat,1));
         fPagEfe.pnlRedondeo.Visible:=True;
      end;
// Fin  HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos


      If Trim(DM1.CrgDescrip('ASOID=' + QuotedStr(Trim(xAsoId)), 'APO201', 'ACTARCREN')) = 'S' Then
      Else
      Begin
         MessageDlg('ASOCIADO NO VALIDADO CON RENIEC / NO Procede Desembolso !!! ', mtError, [mbYes], 0);
         Exit;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Ft') Then
      Begin
         MessageDlg('ASOCIADO SIN FOTO / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Fr') Then
      Begin
         MessageDlg('ASOCIADO SIN FIRMA / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      DM1.xMstRn := 'Efe';
      //DM1.CargaDatosReniec(DM1.cdsProf.FieldByName('ASODNI').AsString);
      fPagEfe.Showmodal;
   Finally
      fPagEfe.Free;
   End;

End;

Procedure TfDesEfe.GrabaLog(xCodSec, xIdAgp: String);
Var
   xSQL: String;
Begin
   xSQL := 'INSERT INTO CRE411_LOG  ' +
      'SELECT IDAGP,DESCRIPCION,MAXMTOEFE,' + QuotedStr(DM1.wUsuario) + ',SYSDATE,' + QuotedStr(xCodSec) + ' ' +
      '  FROM CRE411 WHERE IDAGP=' + QuotedStr(xIdAgp);
   DM1.DCOM1.AppServer.EjecutaSql(xSQL);

End;

Procedure TfDesEfe.BitCloseClick(Sender: TObject);
Begin
   gpbPAgos.Enabled := True;
   grpBusAso.Enabled := True;
   rdgEstAso.Enabled := True;
   rdgEstDes.Enabled := True;
   grpFecDes.Enabled := True;
   BitMaxMon.Enabled := True;
   BitConciliar.Enabled := True;
   z2bbtnAnula.Enabled := True;
   z2bbtnValImp.Enabled := True;
   dtgMaxMot.Enabled := True;
   PanGrabar.Visible := False;
   pnlMaxMto.Visible := False;

End;

Procedure TfDesEfe.dtgMaxMotDblClick(Sender: TObject);
Begin
   dbeMtoOto.Text := FormatFloat('###,###.#0', DM1.cdsSitCta.fieldbyname('MAXMTOEFE').AsCurrency);
   dtgMaxMot.Enabled := False;
   PanGrabar.Visible := True;
End;

Procedure TfDesEfe.dbgPAgosDblClick(Sender: TObject);
Var
   Puntero: TBookmark;
   xAsoId, xCreDid: String;
Begin
   xAsoId := DM1.cdsHijo.FieldByName('ASOID').AsString;
   If (DM1.isAsociadoFallecido('ASOID', xAsoId)) Then
   Begin
      showmessage('Asociado es Fallecido');
      exit;
   End;
         
   If TabSheet1.Showing Then
   begin
    DM1.xSal := 'DP';
    xASODNI:= DM1.cdsHijo.FieldByName('ASODNI').AsString;
   end;
   If TabSheet2.Showing Then
   begin
    DM1.xSal := 'DD';
    xASODNI:= DM1.cdsProvin.FieldByName('ASODNI').AsString;
   end;
   If TabSheet3.Showing Then
   begin
    DM1.xSal := 'DA';
    xASODNI:= DM1.cdsProf.FieldByName('ASODNI').AsString;
   end;
   If TabSheet4.Showing Then
   begin
    DM1.xSal := 'DF';
    xASODNI:= DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
   end;

   If trim(DM1.cdsHijo.FieldByName('DOCUMENTO').AsString) = '' Then
      If DM1.ControlaEfectivo(xAsoid, DateToStr(DM1.FechaSys), DM1.xSal, DM1.wUsuario, DM1.xOfiDes, DM1.cdsHijo.FieldByName('MONTOSOL').AsCurrency) = False Then
      Begin
         MessageDlg('MONTO POR PAGAR NO PUEDE SER CUBIERTO POR ESTA CAJA!!! ', mtError, [mbYes], 0);
         Exit;
      End;

   If DM1.CrgDescrip('ASOID=' + QuotedStr(xAsoId), 'APO201', 'ASOTIPID') = 'DO' Then
   Begin
      If DM1.CrgDescrip('ASOID=' + QuotedStr(xAsoId), 'APO201', 'AUTDESAPO') = 'S' Then
      Else
      Begin
         MessageDlg('ASOCIADO NO TIENE AUTORIZACION DE DESCUENTO FIRMADA!!!', mtWarning, [mbYes], 0);
      End;
   End;
   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;
   If rdgEstDes.ItemIndex = 0 Then
   Begin
      If Length(Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString)) > 0 Then
      Begin
         If Trim(DM1.cdsHijo.FieldByName('USUARIO').AsString) <> Trim(DM1.wUsuario) Then
         Begin
            MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;
   xCreDid := DM1.cdsHijo.FieldByName('CREDID').AsString;
   Timer1.Enabled := False;
   Puntero := DM1.cdsHijo.GetBookmark;
   GrabaDesembolso;
   If DM1.cdsHijo.RecordCount > 0 Then DM1.cdsHijo.GotoBookmark(Puntero);
   Timer1.Enabled := True;
End;

Procedure TfDesEfe.dbgPAgosDrawDataCell(Sender: TObject; Const Rect: TRect;
   Field: TField; State: TGridDrawState);
Begin
   If DM1.cdsHijo.FieldByName('FLGDES').AsString = 'N' Then
   Begin
      dbgPAgos.Canvas.Font.Color := clRed;
      dbgPAgos.DefaultDrawDataCell(rect, Field, State);
   End;
   If DM1.cdsHijo.FieldByName('FLGDES').AsString = 'S' Then
   Begin
      dbgPAgos.Canvas.Font.Color := clGreen;
      dbgPAgos.DefaultDrawDataCell(rect, Field, State);
   End;
   If DM1.cdsHijo.FieldByName('FLGDES').AsString = 'E' Then
   Begin
      dbgPAgos.Canvas.Font.Color := clTeal;
      dbgPAgos.DefaultDrawDataCell(rect, Field, State);
   End;
End;

Procedure TfDesEfe.Timer1Timer(Sender: TObject);
Var
   xTipAso: String;
   xRegistro1: TBookmark;
   xRegistro2: TBookmark;
Begin
//
End;

Procedure TfDesEfe.rdbApeNomClick(Sender: TObject);
Begin
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   shpBuscar.Width := 464;
   EdtBusqueda.Width := 349;
   BitBuscar.Left := 541;
   EdtBusqueda.MaxLength := 28;
   EdtBusqueda.Text := '';
   DM1.xTp := 'N';
End;

Procedure TfDesEfe.rdbDniClick(Sender: TObject);
Begin
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   shpBuscar.Width := 216;
   EdtBusqueda.Width := 96;
   BitBuscar.Left := 250;
   EdtBusqueda.MaxLength := 8;
   EdtBusqueda.Text := '';
   DM1.xTp := 'D';
End;

Procedure TfDesEfe.dbgPagosDevDrawDataCell(Sender: TObject;
   Const Rect: TRect; Field: TField; State: TGridDrawState);
Begin
   If DM1.cdsProvin.FieldByName('FLGDES').AsString = 'N' Then
   Begin
      dbgPagosDev.Canvas.Font.Color := clRed;
      dbgPagosDev.DefaultDrawDataCell(rect, Field, State);
   End;

   If DM1.cdsProvin.FieldByName('FLGDES').AsString = 'S' Then
   Begin
      dbgPagosDev.Canvas.Font.Color := clGreen;
      dbgPagosDev.DefaultDrawDataCell(rect, Field, State);
   End;

   If DM1.cdsProvin.FieldByName('FLGDES').AsString = 'E' Then
   Begin
      dbgPagosDev.Canvas.Font.Color := clTeal;
      dbgPagosDev.DefaultDrawDataCell(rect, Field, State);
   End;
End;

Procedure TfDesEfe.dbgPagosDevApoDrawDataCell(Sender: TObject;
   Const Rect: TRect; Field: TField; State: TGridDrawState);
Begin
   If DM1.cdsProf.FieldByName('FLGDES').AsString = 'N' Then
   Begin
      dbgPagosDevApo.Canvas.Font.Color := clRed;
      dbgPagosDevApo.DefaultDrawDataCell(rect, Field, State);
   End;

   If DM1.cdsProf.FieldByName('FLGDES').AsString = 'S' Then
   Begin
      dbgPagosDevApo.Canvas.Font.Color := clGreen;
      dbgPagosDevApo.DefaultDrawDataCell(rect, Field, State);
   End;

   If DM1.cdsProf.FieldByName('FLGDES').AsString = 'E' Then
   Begin
      dbgPagosDevApo.Canvas.Font.Color := clTeal;
      dbgPagosDevApo.DefaultDrawDataCell(rect, Field, State);
   End;
End;

Procedure TfDesEfe.dbeMtoOtoExit(Sender: TObject);
Begin
   If trim(dbeMtoOto.Text) = '' Then exit;
   dbeMtoOto.Text := FormatFloat('###,###.#0', DM1.Valores(dbeMtoOto.Text));
End;

Procedure TfDesEfe.dbeMtoOtoKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
End;

Procedure TfDesEfe.dbgPagosDevDblClick(Sender: TObject);
Var
   Puntero: TBookmark;
   xAsoId, xNroDev: String;
Begin
   If TabSheet1.Showing Then
   begin
    DM1.xSal := 'DP';
    xASODNI:= DM1.cdsHijo.FieldByName('ASODNI').AsString;
   end;
   If TabSheet2.Showing Then
   begin
    DM1.xSal := 'DD';
    xASODNI:= DM1.cdsProvin.FieldByName('ASODNI').AsString;
   end;
   If TabSheet3.Showing Then
   begin
    DM1.xSal := 'DA';
    xASODNI:= DM1.cdsProf.FieldByName('ASODNI').AsString;
   end;
   If TabSheet4.Showing Then
   begin
    DM1.xSal := 'DF';
    xASODNI:= DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
   end;

   xAsoId := DM1.cdsProvin.FieldByName('ASOID').AsString;
   If (DM1.isAsociadoFallecido('ASOID', xAsoId)) Then
   Begin
      showmessage('Asociado es Fallecido');
      exit;
   End;

   xNroDev := DM1.cdsProvin.FieldByName('ASONUMDEV').AsString;

   If trim(DM1.cdsProvin.FieldByName('DOCUMENTO').AsString) = '' Then
      If DM1.ControlaEfectivo(xAsoid, DateToStr(DM1.FechaSys), DM1.xSal, DM1.wUsuario, DM1.xOfiDes, DM1.cdsProvin.FieldByName('MONTOSOL').AsCurrency) = False Then
      Begin
         MessageDlg('MONTO POR PAGAR NO PUEDE SER CUBIERTO POR ESTA CAJA!!! ', mtError, [mbYes], 0);
         Exit;
      End;

   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;
   If rdgEstDes.ItemIndex = 0 Then
   Begin
      If Length(Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString)) > 0 Then
      Begin
         If Trim(DM1.cdsProvin.FieldByName('USUARIO').AsString) <> Trim(DM1.wUsuario) Then
         Begin
            MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;
   Puntero := DM1.cdsProvin.GetBookmark;
   GrabaDesembolsoDev;
   If DM1.CrgDescrip('ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev), 'DES_DEV_EFE', 'FLGDES') <> 'S' Then DM1.cdsProvin.GotoBookmark(Puntero);
End;

Procedure TfDesEfe.dbgPagosDevApoDblClick(Sender: TObject);
Var
   Puntero: TBookmark;
   xAsoId, xNroDev: String;
Begin

   If TabSheet1.Showing Then
   begin
    DM1.xSal := 'DP';
    xASODNI:= DM1.cdsHijo.FieldByName('ASODNI').AsString;
   end;
   If TabSheet2.Showing Then
   begin
    DM1.xSal := 'DD';
    xASODNI:= DM1.cdsProvin.FieldByName('ASODNI').AsString;
   end;
   If TabSheet3.Showing Then
   begin
    DM1.xSal := 'DA';
    xASODNI:= DM1.cdsProf.FieldByName('ASODNI').AsString;
   end;
   If TabSheet4.Showing Then
   begin
    DM1.xSal := 'DF';
    xASODNI:= DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
   end;

   xAsoId := DM1.cdsProf.FieldByName('ASOID').AsString;
   If (DM1.isAsociadoFallecido('ASOID', xAsoId)) Then
   Begin
      showmessage('Asociado es Fallecido');
      exit;
   End;

   xNroDev := DM1.cdsProf.FieldByName('ASONUMDEV').AsString;

   If trim(DM1.cdsProf.FieldByName('DOCUMENTO').AsString) = '' Then
      If DM1.ControlaEfectivo(xAsoid, DateToStr(DM1.FechaSys), DM1.xSal, DM1.wUsuario, DM1.xOfiDes, DM1.cdsProf.FieldByName('MONTOSOL').AsCurrency) = False Then
      Begin
         MessageDlg('MONTO POR PAGAR NO PUEDE SER CUBIERTO POR ESTA CAJA!!! ', mtError, [mbYes], 0);
         Exit;
      End;

   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If rdgEstDes.ItemIndex = 0 Then
   Begin
      If Length(Trim(DM1.cdsProf.FieldByName('USUARIO').AsString)) > 0 Then
      Begin
         If Trim(DM1.cdsProf.FieldByName('USUARIO').AsString) <> Trim(DM1.wUsuario) Then
         Begin
            MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;

   Puntero := DM1.cdsProf.GetBookmark;
   GrabaDesembolsoDevApo;
   If DM1.CrgDescrip('ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev), 'DES_DEV_APO_EFE', 'FLGDES') <> 'S' Then DM1.cdsProf.GotoBookmark(Puntero);

End;

Procedure TfDesEfe.rdgEstDesClick(Sender: TObject);
Var
   xTipAso: String;
Begin

   If rdgEstDes.ItemIndex = 0 Then
   Begin
      dbdtFecOtorga.Date := DM1.FechaSys;
      dbdtFecOtorga.Enabled := False;
      Z2sbtnMstReg.Enabled := False;
   End
   Else
      If rdgEstDes.ItemIndex = 1 Then
      Begin
         dbdtFecOtorga.Enabled := True;
         Z2sbtnMstReg.Enabled := True;
      End
      Else
         If rdgEstDes.ItemIndex = 2 Then
         Begin
            dbdtFecOtorga.Date := DM1.FechaSys;
            dbdtFecOtorga.Enabled := False;
            Z2sbtnMstReg.Enabled := False;
         End;

   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

End;

Procedure TfDesEfe.BitMaxMonClick(Sender: TObject);
Var
   xSQL: String;
Begin
   If DM1.NivelUsuario(DM1.wUsuario) <> 3 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;
   gpbPAgos.Enabled := False;
   grpBusAso.Enabled := False;
   rdgEstAso.Enabled := False;
   rdgEstDes.Enabled := False;
   grpFecDes.Enabled := False;
   BitMaxMon.Enabled := False;
   BitConciliar.Enabled := False;
   z2bbtnAnula.Enabled := False;
   z2bbtnValImp.Enabled := False;
   {
   xSQL := 'SELECT IDAGP,DESCRIPCION,MAXMTOEFE FROM CRE411 WHERE IDAGP IN (''01'',''02'') ';
   DM1.cdsSitCta.Close;
   DM1.cdsSitCta.DataRequest(xSQL);
   DM1.cdsSitCta.Open;
   TNumericField(DM1.cdsSitCta.fieldbyname('MAXMTOEFE')).DisplayFormat := '###,###.#0';
   pnlMaxMto.Visible := True;
   }

   Try
      xSQL := 'SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
      DM1.cdsOfdes.Close;
      DM1.cdsOfdes.DataRequest(xSQL);
      DM1.cdsOfdes.Open;
      FMaxDesCaja := TFMaxDesCaja.create(self);
      FMaxDesCaja.Showmodal;
   Finally
      BitMaxMon.Enabled := True;
      FMaxDesCaja.Free;
   End;
End;

Procedure TfDesEfe.BitCajerosClick(Sender: TObject);
Var
   xAut, xSQL: String;

Begin
   xAut := 'N';
   If (DM1.NivelUsuario(DM1.wUsuario) = 1) Then xAut := 'N';
   If (DM1.NivelUsuario(DM1.wUsuario) = 2) And (DM1.xOfiDes = '01') Then xAut := 'N';
   If (DM1.NivelUsuario(DM1.wUsuario) = 2) And (DM1.xOfiDes <> '01') Then xAut := 'S';
   If (DM1.NivelUsuario(DM1.wUsuario) = 3) Then xAut := 'S';
   If xAut = 'N' Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;
   Try
      fAutCieCaja := TfAutCieCaja.create(self);
// Inicio: SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
     { xSQL := 'SELECT DISTINCT USUARIO,USERNOM,FECTRANS,OFDESID FROM CAJA900, USERTABLE WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' ' +
         'AND OFDESID=' + QuotedStr(DM1.xOfiDes) + ' AND ANULADO IS NULL AND CAJA900.USUARIO=USERTABLE.USERID AND USUARIO NOT IN ' +
         '(SELECT USUARIO FROM CAJA902 WHERE FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)) + ' AND OFDESID=' + QuotedStr(DM1.xOfiDes) + ')';
      DM1.cdsPadre.Close;
      DM1.cdsPadre.DataRequest(xSQL);
      DM1.cdsPadre.Open;}
// Fin: SPP_201403_CAJ : Cierres de Operaciones diarios a cajeros de Ofides
      fAutCieCaja.Showmodal;
   Finally
      fAutCieCaja.free;
   End;
End;

Procedure TfDesEfe.FormActivate(Sender: TObject);
Var
   xTipAso: String;
   i: integer;
   xEnabled: boolean;
   xSQL: String;
Begin
   DM1.xSal := 'DP';
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   shpBuscar.Width := 216;
   EdtBusqueda.Width := 96;
   BitBuscar.Left := 250;
   EdtBusqueda.MaxLength := 8;
   EdtBusqueda.Text := '';
   DM1.xTp := 'D';
   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';
   lblRegistros.Caption := 'Registros : ' + IntToStr(TotMstDesembolso(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex));
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

   MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
// Inicio: DPP_201205_CAJ
// No considera <<bloqueo de componentes cuando tiene acceso a módulo de Créditos>> para Nivel 3
   EXIT;
   If DM1.NivelUsuario(DM1.wUsuario) < 3 Then
   Begin
      If Length(Trim(DM1.CrgDescrip('GRUPOID =''GRPCRE'' AND USERID=' + QuotedStr(Trim(DM1.wUsuario)), 'TGE007', 'USERID'))) <> 0 Then
      Begin
         xEnabled := BitConciliar.Enabled;
         For i := 0 To self.ComponentCount - 1 Do
         Begin
            If (self.Components[i].ClassName = 'TRadioGroup') Then
               TRadioGroup(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TGroupBox') Then
               TGroupBox(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TPageControl') Then
               TPageControl(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TRadioButton') Then
               TRadioButton(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TBitBtn') Then
               TBitBtn(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TfcShapeBtn') Then
               TfcShapeBtn(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TLabel') Then
               TLabel(self.Components[i]).Enabled := false;
            If (self.Components[i].ClassName = 'TEdit') Then
               TEdit(self.Components[i]).Enabled := false;
         End;
         z2bbtnSalir.Enabled := true;
         BitConciliar.Enabled := xEnabled;
      End;
   End;
// Final: DPP_201205_CAJ
End;

// Inicio: DPP_201205_CAJ
Procedure TfDesEfe.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
   action := caFree;
End;
// Fin: DPP_201205_CAJ

Procedure TfDesEfe.FormCreate(Sender: TObject);
Var
   xTipAso: String;
   xSQL: String;
   cUsuarioA: String;
Begin
   dbdtFecOtorga.Date := DM1.FechaSys;
   rdgEstDes.ItemIndex := 0;
   rdgEstAso.ItemIndex := 0;
   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';
   PageControl1.TabIndex := 0;
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

   //MMUCHA - INICIO
   xSQL:= ' SELECT USUARIO FROM DB2ADMIN.CAJ_CON_APE_CIE WHERE FAPERTURA=(SELECT MAX(FAPERTURA)FAPERTURA FROM DB2ADMIN.CAJ_CON_APE_CIE  WHERE OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ')AND OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ' ';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   if(DM1.cdsQry6.RecordCount>0) then
   cUsuarioA:= DM1.cdsQry6.FieldByName('USUARIO').AsString;

    DM1.cdsHijo.Close;
       xSQL:= ' SELECT NVL(SUM(CASE WHEN NVL(A.NRO,0)>0 THEN 1 ELSE 0 END),0) AS APERTURA, '
       +  ' NVL(SUM(CASE WHEN NVL(B.NRO,0)>0 THEN 1 ELSE 0 END),0) AS CERRADA '
       +  ' FROM '
       +  ' (SELECT NVL(COUNT(*),0) AS NRO,OFDESID,MAX(FAPERTURA)FAPERTURA,''APERTURADA'' AS ESTADO '
       +  ' FROM DB2ADMIN.CAJ_CON_APE_CIE  WHERE OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS = TRUNC(SYSDATE) '
       +  ' GROUP BY OFDESID)A '
       +  ' LEFT JOIN '
       +  ' (SELECT NVL(COUNT(*),0) AS NRO,OFDESID,MAX(FECTRANS)FECTRANS, ''CERRADA'' AS ESTADO '
       +  ' FROM DB2ADMIN.CAJA902  WHERE OFDESID = ' + QuotedStr(Trim(DM1.xOfiDes)) + ' AND FECTRANS = TRUNC(SYSDATE) '
       +  ' GROUP BY OFDESID) B ON A.OFDESID=B.OFDESID ';

    DM1.cdsHijo.DataRequest(xSQL);
    DM1.cdsHijo.Open;

    If(((DM1.cdsHijo.FieldByName('APERTURA').AsInteger = 0) AND (DM1.cdsHijo.FieldByName('CERRADA').AsInteger = 0) AND (DM1.NivelUsuario(DM1.wUsuario) < 3))
	     OR ((DM1.cdsHijo.FieldByName('APERTURA').AsInteger = 1) AND (DM1.cdsHijo.FieldByName('CERRADA').AsInteger = 0) AND (DM1.NivelUsuario(DM1.wUsuario) < 3) AND(cUsuarioA <> Trim(DM1.wUsuario)))
		   OR ((DM1.cdsHijo.FieldByName('APERTURA').AsInteger = 1) AND (DM1.cdsHijo.FieldByName('CERRADA').AsInteger = 1) AND (DM1.NivelUsuario(DM1.wUsuario) < 3) AND(cUsuarioA <> Trim(DM1.wUsuario)))
	    )
       Then
            Begin
                BitConciliar.Enabled:=False;
            End;
   //MMUCHA - FIN

End;

Procedure TfDesEfe.edtBuscarChange(Sender: TObject);
Begin
   If PageControl1.TabIndex = 0 Then
      If Length(Trim(edtBuscar.Text)) > 0 Then DM1.cdsHijo.Locate('ASOAPENOM', VarArrayOf([TRIM(edtBuscar.Text)]), [loPartialKey]);
   If PageControl1.TabIndex = 1 Then
      If Length(Trim(edtBuscar.Text)) > 0 Then DM1.cdsProvin.Locate('ASOAPENOM', VarArrayOf([TRIM(edtBuscar.Text)]), [loPartialKey]);
   If PageControl1.TabIndex = 2 Then
      If Length(Trim(edtBuscar.Text)) > 0 Then DM1.cdsProf.Locate('ASOAPENOM', VarArrayOf([TRIM(edtBuscar.Text)]), [loPartialKey]);
End;

Procedure TfDesEfe.edtBuscarKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      If Length(Trim(edtBuscar.Text)) > 0 Then
      Begin
         dbgPAgos.SetFocus;
         edtBuscar.Text := '';
      End
      Else
      Begin
         MessageDlg('Debe Digitar El Nombre Del Asociado, Para Iniciar La Busqueda', mtError, [mbOk], 0);
         edtBuscar.SetFocus;
      End;
   End;
End;

Procedure TfDesEfe.EdtDocPagExit(Sender: TObject);
Begin
   If Length(Trim(EdtDocPag.Text)) > 10 Then
   Begin
      MessageDlg(' El Documento Del DEPOSITO No Puede Tener Mas De 10 Caracteres ', mtError, [mbOk], 0);
      EdtDocPag.SetFocus;
   End;

End;

Procedure TfDesEfe.bitGrabarClick(Sender: TObject);
Var
   xAsoId, xSQL: String;
Begin
   xAsoId := DM1.cdsHijo.FieldByName('ASOID').AsString;

   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If (DtpFecPag.Text = '') Or (EdtDocPag.Text = '') Then
   Begin
      MessageDlg(' La Fecha y Documento Del DEPOSITO Son Campos Obligatorio..!', mtError, [mbOk], 0);
      Exit;
   End
   Else
   Begin
      xSQL := 'UPDATE SRB000 SET DOCDEPO=' + QuotedStr(Trim(EdtDocPag.Text)) + ',CREFDEP=' + QuotedStr(DateToStr(DtpFecPag.Date)) + ',USRCAJ=' + QuotedStr(DM1.wUsuario) + ',FREGCAJ=' + QuotedStr(DateToStr(DM1.FechaSys)) + ',ESTDEP=''21'' WHERE ASOID=' + QuotedStr(xAsoId);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      grbSrb000.Visible := False;
   End;

End;

Procedure TfDesEfe.z2bbtnAnulaClick(Sender: TObject);
Var
   xAsoId, xCreDid, xFecOto, xTipAso: String;
   xRegistro: TBookmark;
Begin

   If TabSheet2.Showing Then exit;

   If DM1.NivelUsuario(DM1.wUsuario) < 3 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If Trim(DM1.cdsHijo.FieldByName('ANULADO').AsString) = 'S' Then
   Begin
      MessageDlg('Prestamo Ya Fue Anulado !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If Length(Trim(DM1.cdsHijo.FieldByName('FLGDES').AsString)) = 0 Then
   Begin
      MessageDlg('Solo Aplicable a Prestamos Por Confirmar ó Desembolsados !!!', mtError, [mbOk], 0);
      Exit;
   End;

// Inicio: SPP_201304_CAJ

   {If DM1.cdsHijo.FieldByName('CODOFI').AsString <> DM1.xOfiDes Then
   Begin
      MessageDlg(' NO PUEDE ANULAR DESEMBOLSOS QUE NO SE REALIZARON EN ESTE ORIGEN DE OPERACIONES!!! ', mtError, [mbOk], 0);
      Exit;
   End;}

// Fin: SPP_201304_CAJ

   If MessageDlg('¿ Esta Seguro De Anular Este Desembolso ?', mtconfirmation, [mbYes, mbNo], 0) = mrNo Then Exit;
   If dbgPAgos.DataSource.DataSet.RecordCount = 0 Then Exit;
   DM1.xSgr := 'DES';
   fMenObs := Nil;
   fMenObs := tfMenObs.Create(Self);
   fMenObs.Caption := 'Anulación De Desembolsos En Efectivo ';
   fMenObs.Showmodal;
   fMenObs.Free;

End;

Procedure TfDesEfe.BitConciliarClick(Sender: TObject);
Begin

   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      If (DM1.NivelUsuario(DM1.wUsuario) >= 2) And (DM1.xOfiDes = '01') Then
      Else
      Begin
         MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
         Exit;
      End;

   End;

   Try
      fConcDes := TfConcDes.create(Self);
      fConcDes.ShowModal;
   Finally
      fConcDes.Free;
   End;

End;

Procedure TfDesEfe.z2bbtnValImpClick(Sender: TObject);
Var
   xSQL, xAsoId, xCreDid, xNroDev: String;
Begin
   If DM1.xSal = 'DP' Then
   Begin
      xAsoId := DM1.cdsHijo.FieldByName('ASOID').AsString;
      xCreDid := DM1.cdsHijo.FieldByName('CREDID').AsString;
      If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
      Begin
         If DM1.cdsHijo.FieldByName('FLGDES').AsString = 'E' Then
         Begin
            xSQL := 'UPDATE DESEFE SET IMPCOM=NULL,CONIMP=0 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND CREDID=' + QuotedStr(xCreDid);
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);

            MessageDlg('La Opción de IMPRESION DE COMPROBANTE Para Este REGISTRO : HABILITADA  ', mtInformation, [mbOk], 0);
         End
         Else
         Begin
            MessageDlg('PAGO POR DESEMBOLSAR NO SE ENCUENTA EN VERIFICACION!!!', mtError, [mbOk], 0);
            Exit;
         End;

      End
      Else
         MessageDlg('USUARIO NO AUTORIZADO A ESTA OPCION!!!', mtError, [mbOk], 0);
      Exit;

   End
   Else
      If DM1.xSal = 'DD' Then
      Begin
         xAsoId := DM1.cdsProvin.FieldByName('ASOID').AsString;
         xNroDev := DM1.cdsProvin.FieldByName('ASONUMDEV').AsString;
         If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
         Begin
            If DM1.cdsProvin.FieldByName('FLGDES').AsString = 'E' Then
            Begin
               xSQL := 'UPDATE DES_DEV_EFE SET IMPCOM=NULL,CONIMP=0 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev);
               DM1.DCOM1.AppServer.EjecutaSql(xSQL);
               MessageDlg('La Opción de IMPRESION DE COMPROBANTE Para Este REGISTRO : HABILITADA  ', mtInformation, [mbOk], 0);
            End
            Else
            Begin
               MessageDlg('PAGO POR DESEMBOLSAR NO SE ENCUENTA EN VERIFICACION!!!', mtError, [mbOk], 0);
               Exit;
            End;

         End
         Else
            MessageDlg('USUARIO NO AUTORIZADO A ESTA OPCION!!!', mtError, [mbOk], 0);
         Exit;
      End
      Else
         If DM1.xSal = 'DA' Then
         Begin
            xAsoId := DM1.cdsProf.FieldByName('ASOID').AsString;
            xNroDev := DM1.cdsProf.FieldByName('ASONUMDEV').AsString;
            If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
            Begin
               If DM1.cdsProf.FieldByName('FLGDES').AsString = 'E' Then
               Begin
                  xSQL := 'UPDATE DES_DEV_APO_EFE SET IMPCOM=NULL,CONIMP=0 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev);
                  DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                  MessageDlg('La Opción de IMPRESION DE COMPROBANTE Para Este REGISTRO : HABILITADA  ', mtInformation, [mbOk], 0);
               End
               Else
               Begin
                  MessageDlg('PAGO POR DESEMBOLSAR NO SE ENCUENTA EN VERIFICACION!!!', mtError, [mbOk], 0);
                  Exit;
               End;

            End
            Else
               MessageDlg('USUARIO NO AUTORIZADO A ESTA OPCION!!!', mtError, [mbOk], 0);
            Exit;
         End
         Else
            If DM1.xSal = 'DF' Then
            Begin
               xAsoId := DM1.cdsPlantilla.FieldByName('ASOID').AsString;
               xNroDev := DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString;
               If DM1.NivelUsuario(DM1.wUsuario) > 1 Then
               Begin
                  If DM1.cdsPlantilla.FieldByName('FLGDES').AsString = 'E' Then
                  Begin
                     xSQL := 'UPDATE COB_DEV_EXC_FSC SET IMPCOM=NULL,CONIMP=0 WHERE ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev);
                     DM1.DCOM1.AppServer.EjecutaSql(xSQL);
                     MessageDlg(' La Opción de IMPRESION DE COMPROBANTE Para Este REGISTRO : HABILITADA  ', mtInformation, [mbOk], 0);
                  End
                  Else
                  Begin
                     MessageDlg('PAGO POR DESEMBOLSAR NO SE ENCUENTA EN VERIFICACION!!!', mtError, [mbOk], 0);
                     Exit;
                  End;

               End
               Else
                  MessageDlg(' USUARIO NO AUTORIZADO A ESTA OPCION!!!', mtError, [mbOk], 0);
               Exit;
            End;

End;

Procedure TfDesEfe.BitPrintClick(Sender: TObject);
Begin
   Try
      fRDesEfe := TfRDesEfe.create(self);
      fRDesEfe.Showmodal;
   Finally
      fRDesEfe.Free;
   End;

End;

Procedure TfDesEfe.lblRegistrosClick(Sender: TObject);
Var
   xSQL: String;
Begin
   Try
      fDesEnEspera := TfDesEnEspera.create(self);
      fDesEnEspera.Showmodal;
   Finally
      fDesEnEspera.Free;
   End;
End;

Procedure TfDesEfe.rdgEstAsoClick(Sender: TObject);
Var
   xTipAso: String;
Begin
   If rdgEstAso.ItemIndex = 0 Then xTipAso := 'DO';
   If rdgEstAso.ItemIndex = 1 Then xTipAso := 'CE';
   If rdgEstAso.ItemIndex = 2 Then xTipAso := 'CO';
   MstDesembolso('XX', DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDev(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevApo(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);
   MstDesembolsoDevExcFSC(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex);

// Inicio HPC_201904_CAJ    : Añadir Auditoria de Creditos
   lblRegistros.Caption := 'Registros : ' + IntToStr(TotMstDesembolso(xTipAso, DM1.xOfiDes, rdgEstDes.ItemIndex));
// Fin  HPC_201904_CAJ    : Añadir Auditoria de Creditos
End;

Procedure TfDesEfe.MstDesembolsoDevExcFSC(xTipAso, xOfiDes: String;
   xMst: Integer);
Var
   xSQL: String;
   xNumOfi: Integer;
   xMonOfi: Currency;
   xbusqueda: String;
Begin
   If Trim(EdtBusqueda.Text) <> '' Then
      xbusqueda := ' AND ASODNI = ' + QuotedStr(Trim(EdtBusqueda.Text));

   Case xMst Of
      0: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'COB_DEV_EXC_FSC WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND (FLGDES IS NULL OR FLGDES=''E'') ' + xbusqueda + ' ORDER BY ASOAPENOM';
      1: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'COB_DEV_EXC_FSC WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' AND FLGDES=''S'' ' + xbusqueda + ' ORDER BY ASOAPENOM';
      2: xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,ASOTIPID,ASOAPENOM,MONTOSOL,MONTODOL,TIPCAMB,DOCUMENTO,FECPAGO,HORPAGO,USUARIO,ANULADO,ASODNI,ASOCODPAGO,ASOFECDEV,ASONUMDEV,ASOANODEV,IMPCOM,FLGDES,FECDES,HORDES,CONIMP FROM  ' +
         'COB_DEV_EXC_FSC WHERE ASOTIPID=' + QuotedStr(xTipAso) + ' AND ASOFECDEV=' + QuotedStr(dbdtFecOtorga.Text) + ' AND CODOFI=' + QuotedStr(xOfiDes) + ' ' + xbusqueda + ' ORDER BY ASOAPENOM';
   End;

   DM1.cdsPlantilla.Close;
   DM1.cdsPlantilla.DataRequest(xSQL);
   DM1.cdsPlantilla.Open;
   dbgPagosDevExcFSC.DataSource := dm1.dsPlantilla;
   TNumericField(DM1.cdsPlantilla.fieldbyname('MONTOSOL')).DisplayFormat := '###,###,###.#0';

   DM1.cdsPlantilla.First;
   While Not DM1.cdsPlantilla.Eof Do
   Begin
      xNumOfi := xNumOfi + 1;
      xMonOfi := xMonOfi + DM1.cdsPlantilla.FieldByName('MONTOSOL').AsCurrency;
      DM1.cdsPlantilla.Next
   End;
   Case xMst Of
      0: dbgPagosDevExcFSC.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones por Desembolsar : ';
      1: dbgPagosDevExcFSC.ColumnByName('ASOAPENOM').FooterValue := 'Devoluciones Desembolsados : ';
      2: dbgPagosDevExcFSC.ColumnByName('ASOAPENOM').FooterValue := 'Todas Las Devoluciones : ';
   End;
   dbgPagosDevExcFSC.ColumnByName('ASODNI').FooterValue := DM1.StrSpace(FormatFloat('###,##0', xNumOfi), 10);
   dbgPagosDevExcFSC.ColumnByName('MONTOSOL').FooterValue := FormatFloat('###,###.#0', xMonOfi);
End;

Procedure TfDesEfe.dbgPagosDevExcFSCDblClick(Sender: TObject);
Var
   Puntero: TBookmark;
   xAsoId, xNroDev: String;
Begin

   If TabSheet1.Showing Then
   begin
    DM1.xSal := 'DP';
    xASODNI:= DM1.cdsHijo.FieldByName('ASODNI').AsString;
   end;
   If TabSheet2.Showing Then
   begin
    DM1.xSal := 'DD';
    xASODNI:= DM1.cdsProvin.FieldByName('ASODNI').AsString;
   end;
   If TabSheet3.Showing Then
   begin
    DM1.xSal := 'DA';
    xASODNI:= DM1.cdsProf.FieldByName('ASODNI').AsString;
   end;
   If TabSheet4.Showing Then
   begin
    DM1.xSal := 'DF';
    xASODNI:= DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
   end;

   xAsoId := DM1.cdsPlantilla.FieldByName('ASOID').AsString;
   If (DM1.isAsociadoFallecido('ASOID', xAsoId)) Then
   Begin
      showmessage('Asociado es Fallecido');
      exit;
   End;

   xNroDev := DM1.cdsPlantilla.FieldByName('ASONUMDEV').AsString;

   If trim(DM1.cdsPlantilla.FieldByName('DOCUMENTO').AsString) = '' Then

      If DM1.ControlaEfectivo(xAsoid, DateToStr(DM1.FechaSys), DM1.xSal, DM1.wUsuario, DM1.xOfiDes, DM1.cdsPlantilla.FieldByName('MONTOSOL').AsCurrency) = False Then
      Begin
         MessageDlg('MONTO POR PAGAR NO PUEDE SER CUBIERTO POR ESTA CAJA!!! ', mtError, [mbYes], 0);
         Exit;
      End;

   If DM1.NivelUsuario(DM1.wUsuario) <> 1 Then
   Begin
      MessageDlg('NO ESTA AUTORIZADO A ESTA OPCION !!!', mtError, [mbOk], 0);
      Exit;
   End;

   If rdgEstDes.ItemIndex = 0 Then
   Begin
      If Length(Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString)) > 0 Then
      Begin
         If Trim(DM1.cdsPlantilla.FieldByName('USUARIO').AsString) <> Trim(DM1.wUsuario) Then
         Begin
            MessageDlg('Esta Transacción Fue Iniciada Por Otro USUARIO !!!', mtError, [mbOk], 0);
            Exit;
         End;
      End;
   End;

   Puntero := DM1.cdsPlantilla.GetBookmark;
   GrabaDesembolsoDevExcFsc;
   If DM1.CrgDescrip('ASOID=' + QuotedStr(xAsoId) + ' AND ASONUMDEV=' + QuotedStr(xNroDev), 'COB_DEV_EXC_FSC', 'FLGDES') <> 'S' Then DM1.cdsPlantilla.GotoBookmark(Puntero);

End;

Procedure TfDesEfe.GrabaDesembolsoDevExcFsc;
Var
   Puntero: TBookmark;
   xAsoId: String;
Begin

   If dbgPagosDevExcFSC.DataSource.DataSet.RecordCount = 0 Then Exit;
   xAsoId := DM1.cdsPlantilla.FieldByName('ASOID').AsString;
   Puntero := DM1.cdsPlantilla.GetBookmark;
   fPagEfe := tfPagEfe.Create(Self);
   Try
      z2bbtnBuscar.Enabled := False;
      z2bbtnAnula.Enabled := False;
      z2bbtnSalir.Enabled := False;
      z2bbtnValImp.Enabled := False;
      BitConciliar.Enabled := False;
      DM1.xSgr := 'DEF';

      fPagEfe.edtEstado.Text := DM1.RecuperaDatos('APO107', 'ASOTIPID', trim(DM1.cdsPlantilla.FieldByName('ASOTIPID').AsString), 'ASOTIPDES');
      fPagEfe.dbeEstado.Text := DM1.cdsPlantilla.FieldByName('ASOTIPID').AsString;
      fPagEfe.dbeCodMod.Text := DM1.cdsPlantilla.FieldByName('ASOCODMOD').AsString;
      fPagEfe.dbeApeNom.Text := DM1.cdsPlantilla.FieldByName('ASOAPENOM').AsString;
      fPagEfe.wEdtDni.Text := DM1.cdsPlantilla.FieldByName('ASODNI').AsString;
      fPagEfe.dbeDesembolso.Text := FormatFloat('###,###,###.#0', DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat);
      fPagEfe.dbeTelf1.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'ASOTELF1');
      fPagEfe.dbeTelf2.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'ASOTELF2');
      fPagEfe.mDirAso.Lines.Text := DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'ASODIR') + '  /  ' + DM1.RecuperaDatos('APO122', 'ZIPID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'ZIPID'), 'ZIPDES') + '  /  ' + DM1.RecuperaDatos('TGE121', 'DPTOID||CIUDID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'CIUDID'), 'CIUDDES') + '  /  ' + DM1.RecuperaDatos('APO158', 'DPTOID', DM1.RecuperaDatos('APO201', 'ASOID', Trim(DM1.cdsPlantilla.FieldByName('ASOID').AsString), 'DPTOID'), 'DPTODES');

// Inicio HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos
      fPagEfe.pnlRedondeo.Visible:=False;
      if DM1.FRoundUp_ORA(DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat,1)<>DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat then
      begin
         fPagEfe.dbeDesembolsoRed.Text := FormatFloat('###,###,###.#0', DM1.FRoundUp_ORA(DM1.cdsPlantilla.FieldByName('MONTOSOL').AsFloat,1));
         fPagEfe.pnlRedondeo.Visible:=True;
      end;
// Fin  HPC_201902_CAJ   : Redondeo a favor del docente en Ingresos y Egresos

      If Trim(DM1.CrgDescrip('ASOID=' + QuotedStr(Trim(xAsoId)), 'APO201', 'ACTARCREN')) = 'S' Then
      Else
      Begin
         MessageDlg('ASOCIADO NO VALIDADO CON RENIEC / NO Procede Desembolso !!! ', mtError, [mbYes], 0);
         Exit;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Ft') Then
      Begin
         MessageDlg('ASOCIADO SIN FOTO / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      If Not DM1.ExistImagen(xAsoId, 'Fr') Then
      Begin
         MessageDlg('ASOCIADO SIN FIRMA / NO Procede Desembolso!!!', mtError, [mbOk], 0);
         fPagEfe.z2bbtnImprime.Visible := False;
         fPagEfe.z2bbtnAcepta.Visible := False;
      End;

      DM1.xMstRn := 'Efe';
      //DM1.CargaDatosReniec(DM1.cdsPlantilla.FieldByName('ASODNI').AsString);
      fPagEfe.Showmodal;
   Finally
      fPagEfe.Free;
   End;
End;

Procedure TfDesEfe.dbgPagosDevExcFSCDrawDataCell(Sender: TObject;
   Const Rect: TRect; Field: TField; State: TGridDrawState);
Begin
   If DM1.cdsPlantilla.FieldByName('FLGDES').AsString = 'N' Then
   Begin
      dbgPagosDevExcFSC.Canvas.Font.Color := clRed;
      dbgPagosDevExcFSC.DefaultDrawDataCell(rect, Field, State);
   End;
   If DM1.cdsPlantilla.FieldByName('FLGDES').AsString = 'S' Then
   Begin
      dbgPagosDevExcFSC.Canvas.Font.Color := clGreen;
      dbgPagosDevExcFSC.DefaultDrawDataCell(rect, Field, State);
   End;
   If DM1.cdsPlantilla.FieldByName('FLGDES').AsString = 'E' Then
   Begin
      dbgPagosDevExcFSC.Canvas.Font.Color := clTeal;
      dbgPagosDevExcFSC.DefaultDrawDataCell(rect, Field, State);
   End;
End;
//INICIO CAJ_202201_HPC
// Procedimiento para ejecutar la forma de reimpresión de recibos de efectivo
procedure TfDesEfe.fcsreirecefeClick(Sender: TObject);
begin

   Try
      FreimRecDes := TFreimRecDes.create(self);
      FreimRecDes.Showmodal;
   Finally
      FreimRecDes.Free;
   End;
end;
//FIN CAJ_202201_HPC
End.


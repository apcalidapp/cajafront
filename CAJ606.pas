Unit CAJ606;
////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ606.pas
// Formulario              : fAsigDep
// Fecha de Creación       : 01/01/2010
// Autor                   : Hugo Noriega
// Objetivo                : Asignación de Depositos
////////////////////////////////////////////////////////////////////////

// Actualizaciones      :
// HPC_201301_CAJ  : 07/01/2012 - comparación adicional por cambio de año.
// SPP_201301_CAJ  : Se realiza el pase a producción a partir del pase HPC_201301_CAJ
// CAJ_202201_HPC  : Mejoras en el modulo de Caja  
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, wwdblook, fcButton,
   fcImgBtn, fcShapeBtn, ExtCtrls;

Type
   TfAsigDep = Class(TForm)
      dtgDetOfi: TwwDBGrid;
      pDatos: TPanel;
      lblOrdPag: TLabel;
      lblCantidad: TLabel;
      lblImporte: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Shape1: TShape;
      BitSave: TfcShapeBtn;
      DBLUsuarios: TwwDBLookupCombo;
      Label1: TLabel;
      Panel1: TPanel;
      EdtUsuNom: TEdit;
      lblFecAsig: TLabel;
      Shape2: TShape;
      Label5: TLabel;
      lblNroOficio: TLabel;
      Label6: TLabel;
      Shape3: TShape;
      Btnrevierte: TfcShapeBtn;
      z2bbtnSalir: TfcShapeBtn;
      Procedure z2bbtnSalirClick(Sender: TObject);
      Procedure DBLUsuariosChange(Sender: TObject);
      Procedure dtgDetOfiRowChanged(Sender: TObject);
      Procedure BitSaveClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure BtnrevierteClick(Sender: TObject);

   Private
    { Private declarations }
      Function VrfAsignacion(xOficio, xOrdPago: String): Boolean;
      Procedure MstDetalles;
   Public
    { Public declarations }
   End;

Var
   fAsigDep: TfAsigDep;

Implementation

////////////////////////////////////////////////////////////////////
// HPP_200903_CAJ - JCARBONEL                                                 //
// los cambios indicados como HPP_200903_CAJ (HPP_200901_CAJ)     //
// es para reestablecer los cambios asignados en HPP_200901_CAJ   //
// se omitió por error en HPP_200902_CAJ                          //
////////////////////////////////////////////////////////////////////

Uses CAJDM1;

{$R *.dfm}

Procedure TfAsigDep.z2bbtnSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfAsigDep.DBLUsuariosChange(Sender: TObject);
Begin
   If DM1.cdsQry2.Locate('USUARIO', VarArrayof([DBLUsuarios.Text]), []) Then
   Begin
      EdtUsuNom.Text := DM1.cdsQry2.fieldbyname('USERNOM').AsString;
   End
   Else
   Begin
      If Length(DBLUsuarios.Text) <> 2 Then
      Begin
         Beep;
         EdtUsuNom.Text := '';
      End;
   End;
End;

Procedure TfAsigDep.dtgDetOfiRowChanged(Sender: TObject);
Begin
   lblOrdPag.Caption := DM1.cdsPadre.FieldByName('NUMORDPAG').AsString;
   lblCantidad.Caption := DM1.cdsPadre.FieldByName('CANTIDAD').AsString;
   lblImporte.Caption := DM1.FormatoNumeros(DM1.cdsPadre.FieldByName('MONTO').AsString);
   lblNroOficio.Caption := DM1.cdsOfDes.FieldByName('NOFID').AsString;
   MstDetalles;
End;

Procedure TfAsigDep.BitSaveClick(Sender: TObject);
Var
   xSQL: String;
   Boton: Integer;
Begin
   If Length(Trim(EdtUsuNom.Text)) = 0 Then
   Begin
      MessageDlg('DEBE SELECCIONAR UN CAJERO(A), PARA ASIGNACION!!!', mtError, [mbOk], 0);
      Exit;
   End;

   Boton := Application.MessageBox('¿Está Seguro De Asignar Este Deposito Al Cajero(a) ?',
      'Sistema de Caja', MB_YESNO + MB_ICONQUESTION);
   If Boton = ID_YES Then
   Begin
      If VrfAsignacion(DM1.cdsOfDes.FieldByName('NOFID').AsString, DM1.cdsPadre.FieldByName('NUMORDPAG').AsString) Then
//INICIO CAJ_202201_HPC
         xSQL := 'UPDATE CAJ_ASI_DEP_USU'
            + ' SET USERID = ' + QuotedStr(DBLUsuarios.Text) + ','
            + '    USUASIG = ' + QuotedStr(DM1.wUsuario) + ','
            + '    FECASIG = ' + QuotedStr(DateToStr(DM1.FechaSys)) + ','
            + '    OBSDEP = ''REASIGNADO'''
            + ' WHERE NROFICIO=' + QuotedStr(lblNroOficio.Caption)
            + ' AND ORDPAGO=' + QuotedStr(lblOrdPag.Caption)
      Else
         xSQL := 'INSERT INTO CAJ_ASI_DEP_USU(USERID,USUASIG,FECASIG,NROFICIO,ORDPAGO) '
            + 'VALUES (' + QuotedStr(DBLUsuarios.Text) + ','
            + QuotedStr(DM1.wUsuario) + ','
            + QuotedStr(DateToStr(DM1.FechaSys)) + ','
            + QuotedStr(lblNroOficio.Caption) + ','
            + QuotedStr(lblOrdPag.Caption) + ')';
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      MstDetalles;
      BitSave.Enabled := False;
      MessageDlg('La asignación fue registrado correctamente.', mtConfirmation, [mbOk], 0);
//FIN CAJ_202201_HPC
   End;
End;

Function TfAsigDep.VrfAsignacion(xOficio, xOrdPago: String): Boolean;
Var
   xSQL: String;
Begin
   Result := False;
//INICIO PRE_202201_HPC
   xSQL := 'SELECT USERID, OBSDEP '
          +'  FROM CAJ_ASI_DEP_USU '
          +' WHERE NROFICIO = ' + QuotedStr(xOficio)
          +'   AND ORDPAGO = ' + QuotedStr(xOrdPago)
          +'   AND TO_CHAR(FECASIG,''YYYY'') = TO_CHAR(SYSDATE,''YYYY'')';
//FIN PRE_202201_HPC
   If DM1.CountReg(xSQL) > 0 Then Result := True;
End;

Procedure TfAsigDep.MstDetalles;
Begin
   If VrfAsignacion(DM1.cdsOfDes.FieldByName('NOFID').AsString, DM1.cdsPadre.FieldByName('NUMORDPAG').AsString) Then
   Begin
      DBLUsuarios.Text := DM1.CrgDescrip('NROFICIO=' + QuotedStr(DM1.cdsOfDes.FieldByName('NOFID').AsString)
                                       + ' AND ORDPAGO=' + QuotedStr(DM1.cdsPadre.FieldByName('NUMORDPAG').AsString),
                                              'CAJ_ASI_DEP_USU', 'USERID');
      lblFecAsig.Caption := DM1.CrgDescrip('NROFICIO=' + QuotedStr(DM1.cdsOfDes.FieldByName('NOFID').AsString)
                                       + ' AND ORDPAGO=' + QuotedStr(DM1.cdsPadre.FieldByName('NUMORDPAG').AsString),
                                              'CAJ_ASI_DEP_USU', 'FECASIG');
      BitSave.Enabled := False;
      Btnrevierte.Enabled := True;
      DBLUsuarios.Enabled := False;
   End
   Else
   Begin
      DBLUsuarios.Text := '';
      lblFecAsig.Caption := '';
      BitSave.Enabled := True;
      Btnrevierte.Enabled := False;
      DBLUsuarios.Enabled := True;
   End;
End;

Procedure TfAsigDep.FormActivate(Sender: TObject);
Begin
   MstDetalles;
//INICIO PRE_202201_HPC
   If Trim(DBLUsuarios.Text) = '' Then
   Begin
      Btnrevierte.Enabled := False;
      BitSave.Enabled := True;
      DBLUsuarios.Enabled := True;
   End
   Else
   Begin
      DBLUsuarios.Enabled := False;   
      Btnrevierte.Enabled := True;
      BitSave.Enabled := False;
   End;   
//FIN PRE_202201_HPC
End;

Procedure TfAsigDep.BtnrevierteClick(Sender: TObject);
Var
   Boton: Integer;
   xSql: String;
Begin
//INICIO PRE_202201_HPC
   xSql := 'SELECT DOCDEP  FROM CAJ_ASI_DEP_USU WHERE NROFICIO = '+QuotedStr(DM1.cdsOfDes.FieldByName('NOFID').AsString)
   +'   AND ORDPAGO = '+QuotedStr(DM1.cdsPadre.FieldByName('NUMORDPAG').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('DOCDEP').AsString = 'PROCESADO' Then
   Begin
     MessageDlg('Orden de pago ya se encuentra procesada. No puede ser revertida.', mtConfirmation, [mbOk], 0);
     Exit;
   End;
  
   Boton := Application.MessageBox('¿Está seguro de revertir este depósito al cajero(a) ?',
                                    'Sistema de Caja', MB_YESNO + MB_ICONQUESTION);
   If Boton = ID_YES Then
   Begin
      xSQL := 'DELETE FROM DB2ADMIN.CAJ_ASI_DEP_USU'
             +' WHERE NROFICIO = ' + QuotedStr(DM1.cdsOfDes.FieldByName('NOFID').AsString)
             +' AND ORDPAGO = ' + QuotedStr(DM1.cdsPadre.FieldByName('NUMORDPAG').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSQL);
      xSQL := 'UPDATE CAJ_TRA_DET SET DOCDEPCTA = NULL, USURES = NULL,  FECDEPCTA = NULL'
             +' WHERE NROFICIO = ' + QuotedStr(DM1.cdsOfDes.FieldByName('NOFID').AsString)
             +' AND NUMORDPAG = ' + QuotedStr(DM1.cdsPadre.FieldByName('NUMORDPAG').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DBLUsuarios.text := '';
      lblFecAsig.Caption := '';
      EdtUsuNom.text   := '';
      MessageDlg('La operación ya fue revertida!!!', mtConfirmation, [mbOk], 0);
      btnRevierte.Enabled := False;
      DBLUsuarios.Enabled := True;
      BitSave.Enabled     := True;
   End;
//FIN PRE_202201_HPC
End;

End.


program CAJ000;
uses
  Forms,
  Windows,
  Msgdlgs,
  CAJDM1 in 'CAJDM1.pas' {DM1: TDataModule},
  CAJ001 in 'CAJ001.pas' {FPrincipal},
  CAJ201 in 'CAJ201.pas' {fIngCaja},
  CAJ201a in 'CAJ201a.pas' {FOtorPre},
  CAJ201b in 'CAJ201b.pas' {fCronoPag},
  CAJ201c in 'CAJ201c.pas' {fNPago},
  CAJ201d in 'CAJ201d.pas' {fDetPagos},
  CAJ201e in 'CAJ201e.pas' {fMenObs},
  CAJ301 in 'CAJ301.pas' {fCobAport},
  CAJ301a in 'CAJ301a.pas' {fPagAnter},
  CAJ301b in 'CAJ301b.pas' {fRegApor},
  CAJ401 in 'CAJ401.pas' {fDesEfe},
  CAJ401a in 'CAJ401a.pas' {fPagEfe},
  CAJ401b in 'CAJ401b.pas' {fAutCieCaja},
  CAJ401c in 'CAJ401c.pas' {fConcDes},
  CAJ501 in 'CAJ501.pas' {fRepFPago},
  CAJ401d in 'CAJ401d.pas' {fRDesEfe},
  CAJ101 in 'CAJ101.pas' {fNivAcceso},
  CAJ100 in 'CAJ100.pas' {fDatReniec},
  CAJ602 in 'CAJ602.pas' {fEstOrigen},
  CAJ603 in 'CAJ603.pas' {fContApeCie},
  CAJ604 in 'CAJ604.pas' {fAperCaja},
  CAJ605 in 'CAJ605.pas' {fDepCuenta},
  CAJ606 in 'CAJ606.pas' {fAsigDep},
  CAJ607 in 'CAJ607.pas' {fRenDepCta},
  CAJ608 in 'CAJ608.pas' {fDetDepCta},
  CAJ609 in 'CAJ609.pas' {fConDep},
  CAJ610 in 'CAJ610.pas' {fMovCaja},
  CAJ611 in 'CAJ611.pas' {fDepIndv},
  CAJ612 in 'CAJ612.pas' {fImpMovCja},
  CAJ111 in 'CAJ111.pas' {fManCon},
  CAJ112 in 'CAJ112.pas' {fManConAgr},
  CAJ201f in 'CAJ201f.pas' {fDetReg},
  CAJ613 in 'CAJ613.pas' {fComAnulados},
  CAJ401e in 'CAJ401e.pas' {fDesEnEspera},
  CAJ614 in 'CAJ614.pas' {fOperaCaja},
  CAJF001 in 'CAJF001.pas' {fDeuFSC},
  CAJF002 in 'CAJF002.pas' {fDevFsc},
  COBF005 in 'COBF005.pas' {fDetalleDevFSC},
  CAJ601 in 'CAJ601.pas' {fEstaDisticas},
  CAJ615 in 'CAJ615.pas' {FCobEfec},
  CAJ620 in 'CAJ620.pas' {FDepProsegur},
  CAJ310 in 'CAJ310.pas' {FIngxSobFisico},
  CAJ630 in 'CAJ630.pas' {FEgrxFaltFisico},
  COBD001 in 'COBD001.pas' {FNuevoPago},
  CAJ616 in 'CAJ616.pas' {FEgrEfec},
  CAJ020 in 'CAJ020.pas' {FCtrlAcceso},
  CAJ022 in 'CAJ022.pas' {FCPassw},
  CAJ302 in 'CAJ302.pas' {fSupControl},
  CAJ202 in 'CAJ202.pas' {FPlanillaCD},
  CAJ203 in 'CAJ203.pas' {FPlanillaDet},
  CAJ204 in 'CAJ204.pas' {FEditaPago},
  CAJ206 in 'CAJ206.pas' {FCambioAgendados},
  CAJ205 in 'CAJ205.pas' {FCntCompraDeu};

{$R *.RES}
var
  HMutex: THandle;
begin
  HMutex := CreateMutex (nil, False, 'OneCopyMutexCAJ');
  if WaitForSingleObject (HMutex, 0) <> wait_TimeOut then
   begin
    Application.Initialize;
    Application.Title := 'Caja';
  Application.CreateForm(TDM1, DM1);
  Application.Run;
   end
 else
  ErrorMsg('Modulo de Caja', 'Ya se Encuentra en ejecución el Modulo');
end.


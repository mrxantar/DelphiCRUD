program Project1;

uses
  Vcl.Forms,
  uDataModule in 'uDataModule.pas' {DataModule2: TDataModule},
  uMainForm in 'uMainForm.pas' {Form1},
  uEditCar in 'uEditCar.pas' {FormEditCar},
  uEditDriver in 'uEditDriver.pas' {FormEditDriver},
  uEditTaxi in 'uEditTaxi.pas' {FormEditTaxi},
  uCleanupThread in 'uCleanupThread.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDataModule2, DataModule2);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TFormEditCar, FormEditCar);
  Application.CreateForm(TFormEditDriver, FormEditDriver);
  Application.CreateForm(TFormEditTaxi, FormEditTaxi);
  Application.Run;
end.

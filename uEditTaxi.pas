unit uEditTaxi;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Vcl.ComCtrls,
  Vcl.StdCtrls, Data.DB, FireDAC.Comp.Client;

type
  TFormEditTaxi = class(TForm)
    lcmbCar: TDBLookupComboBox;
    lcmbDriver: TDBLookupComboBox;
    chkIsActive: TCheckBox;
    dtpStartDate: TDateTimePicker;
    btnOk: TButton;
    btnCancel: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FIsEdit: Boolean;
    FRecordID: Integer;
    FCarID: Integer;
    FDriverID: Integer;
  public
    procedure InitForAdd;
    procedure InitForEdit(ID: Integer);
    property CarID: Integer read FCarID;
    property DriverID: Integer read FDriverID;
  end;

var
  FormEditTaxi: TFormEditTaxi;

implementation

{$R *.dfm}

uses
  uDataModule;

procedure TFormEditTaxi.InitForAdd;
begin
  FIsEdit := False;
  FRecordID := 0;
  FCarID := 0;
  FDriverID := 0;
  Caption := 'Добавление экипажа';
  chkIsActive.Checked := True;
  dtpStartDate.Date := Date;

  lcmbCar.KeyValue := Null;
  lcmbDriver.KeyValue := Null;

  // Настройка ComboBox
  lcmbCar.ListSource := DataModule2.dsCars;
  lcmbCar.KeyField := 'ID';
  lcmbCar.ListField := 'Number';

  lcmbDriver.ListSource := DataModule2.dsDrivers;
  lcmbDriver.KeyField := 'ID';
  lcmbDriver.ListField := 'FullName';
end;

procedure TFormEditTaxi.InitForEdit(ID: Integer);
begin
  FIsEdit := True;
  FRecordID := ID;
  Caption := 'Редактирование экипажа';

  // СНАЧАЛА настраиваем ListSource!
  lcmbCar.ListSource := DataModule2.dsCars;
  lcmbCar.KeyField := 'ID';
  lcmbCar.ListField := 'Number';

  lcmbDriver.ListSource := DataModule2.dsDrivers;
  lcmbDriver.KeyField := 'ID';
  lcmbDriver.ListField := 'FullName';

  // Читаем текущие значения из БД
  if DataModule2.FDQueryTaxis.Locate('ID', ID, []) then
  begin
    chkIsActive.Checked := DataModule2.FDQueryTaxis.FieldByName('IsActive').AsBoolean;
    dtpStartDate.Date := DataModule2.FDQueryTaxis.FieldByName('StartDate').AsDateTime;

    // Сохраняем текущие ID
    FCarID := DataModule2.FDQueryTaxis.FieldByName('CarID').AsInteger;
    FDriverID := DataModule2.FDQueryTaxis.FieldByName('DriverID').AsInteger;

    // Устанавливаем значения в ComboBox (ПОСЛЕ настройки ListSource!)
    lcmbCar.KeyValue := FCarID;
    lcmbDriver.KeyValue := FDriverID;
  end;
end;

procedure TFormEditTaxi.FormShow(Sender: TObject);
begin
  lcmbCar.SetFocus;
end;

procedure TFormEditTaxi.btnOkClick(Sender: TObject);
begin
  if VarIsNull(lcmbCar.KeyValue) then
  begin
    ShowMessage('Выберите машину из списка!');
    lcmbCar.SetFocus;
    Exit;
  end;
  if VarIsNull(lcmbDriver.KeyValue) then
  begin
    ShowMessage('Выберите водителя из списка!');
    lcmbDriver.SetFocus;
    Exit;
  end;

  // Сохраняем выбранные значения в свойства
  FCarID := VarAsType(lcmbCar.KeyValue, varInteger);
  FDriverID := VarAsType(lcmbDriver.KeyValue, varInteger);

  ModalResult := mrOk;
end;

end.

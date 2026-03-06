unit uDataModule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FireDAC.Phys.SQLiteWrapper.Stat, Vcl.Dialogs, uCleanupThread, System.IOUtils,
  System.UITypes, System.Variants;

type
  TDataModule2 = class(TDataModule)
    FDConnection1: TFDConnection;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    FDQueryCars: TFDQuery;
    FDQueryDrivers: TFDQuery;
    FDQueryTaxis: TFDQuery;
    dsCars: TDataSource;
    dsDrivers: TDataSource;
    dsTaxis: TDataSource;
  private
    FCleanupThread: TCleanupThread;
    FDBPath: string;
    procedure CreateDefaultData;
  public
    procedure InitializeDatabase;
    procedure LoadData;
    procedure StartCleanupThread;
    procedure StopCleanupThread;

    // CRUD методы для Cars
    procedure AddCar;
    procedure EditCar;
    procedure DeleteCar;

    // CRUD методы для Drivers
    procedure AddDriver;
    procedure EditDriver;
    procedure DeleteDriver;

    // CRUD методы для Taxis
    procedure AddTaxi;
    procedure EditTaxi;
    procedure DeleteTaxi;
  end;

var
  DataModule2: TDataModule2;

implementation

{$R *.dfm}

uses
  uEditCar, uEditDriver, uEditTaxi;

procedure TDataModule2.InitializeDatabase;
var
  NeedCreate: Boolean;
begin
  FDBPath := ExtractFilePath(ParamStr(0)) + 'Taxis.db';
  NeedCreate := not FileExists(FDBPath);

  FDConnection1.Params.Clear;
  FDConnection1.Params.Add('DriverID=SQLite');
  FDConnection1.Params.Add('Database=' + FDBPath);
  FDConnection1.LoginPrompt := False;
  FDConnection1.Connected := True;

  if NeedCreate then
    CreateDefaultData;
end;

procedure TDataModule2.CreateDefaultData;
begin
  FDConnection1.ExecSQL(
    'CREATE TABLE Cars (' +
    'ID INTEGER PRIMARY KEY AUTOINCREMENT, ' +
    'Model VARCHAR(50), ' +
    'Number VARCHAR(20), ' +
    'Color VARCHAR(30), ' +
    'Year INTEGER)'
  );
  FDConnection1.ExecSQL(
    'CREATE TABLE Drivers (' +
    'ID INTEGER PRIMARY KEY AUTOINCREMENT, ' +
    'FullName VARCHAR(100), ' +
    'LicenseNumber VARCHAR(20), ' +
    'Phone VARCHAR(20), ' +
    'Experience INTEGER)'
  );
  FDConnection1.ExecSQL(
    'CREATE TABLE Taxis (' +
    'ID INTEGER PRIMARY KEY AUTOINCREMENT, ' +
    'CarID INTEGER NOT NULL,' +
    'DriverID INTEGER NOT NULL,' +
    'IsActive BOOLEAN DEFAULT 1, ' +
    'StartDate DATE, ' +
    'FOREIGN KEY (CarID) REFERENCES Cars(ID), ' +
    'FOREIGN KEY (DriverID) REFERENCES Drivers(ID))'
  );

  FDConnection1.ExecSQL(
    'INSERT INTO Cars (Model, Number, Color, Year) VALUES ' +
    '(''Toyota Camri'', ''Т465ТС'', ''Белый'', 2020), ' +
    '(''Ford Focus'', ''О956ХЕ'', ''Чёрный'', 2019), ' +
    '(''Hyundai Solaris'', ''В349УК'', ''Серый'', 2021)'
  );
  FDConnection1.ExecSQL(
    'INSERT INTO Drivers (FullName, LicenseNumber, Phone, Experience) VALUES ' +
    '(''Иванов Иван Иванович'', ''1820598269'', ''79129051459'', 5), ' +
    '(''Петров Пётр Петрович'', ''1810673910'', ''79221082387'', 8), ' +
    '(''Васильев Василий Васильевич'', ''1805381204'', ''79123573017'', 3)'
  );
  FDConnection1.ExecSQL(
    'INSERT INTO Taxis (CarID, DriverID, IsActive, StartDate) VALUES ' +
    '(1, 1, 1, date(''now'')), ' +
    '(2, 2, 1, date(''now'')), ' +
    '(3, 3, 1, date(''now''))'
  );
  FDConnection1.Commit;
end;

procedure TDataModule2.LoadData;
begin
  // Cars
  FDQueryCars.Close;
  FDQueryCars.SQL.Text := 'SELECT * FROM Cars';
  FDQueryCars.UpdateOptions.KeyFields := 'ID';
  FDQueryCars.UpdateOptions.UpdateMode := upWhereKeyOnly;
  FDQueryCars.Open;

  // Drivers
  FDQueryDrivers.Close;
  FDQueryDrivers.SQL.Text := 'SELECT * FROM Drivers';
  FDQueryDrivers.UpdateOptions.KeyFields := 'ID';
  FDQueryDrivers.UpdateOptions.UpdateMode := upWhereKeyOnly;
  FDQueryDrivers.Open;

  // Taxis
  FDQueryTaxis.Close;
  FDQueryTaxis.SQL.Text :=
    'SELECT c.ID, c.CarID, c.DriverID, c.IsActive, c.StartDate, ' +
    'm.Number as CarNumber, d.FullName as DriverName ' +
    'FROM Taxis c ' +
    'LEFT JOIN Cars m ON c.CarID = m.ID ' +
    'LEFT JOIN Drivers d ON c.DriverID = d.ID';
  FDQueryTaxis.UpdateOptions.KeyFields := 'ID';
  FDQueryTaxis.UpdateOptions.UpdateMode := upWhereKeyOnly;
  FDQueryTaxis.Open;
end;

procedure TDataModule2.StartCleanupThread;
var
  DBPath: string;
begin
  if FCleanupThread = nil then
  begin
    DBPath := FDConnection1.Params.Values['Database'];
    FCleanupThread := TCleanupThread.Create(DBPath, 30000);
    FCleanupThread.Start;
  end;
end;

procedure TDataModule2.StopCleanupThread;
begin
  if FCleanupThread <> nil then
  begin
    FCleanupThread.Terminate;
    FCleanupThread.WaitFor;
    FCleanupThread.Free;
    FCleanupThread := nil;
  end;
end;

// --- Cars Methods ---
procedure TDataModule2.AddCar;
var
  Form: TFormEditCar;
begin
  Form := TFormEditCar.Create(nil);
  try
    Form.InitForAdd(FDQueryCars);
    if Form.ShowModal = mrOk then
    begin
      FDQueryCars.Append;
      try
        FDQueryCars.FieldByName('Model').AsString := Form.edtModel.Text;
        FDQueryCars.FieldByName('Number').AsString := Form.edtNumber.Text;
        FDQueryCars.FieldByName('Color').AsString := Form.edtColor.Text;
        FDQueryCars.FieldByName('Year').AsInteger := StrToIntDef(Form.edtYear.Text, 0);
        FDQueryCars.Post;
      except
        FDQueryCars.Cancel;
        raise;
      end;
    end;
  finally
    Form.Free;
  end;
end;

procedure TDataModule2.EditCar;
var
  Form: TFormEditCar;
  ID: Integer;
begin
  if FDQueryCars.IsEmpty then Exit;
  ID := FDQueryCars.FieldByName('ID').AsInteger;

  Form := TFormEditCar.Create(nil);
  try
    Form.InitForEdit(FDQueryCars, ID);
    if Form.ShowModal = mrOk then
    begin
      FDQueryCars.Edit;
      try
        FDQueryCars.FieldByName('Model').AsString := Form.edtModel.Text;
        FDQueryCars.FieldByName('Number').AsString := Form.edtNumber.Text;
        FDQueryCars.FieldByName('Color').AsString := Form.edtColor.Text;
        FDQueryCars.FieldByName('Year').AsInteger := StrToIntDef(Form.edtYear.Text, 0);
        FDQueryCars.Post;
      except
        FDQueryCars.Cancel;
        raise;
      end;
    end;
  finally
    Form.Free;
  end;
end;

procedure TDataModule2.DeleteCar;
begin
  if not FDQueryCars.IsEmpty then
  begin
    if MessageDlg('Удалить запись?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      FDQueryCars.Delete;
  end;
end;

// --- Drivers Methods ---
procedure TDataModule2.AddDriver;
var
  Form: TFormEditDriver;
begin
  Form := TFormEditDriver.Create(nil);
  try
    Form.InitForAdd(FDQueryDrivers);
    if Form.ShowModal = mrOk then
    begin
      FDQueryDrivers.Append;
      try
        FDQueryDrivers.FieldByName('FullName').AsString := Form.edtFullName.Text;
        FDQueryDrivers.FieldByName('LicenseNumber').AsString := Form.edtLicenseNumber.Text;
        FDQueryDrivers.FieldByName('Phone').AsString := Form.edtPhone.Text;
        FDQueryDrivers.FieldByName('Experience').AsInteger := StrToIntDef(Form.edtExperience.Text, 0);
        FDQueryDrivers.Post;
        FDQueryDrivers.Refresh;
      except
        FDQueryDrivers.Cancel;
        raise;
      end;
    end;
  finally
    Form.Free;
  end;
end;

procedure TDataModule2.EditDriver;
var
  Form: TFormEditDriver;
  ID: Integer;
begin
  if FDQueryDrivers.IsEmpty then Exit;
  ID := FDQueryDrivers.FieldByName('ID').AsInteger;

  Form := TFormEditDriver.Create(nil);
  try
    Form.InitForEdit(FDQueryDrivers, ID);
    if Form.ShowModal = mrOk then
    begin
      FDQueryDrivers.Edit;
      try
        FDQueryDrivers.FieldByName('FullName').AsString := Form.edtFullName.Text;
        FDQueryDrivers.FieldByName('LicenseNumber').AsString := Form.edtLicenseNumber.Text;
        FDQueryDrivers.FieldByName('Phone').AsString := Form.edtPhone.Text;
        FDQueryDrivers.FieldByName('Experience').AsInteger := StrToIntDef(Form.edtExperience.Text, 0);
        FDQueryDrivers.Post;
        FDQueryDrivers.Refresh;
      except
        FDQueryDrivers.Cancel;
        raise;
      end;
    end;
  finally
    Form.Free;
  end;
end;

procedure TDataModule2.DeleteDriver;
begin
  if not FDQueryDrivers.IsEmpty then
  begin
    if MessageDlg('Удалить запись?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      FDQueryDrivers.Delete;
  end;
end;

// --- Taxis Methods ---
procedure TDataModule2.AddTaxi;
var
  Form: TFormEditTaxi;
begin
  // ПРОВЕРКА перед открытием формы
  if FDQueryCars.IsEmpty then
  begin
    ShowMessage('Сначала добавьте машины!');
    Exit;
  end;
  if FDQueryDrivers.IsEmpty then
  begin
    ShowMessage('Сначала добавьте водителей!');
    Exit;
  end;

  FormEditTaxi := TFormEditTaxi.Create(Self);
  try
    FormEditTaxi.InitForAdd();
    if FormEditTaxi.ShowModal = mrOk then
    begin
      var CarID := FormEditTaxi.lcmbCar.KeyValue;
      var DriverID := FormEditTaxi.lcmbDriver.KeyValue;

      if VarIsNull(CarID) or VarIsNull(DriverID) then
      begin
        ShowMessage('Ошибка: не выбраны машина или водитель!');
        Exit;
      end;

      // Важно: используем Insert вместо Append для явной вставки
      FDQueryTaxis.Insert;
      try
        FDQueryTaxis.FieldByName('CarID').AsInteger := VarAsType(CarID, varInteger);
        FDQueryTaxis.FieldByName('DriverID').AsInteger := VarAsType(DriverID, varInteger);
        FDQueryTaxis.FieldByName('IsActive').AsBoolean := FormEditTaxi.chkIsActive.Checked;
        FDQueryTaxis.FieldByName('StartDate').AsDateTime := FormEditTaxi.dtpStartDate.Date;
        FDQueryTaxis.Post;
        FDQueryTaxis.Refresh;  // Обязательно обновляем грид
      except
        FDQueryTaxis.Cancel;
        ShowMessage('Ошибка сохранения: ' + ExceptObject.ClassName);
        raise;
      end;
    end;
  finally
    FormEditTaxi.Free;
  end;
end;

procedure TDataModule2.EditTaxi;
var
  Form: TFormEditTaxi;
  ID: Integer;
begin
  if FDQueryTaxis.IsEmpty then Exit;
  ID := FDQueryTaxis.FieldByName('ID').AsInteger;

  Form := TFormEditTaxi.Create(nil);
  try
    Form.InitForEdit(ID);  // Передаём ТОЛЬКО ID, не Query!
    if Form.ShowModal = mrOk then
    begin
      FDQueryTaxis.Edit;
      try
        // Сохраняем CarID и DriverID из свойств формы!
        FDQueryTaxis.FieldByName('CarID').AsInteger := Form.CarID;
        FDQueryTaxis.FieldByName('DriverID').AsInteger := Form.DriverID;
        FDQueryTaxis.FieldByName('IsActive').AsBoolean := Form.chkIsActive.Checked;
        FDQueryTaxis.FieldByName('StartDate').AsDateTime := Form.dtpStartDate.Date;
        FDQueryTaxis.Post;
        FDQueryTaxis.Refresh;
      except
        FDQueryTaxis.Cancel;
        raise;
      end;
    end;
  finally
    Form.Free;
  end;
end;

procedure TDataModule2.DeleteTaxi;
begin
  if not FDQueryTaxis.IsEmpty then
  begin
    if MessageDlg('Удалить запись?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      FDQueryTaxis.Delete;
  end;
end;

end.

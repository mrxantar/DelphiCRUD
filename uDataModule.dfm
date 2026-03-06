object DataModule2: TDataModule2
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Left = 40
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 160
  end
  object FDQueryCars: TFDQuery
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvLockWait]
    UpdateOptions.LockWait = True
    UpdateOptions.KeyFields = 'ID'
    Left = 32
    Top = 120
  end
  object FDQueryDrivers: TFDQuery
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvLockWait]
    UpdateOptions.LockWait = True
    UpdateOptions.KeyFields = 'ID'
    Left = 104
    Top = 120
  end
  object FDQueryTaxis: TFDQuery
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvLockWait]
    UpdateOptions.LockWait = True
    UpdateOptions.KeyFields = 'ID'
    UpdateOptions.AutoIncFields = 'ID'
    Left = 176
    Top = 120
  end
  object dsCars: TDataSource
    DataSet = FDQueryCars
    Left = 48
    Top = 232
  end
  object dsDrivers: TDataSource
    DataSet = FDQueryDrivers
    Left = 128
    Top = 232
  end
  object dsTaxis: TDataSource
    DataSet = FDQueryTaxis
    Left = 208
    Top = 232
  end
end

object FormEditTaxi: TFormEditTaxi
  Left = 0
  Top = 0
  Caption = 'FormEditTaxi'
  ClientHeight = 157
  ClientWidth = 202
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = -1
    Top = 3
    Width = 51
    Height = 15
    Caption = #1052#1072#1096#1080#1085#1072':'
  end
  object Label2: TLabel
    Left = 0
    Top = 29
    Width = 54
    Height = 15
    Caption = #1042#1086#1076#1080#1090#1077#1083#1100':'
  end
  object Label3: TLabel
    Left = 0
    Top = 55
    Width = 98
    Height = 15
    Caption = #1044#1072#1090#1072' '#1085#1072#1079#1085#1072#1095#1077#1085#1080#1103': '
  end
  object lcmbCar: TDBLookupComboBox
    Left = 56
    Top = 0
    Width = 145
    Height = 23
    DataField = 'CarID'
    KeyField = 'ID'
    ListField = 'Number'
    ListSource = DataModule2.dsCars
    TabOrder = 0
  end
  object lcmbDriver: TDBLookupComboBox
    Left = 60
    Top = 26
    Width = 145
    Height = 23
    DataField = 'DriverID'
    KeyField = 'ID'
    ListField = 'FullName'
    ListSource = DataModule2.dsDrivers
    TabOrder = 1
  end
  object chkIsActive: TCheckBox
    Left = 0
    Top = 88
    Width = 97
    Height = 17
    Caption = #1040#1082#1090#1080#1074#1085#1099#1081
    TabOrder = 2
  end
  object dtpStartDate: TDateTimePicker
    Left = 96
    Top = 52
    Width = 105
    Height = 23
    Date = 46085.000000000000000000
    Time = 0.567858923612220700
    TabOrder = 3
  end
  object btnOk: TButton
    Left = 0
    Top = 128
    Width = 75
    Height = 25
    Caption = #1054#1050
    ModalResult = 1
    TabOrder = 4
    OnClick = btnOkClick
  end
  object btnCancel: TButton
    Left = 126
    Top = 128
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    ModalResult = 2
    TabOrder = 5
  end
end

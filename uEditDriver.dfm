object FormEditDriver: TFormEditDriver
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'FormEditDriver'
  ClientHeight = 168
  ClientWidth = 175
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object edtFullName: TEdit
    Left = 0
    Top = 8
    Width = 171
    Height = 23
    TabOrder = 0
    TextHint = #1060#1048#1054
  end
  object edtLicenseNumber: TEdit
    Left = 0
    Top = 37
    Width = 171
    Height = 23
    NumbersOnly = True
    TabOrder = 1
    TextHint = #1053#1086#1084#1077#1088' '#1087#1088#1072#1074
  end
  object edtPhone: TEdit
    Left = 0
    Top = 66
    Width = 171
    Height = 23
    NumbersOnly = True
    TabOrder = 2
    TextHint = #1058#1077#1083#1077#1092#1086#1085
  end
  object edtExperience: TEdit
    Left = 0
    Top = 95
    Width = 171
    Height = 23
    NumbersOnly = True
    TabOrder = 3
    TextHint = #1057#1090#1072#1078
  end
  object btnOk: TButton
    Left = 0
    Top = 136
    Width = 75
    Height = 25
    Caption = #1054#1050
    ModalResult = 1
    TabOrder = 4
  end
  object btnCancel: TButton
    Left = 96
    Top = 136
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    ModalResult = 2
    TabOrder = 5
  end
end

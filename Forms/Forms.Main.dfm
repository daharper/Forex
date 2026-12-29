object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Forex (Aptus 0.1)'
  ClientHeight = 992
  ClientWidth = 1551
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object Splitter3: TSplitter
    Left = 905
    Top = 41
    Height = 932
    ExplicitLeft = 736
    ExplicitTop = 856
    ExplicitHeight = 100
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 973
    Width = 1551
    Height = 19
    Panels = <>
    SimplePanel = True
    SimpleText = 'Ready.'
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1551
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Caption = 'TopPanel'
    ShowCaption = False
    TabOrder = 1
    ExplicitTop = -2
    object btnLoad: TButton
      AlignWithMargins = True
      Left = 0
      Top = 6
      Width = 75
      Height = 29
      Hint = 'Load EU Data'
      Margins.Left = 0
      Margins.Top = 6
      Margins.Bottom = 6
      Align = alLeft
      Caption = 'Load'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnLoadClick
      ExplicitTop = 3
      ExplicitHeight = 35
    end
    object btnDemo1: TButton
      AlignWithMargins = True
      Left = 86
      Top = 6
      Width = 75
      Height = 29
      Hint = 'Most recent 10 rates'
      Margins.Left = 8
      Margins.Top = 6
      Margins.Bottom = 6
      Align = alLeft
      Caption = 'Demo 1'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnDemo1Click
      ExplicitTop = 3
      ExplicitHeight = 35
    end
    object btnDemo2: TButton
      AlignWithMargins = True
      Left = 172
      Top = 6
      Width = 75
      Height = 29
      Hint = 'Rates above average'
      Margins.Left = 8
      Margins.Top = 6
      Margins.Bottom = 6
      Align = alLeft
      Caption = 'Demo 2'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnDemo2Click
      ExplicitLeft = 278
      ExplicitTop = 7
    end
    object btnDemo3: TButton
      AlignWithMargins = True
      Left = 258
      Top = 6
      Width = 75
      Height = 29
      Hint = 'Change in GBP per EUR'
      Margins.Left = 8
      Margins.Top = 6
      Margins.Bottom = 6
      Align = alLeft
      Caption = 'Demo 3'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnDemo3Click
      ExplicitLeft = 380
      ExplicitTop = 7
    end
    object btnDemo4: TButton
      AlignWithMargins = True
      Left = 344
      Top = 6
      Width = 75
      Height = 29
      Hint = 'Five-observation moving average'
      Margins.Left = 8
      Margins.Top = 6
      Margins.Bottom = 6
      Align = alLeft
      Caption = 'Demo 4'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnDemo4Click
      ExplicitLeft = 466
    end
  end
  object pnlDisplay: TPanel
    Left = 908
    Top = 41
    Width = 643
    Height = 932
    Align = alClient
    TabOrder = 2
    object Splitter2: TSplitter
      Left = 1
      Top = 312
      Width = 641
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 201
      ExplicitWidth = 287
    end
    object RatesGrid: TStringGrid
      Left = 1
      Top = 315
      Width = 641
      Height = 616
      Align = alClient
      TabOrder = 0
    end
    object ForexChart: TChart
      Left = 1
      Top = 1
      Width = 641
      Height = 311
      Legend.Alignment = laBottom
      Legend.Font.Color = clSilver
      Legend.Frame.Visible = False
      Legend.Shadow.Visible = False
      Legend.Transparent = True
      Title.Font.Color = clWhitesmoke
      Title.Text.Strings = (
        'GBP per EUR')
      BottomAxis.Axis.Color = clGray
      BottomAxis.DateTimeFormat = 'dd mmm'
      BottomAxis.Grid.Visible = False
      BottomAxis.LabelsFormat.Font.Color = clSilver
      LeftAxis.Axis.Color = clGray
      LeftAxis.AxisValuesFormat = '0.0000'
      LeftAxis.Grid.Visible = False
      LeftAxis.LabelsFormat.Font.Color = clSilver
      View3D = False
      View3DWalls = False
      Align = alTop
      BevelOuter = bvNone
      Color = 3943466
      TabOrder = 1
      DefaultCanvas = 'TGDIPlusCanvas'
      ColorPaletteIndex = 13
      object RatesSeries: TLineSeries
        Title = 'Exchange Rate'
        Brush.BackColor = clDefault
        LinePen.Width = 2
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
      object AverageSeries: TLineSeries
        Title = 'Average'
        Brush.BackColor = clDefault
        LinePen.Style = psDash
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
  object pnlCode: TPanel
    Left = 0
    Top = 41
    Width = 905
    Height = 932
    Align = alLeft
    Caption = 'pnlCode'
    ShowCaption = False
    TabOrder = 3
    object Splitter1: TSplitter
      Left = 1
      Top = 313
      Width = 903
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitWidth = 618
    end
    object pnlDemo: TPanel
      Left = 1
      Top = 1
      Width = 903
      Height = 312
      Align = alTop
      BevelOuter = bvNone
      Caption = 'pnlDemo'
      ShowCaption = False
      TabOrder = 0
      object Label1: TLabel
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 897
        Height = 20
        Align = alTop
        AutoSize = False
        Caption = 'Delphi'
        ExplicitLeft = 1
        ExplicitTop = 1
        ExplicitWidth = 901
      end
      object DelphiEditor: TTextEditor
        Left = 0
        Top = 26
        Width = 903
        Height = 286
        Align = alClient
        Border.Style = bsNone
        Colors.ActiveLineBackground = 3022878
        Colors.ActiveLineBackgroundUnfocused = 3022878
        Colors.ActiveLineBorder = 4605510
        Colors.BookmarkBlue = 16168292
        Colors.BookmarkGreen = 8701825
        Colors.BookmarkPurple = 14392755
        Colors.BookmarkRed = 7566309
        Colors.BookmarkYellow = 5232127
        Colors.CaretMultiEditBackground = 16108224
        Colors.CaretMultiEditForeground = 2497306
        Colors.CodeFoldingActiveLineBackground = 3022878
        Colors.CodeFoldingActiveLineBackgroundUnfocused = 3022878
        Colors.CodeFoldingBackground = 2497306
        Colors.CodeFoldingCollapsedLine = 3877667
        Colors.CodeFoldingFoldingLine = 3877667
        Colors.CodeFoldingFoldingLineHighlight = 10058872
        Colors.CodeFoldingHintBackground = 1971742
        Colors.CodeFoldingHintBorder = 1314576
        Colors.CodeFoldingHintIndicatorBackground = 1971742
        Colors.CodeFoldingHintIndicatorBorder = 1314576
        Colors.CodeFoldingHintIndicatorMark = 3877667
        Colors.CodeFoldingHintText = 14070185
        Colors.CodeFoldingIndent = 3351587
        Colors.CodeFoldingIndentHighlight = 5520182
        Colors.CompareBackground = 2500157
        Colors.CompareForeground = 7566309
        Colors.CompletionProposalBackground = 1971742
        Colors.CompletionProposalBorder = 1314576
        Colors.CompletionProposalForeground = 10078089
        Colors.CompletionProposalSelectedBackground = 2892320
        Colors.CompletionProposalSelectedText = 14070185
        Colors.EditorAssemblerCommentBackground = 2497306
        Colors.EditorAssemblerCommentForeground = 8214865
        Colors.EditorAssemblerReservedWordBackground = 2497306
        Colors.EditorAssemblerReservedWordForeground = 16228986
        Colors.EditorAttributeBackground = 2497306
        Colors.EditorAttributeForeground = 16227755
        Colors.EditorBackground = 2497306
        Colors.EditorCharacterBackground = 2497306
        Colors.EditorCharacterForeground = 6999710
        Colors.EditorCommentBackground = 2497306
        Colors.EditorCommentForeground = 8214865
        Colors.EditorDirectiveBackground = 2497306
        Colors.EditorDirectiveForeground = 16764797
        Colors.EditorForeground = 14070185
        Colors.EditorHexNumberBackground = 2497306
        Colors.EditorHexNumberForeground = 6594303
        Colors.EditorHighlightedBlockBackground = 2497306
        Colors.EditorHighlightedBlockForeground = 14070185
        Colors.EditorHighlightedBlockSymbolBackground = 2497306
        Colors.EditorHighlightedBlockSymbolForeground = 16228986
        Colors.EditorLogicalOperatorBackground = 2497306
        Colors.EditorLogicalOperatorForeground = 16227755
        Colors.EditorMethodForeground = 16227755
        Colors.EditorMethodItalicForeground = 16228986
        Colors.EditorMethodNameForeground = 16228986
        Colors.EditorNumberBackground = 2497306
        Colors.EditorNumberForeground = 6594303
        Colors.EditorReservedWordBackground = 2497306
        Colors.EditorReservedWordForeground = 16227755
        Colors.EditorStringBackground = 2497306
        Colors.EditorStringForeground = 6999710
        Colors.EditorSymbolBackground = 2497306
        Colors.EditorSymbolForeground = 16768393
        Colors.EditorValueBackground = 2497306
        Colors.EditorValueForeground = 16227755
        Colors.EditorWebLinkBackground = 2497306
        Colors.EditorWebLinkForeground = 16764797
        Colors.HintBackground = 1971742
        Colors.HintBorder = 3877667
        Colors.HintText = 14070185
        Colors.LeftMarginActiveLineBackground = 3022878
        Colors.LeftMarginActiveLineBackgroundUnfocused = 3022878
        Colors.LeftMarginActiveLineNumber = 10058872
        Colors.LeftMarginBackground = 2497306
        Colors.LeftMarginBookmarkPanelBackground = 2497306
        Colors.LeftMarginBorder = 2497306
        Colors.LeftMarginLineNumberLine = 3877667
        Colors.LeftMarginLineNumbers = 5520182
        Colors.LeftMarginLineStateModified = 7358131
        Colors.LeftMarginLineStateNormal = 4606113
        Colors.MatchingPairMatched = 6111843
        Colors.MatchingPairUnderline = 16227755
        Colors.MatchingPairUnmatched = 4076933
        Colors.MinimapBookmark = 11904577
        Colors.MinimapVisibleRows = 1971476
        Colors.RightMargin = 4341054
        Colors.RightMovingEdge = 4341054
        Colors.RulerBackground = 2497306
        Colors.RulerBorder = 3877667
        Colors.RulerLines = 3877667
        Colors.RulerMovingEdge = 4341054
        Colors.RulerNumbers = 5520182
        Colors.RulerSelection = 4271914
        Colors.SearchHighlighterBackground = 4271914
        Colors.SearchHighlighterForeground = 14070185
        Colors.SearchInSelectionBackground = 3366014
        Colors.SearchMapActiveLine = 3022878
        Colors.SearchMapForeground = 4271914
        Colors.SelectionBackground = 4271914
        Colors.SelectionBackgroundUnfocused = 4271914
        Colors.SelectionForeground = clNone
        Colors.SelectionForegroundUnfocused = clNone
        Colors.SyncEditBackground = 3366014
        Colors.SyncEditEditBorder = 6860678
        Colors.SyncEditWordBorder = 6860678
        Colors.WordWrapIndicatorArrow = 10078089
        Colors.WordWrapIndicatorLines = 5520182
        FontStyles.AssemblerReservedWord = []
        FontStyles.LogicalOperator = []
        FontStyles.Method = []
        FontStyles.ReservedWord = []
        FontStyles.Value = []
        Fonts.CodeFoldingHint.Charset = DEFAULT_CHARSET
        Fonts.CodeFoldingHint.Color = 14070185
        Fonts.CodeFoldingHint.Height = -11
        Fonts.CodeFoldingHint.Name = 'Consolas'
        Fonts.CodeFoldingHint.Style = []
        Fonts.CompletionProposal.Charset = DEFAULT_CHARSET
        Fonts.CompletionProposal.Color = 10078089
        Fonts.CompletionProposal.Height = -12
        Fonts.CompletionProposal.Name = 'Consolas'
        Fonts.CompletionProposal.Style = []
        Fonts.Hint.Charset = DEFAULT_CHARSET
        Fonts.Hint.Color = clWindowText
        Fonts.Hint.Height = -11
        Fonts.Hint.Name = 'Consolas'
        Fonts.Hint.Style = []
        Fonts.LineNumbers.Charset = DEFAULT_CHARSET
        Fonts.LineNumbers.Color = 5520182
        Fonts.LineNumbers.Height = -12
        Fonts.LineNumbers.Name = 'Consolas'
        Fonts.LineNumbers.Style = []
        Fonts.Minimap.Charset = DEFAULT_CHARSET
        Fonts.Minimap.Color = clWindowText
        Fonts.Minimap.Height = -1
        Fonts.Minimap.Name = 'Consolas'
        Fonts.Minimap.Style = []
        Fonts.Ruler.Charset = DEFAULT_CHARSET
        Fonts.Ruler.Color = 5520182
        Fonts.Ruler.Height = -11
        Fonts.Ruler.Name = 'Consolas'
        Fonts.Ruler.Style = []
        Fonts.Text.Charset = DEFAULT_CHARSET
        Fonts.Text.Color = 14070185
        Fonts.Text.Height = -16
        Fonts.Text.Name = 'Consolas'
        Fonts.Text.Style = []
        Highlighter.JSON.Strings = (
          '{'
          '  "Highlighter": {'
          '    "Sample": ['
          '      "// Hello, World! in Pascal\r\n",'
          '      "\r\n",'
          '      "program HelloWorld;\r\n",'
          '      "begin\r\n",'
          '      "  writeln('#39'Hello, World!'#39');\r\n",'
          '      "end."'
          '    ],'
          '    "MainRules": {'
          '      "Attributes": {'
          '        "Element": "Editor"'
          '      },'
          '      "SubRules": {'
          '        "Range": ['
          '          {'
          '            "Type": "BlockComment",'
          '            "Attributes": {'
          '              "Element": "Comment"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "{",'
          '              "Close": "}"'
          '            }'
          '          },'
          '          {'
          '            "Type": "BlockComment",'
          '            "Attributes": {'
          '              "Element": "Comment"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "(*",'
          '              "Close": "*)"'
          '            }'
          '          },'
          '          {'
          '            "Type": "LineComment",'
          '            "Attributes": {'
          '              "Element": "Comment"'
          '            },'
          '            "Properties": {'
          '              "CloseOnEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "//"'
          '            }'
          '          },'
          '          {'
          '            "Type": "String",'
          '            "Attributes": {'
          '              "Element": "String"'
          '            },'
          '            "Properties": {'
          '              "OpenEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "'#39#39#39#39#39'",'
          '              "Close": "'#39#39#39#39#39'"'
          '            }'
          '          },'
          '          {'
          '            "Type": "String",'
          '            "Attributes": {'
          '              "Element": "String"'
          '            },'
          '            "Properties": {'
          '              "CloseOnAnyTerm": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "'#39#39#39#39'",'
          '              "Close": ""'
          '            }'
          '          },'
          '          {'
          '            "Type": "String",'
          '            "Attributes": {'
          '              "Element": "String"'
          '            },'
          '            "Properties": {'
          '              "OpenEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "'#39#39#39'",'
          '              "Close": "'#39#39#39'"'
          '            }'
          '          },'
          '          {'
          '            "Type": "String",'
          '            "Attributes": {'
          '              "Element": "String"'
          '            },'
          '            "Properties": {'
          '              "CloseOnEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "'#39'",'
          '              "Close": "'#39'"'
          '            }'
          '          },'
          '          {'
          '            "Type": "Directive",'
          '            "Attributes": {'
          '              "Element": "Directive"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "{$",'
          '              "Close": "}"'
          '            }'
          '          },'
          '          {'
          '            "Type": "Method",'
          '            "Attributes": {'
          '              "Element": "MethodName"'
          '            },'
          '            "Properties": {'
          '              "AlternativeClose": ['
          '                "(",'
          '                "'#39'",'
          '                "/",'
          '                "{",'
          '                ";"'
          '              ]'
          '            },'
          '            "TokenRange": {'
          '              "Open": "function",'
          '              "Close": ":"'
          '            },'
          '            "SubRules": {'
          '              "KeyList": ['
          '                {'
          '                  "Type": "Symbol",'
          '                  "Words": ['
          '                    ":",'
          '                    "("'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "Symbol"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "Type": "Method",'
          '            "Attributes": {'
          '              "Element": "MethodName"'
          '            },'
          '            "Properties": {'
          '              "AlternativeClose": ['
          '                "(",'
          '                "'#39'",'
          '                "/",'
          '                "{",'
          '                "begin"'
          '              ]'
          '            },'
          '            "TokenRange": {'
          '              "Open": "procedure",'
          '              "Close": ";"'
          '            },'
          '            "SubRules": {'
          '              "KeyList": ['
          '                {'
          '                  "Type": "Symbol",'
          '                  "Words": ['
          '                    ";",'
          '                    "("'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "Symbol"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "Type": "Method",'
          '            "Attributes": {'
          '              "Element": "MethodName"'
          '            },'
          '            "Properties": {'
          '              "AlternativeClose": ['
          '                "("'
          '              ]'
          '            },'
          '            "TokenRange": {'
          '              "Open": "constructor",'
          '              "Close": ";"'
          '            },'
          '            "SubRules": {'
          '              "KeyList": ['
          '                {'
          '                  "Type": "Symbol",'
          '                  "Words": ['
          '                    ";",'
          '                    "("'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "Symbol"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "Type": "Method",'
          '            "Attributes": {'
          '              "Element": "MethodName"'
          '            },'
          '            "Properties": {'
          '              "AlternativeClose": ['
          '                "("'
          '              ]'
          '            },'
          '            "TokenRange": {'
          '              "Open": "destructor",'
          '              "Close": ";"'
          '            },'
          '            "SubRules": {'
          '              "KeyList": ['
          '                {'
          '                  "Type": "Symbol",'
          '                  "Words": ['
          '                    ";",'
          '                    "("'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "Symbol"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "Type": "ReservedWord",'
          '            "Attributes": {'
          '              "Element": "HighlightedBlock",'
          '              "ParentBackground": false'
          '            },'
          '            "TokenRange": {'
          '              "Open": "asm",'
          '              "OpenBreakType": "Term",'
          '              "Close": "end",'
          '              "CloseBreakType": "Term"'
          '            },'
          '            "SubRules": {'
          '              "Range": ['
          '                {'
          '                  "Type": "AssemblerComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "{",'
          '                    "Close": "}"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "AssemblerComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "(*",'
          '                    "Close": "*)"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "AssemblerComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "//"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "String",'
          '                  "Attributes": {'
          '                    "Element": "String"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "'#39'",'
          '                    "Close": "'#39'"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "Directive",'
          '                  "Attributes": {'
          '                    "Element": "Directive"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "{$",'
          '                    "Close": "}"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "Directive",'
          '                  "Attributes": {'
          '                    "Element": "Directive"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "@",'
          '                    "Close": ":"'
          '                  }'
          '                }'
          '              ],'
          '              "KeyList": ['
          '                {'
          '                  "Type": "AssemblerReservedWord",'
          '                  "Words": ['
          '                    "add",'
          '                    "call",'
          '                    "cmp",'
          '                    "dec",'
          '                    "end",'
          '                    "inc",'
          '                    "ja",'
          '                    "jb",'
          '                    "jg",'
          '                    "jge",'
          '                    "jl",'
          '                    "jle",'
          '                    "jmp",'
          '                    "jnz",'
          '                    "jz",'
          '                    "mov",'
          '                    "movzx",'
          '                    "neg",'
          '                    "pop",'
          '                    "push",'
          '                    "ret",'
          '                    "shl",'
          '                    "shr",'
          '                    "sub",'
          '                    "xor"'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "AssemblerReservedWord",'
          '                    "ParentBackground": false'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "Method",'
          '                  "Words": ['
          '                    "al",'
          '                    "ax",'
          '                    "cl",'
          '                    "di",'
          '                    "dx",'
          '                    "ebp",'
          '                    "edi",'
          '                    "eip",'
          '                    "esi",'
          '                    "esp",'
          '                    "fs",'
          '                    "gs",'
          '                    "mm",'
          '                    "rax",'
          '                    "rbx",'
          '                    "st",'
          '                    "xmm",'
          '                    "ah",'
          '                    "bh",'
          '                    "bl",'
          '                    "bp",'
          '                    "bx",'
          '                    "ch",'
          '                    "cs",'
          '                    "cx",'
          '                    "dh",'
          '                    "dl",'
          '                    "ds",'
          '                    "eax",'
          '                    "ebx",'
          '                    "ecx",'
          '                    "edx",'
          '                    "es",'
          '                    "ip",'
          '                    "si",'
          '                    "sp",'
          '                    "ss"'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "MethodName",'
          '                    "ParentBackground": false'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "Type": "HexNumber",'
          '            "Attributes": {'
          '              "Element": "HexNumber"'
          '            },'
          '            "AllowedCharacters": "0123456789abcdefABCDEF",'
          '            "Properties": {'
          '              "CloseOnTerm": true,'
          '              "CloseOnEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "$"'
          '            }'
          '          },'
          '          {'
          '            "Type": "Character",'
          '            "Attributes": {'
          '              "Element": "Number"'
          '            },'
          '            "Properties": {'
          '              "CloseOnTerm": true,'
          '              "CloseOnEndOfLine": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "#",'
          '              "Close": " "'
          '            }'
          '          },'
          '          {'
          '            "Type": "Address",'
          '            "Attributes": {'
          '              "Element": "Character"'
          '            },'
          '            "Properties": {'
          '              "CloseOnTerm": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "@"'
          '            }'
          '          },'
          '          {'
          '            "Attributes": {'
          '              "Element": "Editor"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "property",'
          '              "Close": ";"'
          '            },'
          '            "SubRules": {'
          '              "Range": ['
          '                {'
          '                  "Type": "BlockComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "{",'
          '                    "Close": "}"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "BlockComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "(*",'
          '                    "Close": "*)"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "LineComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "//"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "String",'
          '                  "Attributes": {'
          '                    "Element": "String"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "'#39'",'
          '                    "Close": "'#39'"'
          '                  }'
          '                }'
          '              ],'
          '              "KeyList": ['
          '                {'
          '                  "Type": "ReservedWord",'
          '                  "Words": ['
          '                    "const",'
          '                    "default",'
          '                    "index",'
          '                    "read",'
          '                    "stored",'
          '                    "write"'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "ReservedWord"'
          '                  }'
          '                }'
          '              ],'
          '              "Set": ['
          '                {'
          '                  "Type": "Numbers",'
          '                  "Symbols": ".0123456789E",'
          '                  "Attributes": {'
          '                    "Element": "Number"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          }'
          '        ],'
          '        "KeyList": ['
          '          {'
          '            "Type": "ReservedWord",'
          '            "Words": ['
          '              "absolute",'
          '              "abstract",'
          '              "and",'
          '              "array",'
          '              "as",'
          '              "assembler",'
          '              "automated",'
          '              "begin",'
          '              "case",'
          '              "cdecl",'
          '              "class",'
          '              "const",'
          '              "contains",'
          '              "delayed",'
          '              "deprecated",'
          '              "dispid",'
          '              "dispinterface",'
          '              "div",'
          '              "do",'
          '              "downto",'
          '              "dynamic",'
          '              "else",'
          '              "end",'
          '              "except",'
          '              "exports",'
          '              "external",'
          '              "far",'
          '              "file",'
          '              "final",'
          '              "finalization",'
          '              "finally",'
          '              "for",'
          '              "forward",'
          '              "goto",'
          '              "if",'
          '              "implementation",'
          '              "implements",'
          '              "in",'
          '              "inherited",'
          '              "initialization",'
          '              "inline",'
          '              "interface",'
          '              "is",'
          '              "label",'
          '              "library",'
          '              "message",'
          '              "mod",'
          '              "near",'
          '              "nil",'
          '              "nodefault",'
          '              "noreturn",'
          '              "not",'
          '              "object",'
          '              "of",'
          '              "on",'
          '              "operator",'
          '              "or",'
          '              "out",'
          '              "overload",'
          '              "override",'
          '              "package",'
          '              "packed",'
          '              "pascal",'
          '              "platform",'
          '              "private",'
          '              "program",'
          '              "property",'
          '              "protected",'
          '              "public",'
          '              "published",'
          '              "raise",'
          '              "record",'
          '              "reference",'
          '              "reintroduce",'
          '              "repeat",'
          '              "requires",'
          '              "resourcestring",'
          '              "safecall",'
          '              "sealed",'
          '              "set",'
          '              "shl",'
          '              "shr",'
          '              "static",'
          '              "stdcall",'
          '              "strict",'
          '              "string",'
          '              "stringresource",'
          '              "then",'
          '              "threadvar",'
          '              "to",'
          '              "try",'
          '              "type",'
          '              "unit",'
          '              "until",'
          '              "uses",'
          '              "var",'
          '              "while",'
          '              "virtual",'
          '              "with",'
          '              "writeonly",'
          '              "xor"'
          '            ],'
          '            "Attributes": {'
          '              "Element": "ReservedWord",'
          '              "EscapeChar": "&"'
          '            }'
          '          },'
          '          {'
          '            "Type": "Method",'
          '            "Words": ['
          '              "constructor",'
          '              "destructor",'
          '              "function",'
          '              "procedure"'
          '            ],'
          '            "Attributes": {'
          '              "Element": "Method",'
          '              "EscapeChar": "&"'
          '            }'
          '          },'
          '          {'
          '            "Type": "Symbol",'
          '            "Words": ['
          '              ":",'
          '              ";",'
          '              "<",'
          '              ">",'
          '              "=",'
          '              "/",'
          '              "*",'
          '              ".",'
          '              ",",'
          '              "-",'
          '              "+",'
          '              "(",'
          '              ")",'
          '              "[",'
          '              "]"'
          '            ],'
          '            "Attributes": {'
          '              "Element": "Symbol"'
          '            }'
          '          },'
          '          {'
          '            "Type": "AssemblerReservedWord",'
          '            "Words": ['
          '              "asm"'
          '            ],'
          '            "Attributes": {'
          '              "Element": "AssemblerReservedWord",'
          '              "ParentBackground": false'
          '            }'
          '          }'
          '        ],'
          '        "Set": ['
          '          {'
          '            "Type": "Numbers",'
          '            "Symbols": ".0123456789E",'
          '            "Attributes": {'
          '              "Element": "Number"'
          '            }'
          '          }'
          '        ]'
          '      }'
          '    }'
          '  },'
          '  "CodeFolding": {'
          '    "Ranges": ['
          '      {'
          '        "Options": {'
          '          "EscapeChar": "&",'
          '          "HideGuideLineAtFirstColumn": true'
          '        },'
          '        "SkipRegion": ['
          '          {'
          '            "OpenToken": "'#39'",'
          '            "CloseToken": "'#39'",'
          '            "RegionType": "SingleLineString"'
          '          },'
          '          {'
          '            "OpenToken": "//",'
          '            "RegionType": "SingleLine"'
          '          },'
          '          {'
          '            "OpenToken": "{",'
          '            "CloseToken": "}",'
          '            "RegionType": "MultiLine",'
          '            "NextCharIsNot": "$"'
          '          },'
          '          {'
          '            "OpenToken": "(*",'
          '            "CloseToken": "*)",'
          '            "RegionType": "MultiLine"'
          '          }'
          '        ],'
          '        "FoldRegion": ['
          '          {'
          '            "OpenToken": "BEGIN",'
          '            "CloseToken": "END"'
          '          },'
          '          {'
          '            "OpenToken": "REPEAT",'
          '            "CloseToken": "UNTIL"'
          '          },'
          '          {'
          '            "OpenToken": "TRY",'
          '            "CloseToken": "END",'
          '            "Properties": {'
          '              "OpenTokenBeginningOfLine": true'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "CASE",'
          '            "CloseToken": "END"'
          '          },'
          '          {'
          '            "OpenToken": "ASM",'
          '            "CloseToken": "END",'
          '            "Properties": {'
          '              "OpenTokenBeginningOfLine": true'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "CLASS",'
          '            "CloseToken": "END",'
          '            "Properties": {'
          '              "NoSubs": true,'
          '              "SkipIfFoundAfterOpenToken": ['
          '                ";",'
          '                "FUNCTION",'
          '                "PROCEDURE"'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "RECORD",'
          '            "CloseToken": "END"'
          '          },'
          '          {'
          '            "OpenToken": "INTERFACE",'
          '            "CloseToken": "IMPLEMENTATION",'
          '            "Properties": {'
          '              "SingleInstance": true,'
          '              "OpenTokenBeginningOfLine": true,'
          '              "TokenEndIsPreviousLine": true,'
          '              "ShowGuideLine": false'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "INTERFACE",'
          '            "CloseToken": "END",'
          '            "Properties": {'
          '              "NoSubs": true,'
          '              "ShowGuideLine": false,'
          '              "SkipIfFoundAfterOpenToken": ['
          '                ";"'
          '              ]'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "IMPLEMENTATION",'
          '            "CloseToken": "END.",'
          '            "Properties": {'
          '              "OpenTokenBeginningOfLine": true,'
          '              "OpenIsClose": true,'
          '              "SharedClose": true,'
          '              "ShowGuideLine": false'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "UNIT",'
          '            "CloseToken": "END.",'
          '            "Properties": {'
          '              "ShowGuideLine": false,'
          '              "OpenTokenBeginningOfLine": true,'
          '              "SharedClose": true'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "PROGRAM",'
          '            "CloseToken": "END.",'
          '            "Properties": {'
          '              "ShowGuideLine": false,'
          '              "OpenTokenBeginningOfLine": true,'
          '              "SharedClose": true'
          '            }'
          '          },'
          '          {'
          '            "OpenToken": "$REGION",'
          '            "CloseToken": "$ENDREGION",'
          '            "Properties": {'
          '              "OpenTokenEnd": "}",'
          '              "ShowGuideLine": false,'
          '              "BeginWithBreakChar": true'
          '            }'
          '          }'
          '        ]'
          '      }'
          '    ]'
          '  },'
          '  "KeywordImages": {'
          '    "Items": ['
          '      {'
          '        "Word": "Continue",'
          '        "Image": "ArrowUp"'
          '      },'
          '      {'
          '        "Word": "Break",'
          '        "Image": "ArrowDown"'
          '      },'
          '      {'
          '        "Word": "Exit",'
          '        "Image": "ArrowDown"'
          '      }'
          '    ]'
          '  },'
          '  "MatchingPair": {'
          '    "Pairs": ['
          '      {'
          '        "OpenToken": "(",'
          '        "CloseToken": ")"'
          '      },'
          '      {'
          '        "OpenToken": "[",'
          '        "CloseToken": "]"'
          '      },'
          '      {'
          '        "OpenToken": "{",'
          '        "CloseToken": "}"'
          '      },'
          '      {'
          '        "OpenToken": "'#39'",'
          '        "CloseToken": "'#39'"'
          '      },'
          '      {'
          '        "OpenToken": "\"",'
          '        "CloseToken": "\""'
          '      },'
          '      {'
          '        "OpenToken": "for",'
          '        "CloseToken": "do"'
          '      },'
          '      {'
          '        "OpenToken": "repeat",'
          '        "CloseToken": "until"'
          '      },'
          '      {'
          '        "OpenToken": "while",'
          '        "CloseToken": "do"'
          '      },'
          '      {'
          '        "OpenToken": "if",'
          '        "CloseToken": "then"'
          '      }'
          '    ]'
          '  },'
          '  "CompletionProposal": {'
          '    "SkipRegion": ['
          '      {'
          '        "OpenToken": "'#39'",'
          '        "CloseToken": "'#39'",'
          '        "RegionType": "SingleLineString"'
          '      },'
          '      {'
          '        "OpenToken": "//",'
          '        "RegionType": "SingleLine"'
          '      },'
          '      {'
          '        "OpenToken": "{$",'
          '        "CloseToken": "}",'
          '        "RegionType": "MultiLine"'
          '      },'
          '      {'
          '        "OpenToken": "{",'
          '        "CloseToken": "}",'
          '        "RegionType": "MultiLine"'
          '      },'
          '      {'
          '        "OpenToken": "(*",'
          '        "CloseToken": "*)",'
          '        "RegionType": "MultiLine"'
          '      }'
          '    ]'
          '  }'
          '}')
        ReadOnly = True
        TabOrder = 0
      end
    end
    object pnlXml: TPanel
      Left = 1
      Top = 316
      Width = 903
      Height = 615
      Align = alClient
      BevelOuter = bvNone
      Caption = 'pnlDemo'
      ShowCaption = False
      TabOrder = 1
      object Label2: TLabel
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 897
        Height = 20
        Align = alTop
        AutoSize = False
        Caption = 'Xml'
        ExplicitLeft = 1
        ExplicitTop = 1
        ExplicitWidth = 901
      end
      object XmlEditor: TTextEditor
        Left = 0
        Top = 26
        Width = 903
        Height = 589
        Align = alClient
        Border.Style = bsNone
        Colors.ActiveLineBackground = 3022878
        Colors.ActiveLineBackgroundUnfocused = 3022878
        Colors.ActiveLineBorder = 4605510
        Colors.BookmarkBlue = 16168292
        Colors.BookmarkGreen = 8701825
        Colors.BookmarkPurple = 14392755
        Colors.BookmarkRed = 7566309
        Colors.BookmarkYellow = 5232127
        Colors.CaretMultiEditBackground = 16108224
        Colors.CaretMultiEditForeground = 2497306
        Colors.CodeFoldingActiveLineBackground = 3022878
        Colors.CodeFoldingActiveLineBackgroundUnfocused = 3022878
        Colors.CodeFoldingBackground = 2497306
        Colors.CodeFoldingCollapsedLine = 3877667
        Colors.CodeFoldingFoldingLine = 3877667
        Colors.CodeFoldingFoldingLineHighlight = 10058872
        Colors.CodeFoldingHintBackground = 1971742
        Colors.CodeFoldingHintBorder = 1314576
        Colors.CodeFoldingHintIndicatorBackground = 1971742
        Colors.CodeFoldingHintIndicatorBorder = 1314576
        Colors.CodeFoldingHintIndicatorMark = 3877667
        Colors.CodeFoldingHintText = 14070185
        Colors.CodeFoldingIndent = 3351587
        Colors.CodeFoldingIndentHighlight = 5520182
        Colors.CompareBackground = 2500157
        Colors.CompareForeground = 7566309
        Colors.CompletionProposalBackground = 1971742
        Colors.CompletionProposalBorder = 1314576
        Colors.CompletionProposalForeground = 10078089
        Colors.CompletionProposalSelectedBackground = 2892320
        Colors.CompletionProposalSelectedText = 14070185
        Colors.EditorAssemblerCommentBackground = 2497306
        Colors.EditorAssemblerCommentForeground = 8214865
        Colors.EditorAssemblerReservedWordBackground = 2497306
        Colors.EditorAssemblerReservedWordForeground = 16228986
        Colors.EditorAttributeBackground = 2497306
        Colors.EditorAttributeForeground = 16227755
        Colors.EditorBackground = 2497306
        Colors.EditorCharacterBackground = 2497306
        Colors.EditorCharacterForeground = 6999710
        Colors.EditorCommentBackground = 2497306
        Colors.EditorCommentForeground = 8214865
        Colors.EditorDirectiveBackground = 2497306
        Colors.EditorDirectiveForeground = 16764797
        Colors.EditorForeground = 14070185
        Colors.EditorHexNumberBackground = 2497306
        Colors.EditorHexNumberForeground = 6594303
        Colors.EditorHighlightedBlockBackground = 2497306
        Colors.EditorHighlightedBlockForeground = 14070185
        Colors.EditorHighlightedBlockSymbolBackground = 2497306
        Colors.EditorHighlightedBlockSymbolForeground = 16228986
        Colors.EditorLogicalOperatorBackground = 2497306
        Colors.EditorLogicalOperatorForeground = 16227755
        Colors.EditorMethodForeground = 16227755
        Colors.EditorMethodItalicForeground = 16228986
        Colors.EditorMethodNameForeground = 16228986
        Colors.EditorNumberBackground = 2497306
        Colors.EditorNumberForeground = 6594303
        Colors.EditorReservedWordBackground = 2497306
        Colors.EditorReservedWordForeground = 16227755
        Colors.EditorStringBackground = 2497306
        Colors.EditorStringForeground = 6999710
        Colors.EditorSymbolBackground = 2497306
        Colors.EditorSymbolForeground = 16768393
        Colors.EditorValueBackground = 2497306
        Colors.EditorValueForeground = 16227755
        Colors.EditorWebLinkBackground = 2497306
        Colors.EditorWebLinkForeground = 16764797
        Colors.HintBackground = 1971742
        Colors.HintBorder = 3877667
        Colors.HintText = 14070185
        Colors.LeftMarginActiveLineBackground = 3022878
        Colors.LeftMarginActiveLineBackgroundUnfocused = 3022878
        Colors.LeftMarginActiveLineNumber = 10058872
        Colors.LeftMarginBackground = 2497306
        Colors.LeftMarginBookmarkPanelBackground = 2497306
        Colors.LeftMarginBorder = 2497306
        Colors.LeftMarginLineNumberLine = 3877667
        Colors.LeftMarginLineNumbers = 5520182
        Colors.LeftMarginLineStateModified = 7358131
        Colors.LeftMarginLineStateNormal = 4606113
        Colors.MatchingPairMatched = 6111843
        Colors.MatchingPairUnderline = 16227755
        Colors.MatchingPairUnmatched = 4076933
        Colors.MinimapBookmark = 11904577
        Colors.MinimapVisibleRows = 1971476
        Colors.RightMargin = 4341054
        Colors.RightMovingEdge = 4341054
        Colors.RulerBackground = 2497306
        Colors.RulerBorder = 3877667
        Colors.RulerLines = 3877667
        Colors.RulerMovingEdge = 4341054
        Colors.RulerNumbers = 5520182
        Colors.RulerSelection = 4271914
        Colors.SearchHighlighterBackground = 4271914
        Colors.SearchHighlighterForeground = 14070185
        Colors.SearchInSelectionBackground = 3366014
        Colors.SearchMapActiveLine = 3022878
        Colors.SearchMapForeground = 4271914
        Colors.SelectionBackground = 4271914
        Colors.SelectionBackgroundUnfocused = 4271914
        Colors.SelectionForeground = clNone
        Colors.SelectionForegroundUnfocused = clNone
        Colors.SyncEditBackground = 3366014
        Colors.SyncEditEditBorder = 6860678
        Colors.SyncEditWordBorder = 6860678
        Colors.WordWrapIndicatorArrow = 10078089
        Colors.WordWrapIndicatorLines = 5520182
        FontStyles.AssemblerReservedWord = []
        FontStyles.LogicalOperator = []
        FontStyles.Method = []
        FontStyles.ReservedWord = []
        FontStyles.Value = []
        Fonts.CodeFoldingHint.Charset = DEFAULT_CHARSET
        Fonts.CodeFoldingHint.Color = 14070185
        Fonts.CodeFoldingHint.Height = -11
        Fonts.CodeFoldingHint.Name = 'Consolas'
        Fonts.CodeFoldingHint.Style = []
        Fonts.CompletionProposal.Charset = DEFAULT_CHARSET
        Fonts.CompletionProposal.Color = 10078089
        Fonts.CompletionProposal.Height = -12
        Fonts.CompletionProposal.Name = 'Consolas'
        Fonts.CompletionProposal.Style = []
        Fonts.Hint.Charset = DEFAULT_CHARSET
        Fonts.Hint.Color = clWindowText
        Fonts.Hint.Height = -11
        Fonts.Hint.Name = 'Consolas'
        Fonts.Hint.Style = []
        Fonts.LineNumbers.Charset = DEFAULT_CHARSET
        Fonts.LineNumbers.Color = 5520182
        Fonts.LineNumbers.Height = -12
        Fonts.LineNumbers.Name = 'Consolas'
        Fonts.LineNumbers.Style = []
        Fonts.Minimap.Charset = DEFAULT_CHARSET
        Fonts.Minimap.Color = clWindowText
        Fonts.Minimap.Height = -1
        Fonts.Minimap.Name = 'Consolas'
        Fonts.Minimap.Style = []
        Fonts.Ruler.Charset = DEFAULT_CHARSET
        Fonts.Ruler.Color = 5520182
        Fonts.Ruler.Height = -11
        Fonts.Ruler.Name = 'Consolas'
        Fonts.Ruler.Style = []
        Fonts.Text.Charset = DEFAULT_CHARSET
        Fonts.Text.Color = 14070185
        Fonts.Text.Height = -16
        Fonts.Text.Name = 'Consolas'
        Fonts.Text.Style = []
        Highlighter.JSON.Strings = (
          '{'
          '  "Highlighter": {'
          '    "Sample": ['
          '      "<!-- Hello, World! in XML -->\r\n",'
          '      "<?xml version=\"1.0\" encoding=\"ISO-8859-1\"?>\r\n",'
          
            '      "<?xml-stylesheet type=\"text/xsl\" href=\"HelloWorld.xsl\' +
            '" ?>\r\n",'
          '      "<text>\r\n",'
          '      "  <string>Hello, World!</string>\r\n",'
          '      "</text>"'
          '    ],'
          '    "MainRules": {'
          '      "Attributes": {'
          '        "Element": "Editor"'
          '      },'
          '      "SubRules": {'
          '        "Range": ['
          '          {'
          '            "Type": "MethodName",'
          '            "Attributes": {'
          '              "Element": "MethodName"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "<![",'
          '              "Close": "]>"'
          '            }'
          '          },'
          '          {'
          '            "Type": "BlockComment",'
          '            "Attributes": {'
          '              "Element": "Comment"'
          '            },'
          '            "TokenRange": {'
          '              "Open": "<!--",'
          '              "Close": "-->"'
          '            }'
          '          },'
          '          {'
          '            "Type": "String",'
          '            "Attributes": {'
          '              "Element": "Editor"'
          '            },'
          '            "Properties": {'
          '              "AlternativeClose": ['
          '                "<"'
          '              ]'
          '            },'
          '            "TokenRange": {'
          '              "Open": "{",'
          '              "Close": "}"'
          '            }'
          '          },'
          '          {'
          '            "Name": "XML",'
          '            "Type": "Tag",'
          '            "Attributes": {'
          '              "Element": "ReservedWord"'
          '            },'
          '            "Delimiters": "*/+=\\|&()[]{}`~!@,$%^?;'#39'\"><# ",'
          '            "Properties": {'
          '              "UseDelimitersForText": true'
          '            },'
          '            "TokenRange": {'
          '              "Open": "<",'
          '              "Close": ">"'
          '            },'
          '            "SubRules": {'
          '              "Range": ['
          '                {'
          '                  "Type": "BlockComment",'
          '                  "Attributes": {'
          '                    "Element": "Comment"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "<!--",'
          '                    "Close": "-->"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "String",'
          '                  "Attributes": {'
          '                    "Element": "String"'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "\"",'
          '                    "Close": "\""'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "String",'
          '                  "Attributes": {'
          '                    "Element": "String"'
          '                  },'
          '                  "Properties": {'
          '                    "CloseOnEndOfLine": true'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": "'#39'",'
          '                    "Close": "'#39'"'
          '                  }'
          '                },'
          '                {'
          '                  "Type": "Attribute",'
          '                  "Attributes": {'
          '                    "Element": "Attribute"'
          '                  },'
          '                  "Properties": {'
          '                    "AlternativeClose": ['
          '                      ">",'
          '                      "<"'
          '                    ]'
          '                  },'
          '                  "TokenRange": {'
          '                    "Open": " ",'
          '                    "Close": "="'
          '                  },'
          '                  "SubRules": {'
          '                    "KeyList": ['
          '                      {'
          '                        "Type": "Symbol",'
          '                        "Words": ['
          '                          "="'
          '                        ],'
          '                        "Attributes": {'
          '                          "Element": "Symbol"'
          '                        }'
          '                      }'
          '                    ]'
          '                  }'
          '                }'
          '              ],'
          '              "KeyList": ['
          '                {'
          '                  "Type": "Symbol",'
          '                  "Words": ['
          '                    ">",'
          '                    "/",'
          '                    "=",'
          '                    "?"'
          '                  ],'
          '                  "Attributes": {'
          '                    "Element": "Symbol"'
          '                  }'
          '                }'
          '              ]'
          '            }'
          '          }'
          '        ],'
          '        "KeyList": ['
          '          {'
          '            "Type": "Symbol",'
          '            "Words": ['
          '              "<"'
          '            ],'
          '            "Attributes": {'
          '              "Element": "Symbol"'
          '            }'
          '          }'
          '        ]'
          '      }'
          '    }'
          '  },'
          '  "CodeFolding": {'
          '    "Ranges": ['
          '      {'
          '        "Options": {'
          '          "FoldTags": "true"'
          '        },'
          '        "SkipRegion": ['
          '          {'
          '            "OpenToken": "'#39'",'
          '            "CloseToken": "'#39'",'
          '            "RegionType": "SingleLineString"'
          '          },'
          '          {'
          '            "OpenToken": "\"",'
          '            "CloseToken": "\"",'
          '            "RegionType": "SingleLineString"'
          '          },'
          '          {'
          '            "OpenToken": "<![",'
          '            "CloseToken": "]>",'
          '            "RegionType": "MultiLine"'
          '          },'
          '          {'
          '            "OpenToken": "<!--",'
          '            "CloseToken": "-->",'
          '            "RegionType": "MultiLine"'
          '          }'
          '        ]'
          '      }'
          '    ]'
          '  },'
          '  "MatchingPair": {'
          '    "Pairs": ['
          '      {'
          '        "OpenToken": "'#39'",'
          '        "CloseToken": "'#39'"'
          '      },'
          '      {'
          '        "OpenToken": "\"",'
          '        "CloseToken": "\""'
          '      },'
          '      {'
          '        "OpenToken": "<",'
          '        "CloseToken": ">"'
          '      }'
          '    ]'
          '  },'
          '  "CompletionProposal": {'
          '    "SkipRegion": ['
          '      {'
          '        "OpenToken": "'#39'",'
          '        "CloseToken": "'#39'",'
          '        "RegionType": "SingleLineString"'
          '      },'
          '      {'
          '        "OpenToken": "\"",'
          '        "CloseToken": "\"",'
          '        "RegionType": "SingleLineString"'
          '      },'
          '      {'
          '        "OpenToken": "<![",'
          '        "CloseToken": "]>",'
          '        "RegionType": "MultiLine"'
          '      },'
          '      {'
          '        "OpenToken": "<!--",'
          '        "CloseToken": "-->",'
          '        "RegionType": "MultiLine"'
          '      }'
          '    ]'
          '  }'
          '}')
        ReadOnly = True
        TabOrder = 0
        ExplicitTop = 21
      end
    end
  end
end

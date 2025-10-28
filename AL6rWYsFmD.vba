Attribute VB_Name = "FormatMacro"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100
        If i Mod 2 = 0 Then
            Rows(i).Interior.Color = RGB(242, 242, 242)
        End If
    Next i
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numbers in specific columns
    Columns("D:E").NumberFormat = "#,##0.00"
    
    ' Set column widths
    Columns("A").ColumnWidth = 15
    Columns("B").ColumnWidth = 20
    Columns("C").ColumnWidth = 12
    
    MsgBox "Excel sheet has been formatted successfully!"
End Sub

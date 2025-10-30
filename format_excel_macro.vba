' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders to the data range
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    With Range(Cells(1, 1), Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format date columns if any (assuming column with dates is present)
    Dim i As Long
    For i = 1 To lastCol
        If IsDate(Cells(2, i).Value) Then
            Columns(i).NumberFormat = "mm/dd/yyyy"
        End If
    Next i
    
    ' Format numeric columns (add commas and 2 decimal places)
    Dim cell As Range
    For Each cell In Range(Cells(2, 1), Cells(lastRow, lastCol))
        If IsNumeric(cell.Value) And Not IsDate(cell.Value) Then
            If InStr(Cells(1, cell.Column).Value, "Amount") > 0 Or _
               InStr(Cells(1, cell.Column).Value, "Price") > 0 Or _
               InStr(Cells(1, cell.Column).Value, "Cost") > 0 Or _
               InStr(Cells(1, cell.Column).Value, "Total") > 0 Then
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    ' Freeze the top row
    ActiveWindow.FreezePanes = False
    Rows("2:2").Select
    ActiveWindow.FreezePanes = True
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub
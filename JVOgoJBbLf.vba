' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    ws.UsedRange.NumberFormat = "General"
    
    ' Format date columns if they exist
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Apply alternating row colors
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.UsedRange.Rows.Count
    lastCol = ws.UsedRange.Columns.Count
    
    Dim i As Long
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    ' Add a title at the top
    ws.Range("A1").Select
    ws.Range("A1").Activate
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub

' Subroutine to run the formatting automatically when needed
Sub AutoFormatSheet()
    Call FormatExcelSheet
End Sub
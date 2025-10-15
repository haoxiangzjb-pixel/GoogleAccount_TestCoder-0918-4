import random
import string
import os

def generate_random_vba_file():
    # Define the VBA macro content
    vba_content = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set variables for the active sheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (if there's data)
    If ws.UsedRange.Columns.Count >= 1 Then
        ws.Columns(1).HorizontalAlignment = xlLeft
    End If
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows (zebra striping)
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.UsedRange.Rows.Count
    
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Apply number formatting to any numeric columns
    Dim col As Long
    For col = 1 To ws.UsedRange.Columns.Count
        If Application.WorksheetFunction.CountA(ws.Columns(col)) > 0 Then
            ' Check if column contains numbers and format accordingly
            If IsNumeric(ws.Cells(2, col).Value) And ws.Cells(2, col).Value <> "" Then
                ws.Columns(col).NumberFormat = "#,##0.00"
            End If
        End If
    Next col
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub'''

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    
    # Write the VBA content to the randomly named file
    with open(random_name, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()
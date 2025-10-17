import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with 10 characters
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def create_vba_macro_content():
    """Return the VBA macro content"""
    return '''' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with a light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format numbers in the sheet (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                ' Format as currency if it looks like a monetary value
                If cell.Value > 1000 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    cell.NumberFormat = "0.00"
                End If
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub'''

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Create the file with the VBA macro content
    with open(random_filename, 'w') as f:
        f.write(create_vba_macro_content())
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()
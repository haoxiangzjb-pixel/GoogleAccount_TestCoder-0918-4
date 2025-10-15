' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values in that range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative version that accepts a range as a string
Function SumCellsFromString(rangeAddress As String) As Double
    Dim rng As Range
    Set rng = Range(rangeAddress)
    
    SumCellsFromString = SumCells(rng)
End Function

' Example usage:
' =SumCells(A1:A10) - to sum values in range A1 to A10
' =SumCellsFromString("A1:A10") - to sum values using string address
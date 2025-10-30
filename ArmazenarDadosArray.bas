Sub ArmazenarDadosEmArrayESalvar()
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim pastaAtual As String
    Dim nomeArquivo As String
    Dim caminhoCompleto As String
    
    ' Obter as dimensões dos dados
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para acomodar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    pastaAtual = ThisWorkbook.Path
    caminhoCompleto = pastaAtual & "\" & nomeArquivo
    
    ' Criar novo workbook e salvar os dados
    Dim novoWB As Workbook
    Set novoWB = Workbooks.Add
    Dim novaWS As Worksheet
    Set novaWS = novoWB.Sheets(1)
    
    ' Colar os dados do array na nova planilha
    novaWS.Range(novaWS.Cells(1, 1), novaWS.Cells(ultimaLinha, ultimaColuna)).Value = dadosArray
    
    ' Salvar o novo arquivo com nome aleatório
    novoWB.SaveAs Filename:=caminhoCompleto
    novoWB.Close SaveChanges:=False
    
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub
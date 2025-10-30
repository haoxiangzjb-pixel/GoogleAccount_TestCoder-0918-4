#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número foi fornecido
    if [ -z "$number" ]; then
        echo "Erro: Nenhum número fornecido"
        return 1
    fi
    
    # Verifica se o número é par usando o operador de módulo
    if [ $((number % 2)) -eq 0 ]; then
        echo "true"
        return 0
    else
        echo "false"
        return 1
    fi
}

# Exemplo de uso (opcional)
if [ $# -eq 1 ]; then
    result=$(is_even $1)
    if [ "$result" = "true" ]; then
        echo "O número $1 é par"
    else
        echo "O número $1 é ímpar"
    fi
fi
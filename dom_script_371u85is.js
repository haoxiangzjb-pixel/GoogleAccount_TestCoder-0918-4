// Função para alterar o texto de um elemento pelo ID
function alterarTextoElemento(id, novoTexto) {
    const elemento = document.getElementById(id);
    if (elemento) {
        elemento.textContent = novoTexto;
        return true;
    }
    return false;
}

// Função para alterar o texto de um elemento pela classe
function alterarTextoPorClasse(className, novoTexto, index = 0) {
    const elementos = document.getElementsByClassName(className);
    if (elementos && elementos[index]) {
        elementos[index].textContent = novoTexto;
        return true;
    }
    return false;
}

// Função para alterar o texto de um elemento por seletor CSS
function alterarTextoPorSeletor(seletor, novoTexto) {
    const elemento = document.querySelector(seletor);
    if (elemento) {
        elemento.textContent = novoTexto;
        return true;
    }
    return false;
}

// Exemplo de uso:
// alterarTextoElemento('meuId', 'Novo texto');
// alterarTextoPorClasse('minhaClasse', 'Texto atualizado');
// alterarTextoPorSeletor('#id ou .classe', 'Texto modificado');

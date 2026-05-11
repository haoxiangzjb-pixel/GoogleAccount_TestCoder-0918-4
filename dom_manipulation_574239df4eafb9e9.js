// Script JavaScript para manipulação do DOM
// Altera o texto de um elemento HTML

// Função para alterar o texto de um elemento pelo ID
function alterarTextoElemento(id, novoTexto) {
    const elemento = document.getElementById(id);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto alterado com sucesso para: "${novoTexto}"`);
        return true;
    } else {
        console.error(`Elemento com ID "${id}" não encontrado.`);
        return false;
    }
}

// Função para alterar o texto de um elemento por seletor CSS
function alterarTextoPorSeletor(seletor, novoTexto) {
    const elemento = document.querySelector(seletor);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto alterado com sucesso para: "${novoTexto}"`);
        return true;
    } else {
        console.error(`Nenhum elemento encontrado com o seletor "${seletor}".`);
        return false;
    }
}

// Exemplo de uso ao carregar a página
document.addEventListener('DOMContentLoaded', function() {
    // Exemplo 1: Alterar texto por ID
    // alterarTextoElemento('meuElemento', 'Novo texto do elemento!');
    
    // Exemplo 2: Alterar texto por seletor CSS
    // alterarTextoPorSeletor('.minhaClasse', 'Texto alterado via classe!');
    
    console.log('Script de manipulação do DOM carregado com sucesso.');
});

// Exportar funções para uso em outros módulos (se necessário)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        alterarTextoElemento,
        alterarTextoPorSeletor
    };
}

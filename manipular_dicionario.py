import json
import random
import string

def salvar_dados_usuario(dados_usuario):
    """
    Função que recebe um dicionário com dados de usuário e salva em um arquivo JSON com nome aleatório.
    
    Args:
        dados_usuario (dict): Dicionário contendo os dados do usuário
    
    Returns:
        str: Nome do arquivo onde os dados foram salvos
    """
    # Gerar um nome de arquivo aleatório
    nome_arquivo = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    
    # Salvar o dicionário em formato JSON no arquivo
    with open(nome_arquivo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_usuario, arquivo, ensure_ascii=False, indent=4)
    
    return nome_arquivo

# Exemplo de uso
if __name__ == "__main__":
    dados_exemplo = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    nome_arquivo_salvo = salvar_dados_usuario(dados_exemplo)
    print(f"Dados do usuário salvos no arquivo: {nome_arquivo_salvo}")
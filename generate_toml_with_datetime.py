import tomli_w
import datetime
import random
import string

# Cria um dicionário com um valor datetime para marcar o tempo de configuração
config_data = {
    "configuration": {
        "timestamp": datetime.datetime.now().isoformat()
    }
}

# Gera um nome de arquivo aleatório com extensão .toml
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.toml'
file_path = f'/workspace/{random_filename}'

# Escreve os dados no arquivo TOML
with open(file_path, 'wb') as f:
    tomli_w.dump(config_data, f)

print(f"Arquivo TOML criado: {file_path}")
print("Conteúdo:")
with open(file_path, 'r') as f:
    print(f.read())
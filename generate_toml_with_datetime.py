import toml
import datetime
import random
import string

# Criar um dicionário com um valor datetime
config_data = {
    "configuracao": {
        "timestamp": datetime.datetime.now().isoformat()
    }
}

# Gerar um nome de arquivo aleatório
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Salvar o dicionário como arquivo TOML
with open(random_filename, 'w', encoding='utf-8') as f:
    toml.dump(config_data, f)

print(f"Arquivo TOML gerado: {random_filename}")
print(f"Conteúdo do arquivo:")
print(toml.dumps(config_data))
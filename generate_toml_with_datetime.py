import toml
import datetime
import random
import string
import os

def generate_random_filename(ext='.toml'):
    """Gera um nome de arquivo aleatório com a extensão especificada."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{ext}"

def create_toml_with_datetime():
    """Cria um arquivo TOML com um valor datetime."""
    # Gerar um datetime aleatório dentro de um intervalo razoável
    start_date = datetime.datetime(2020, 1, 1)
    end_date = datetime.datetime.now()
    
    # Gerar uma data aleatória entre start_date e end_date
    time_between = end_date - start_date
    random_seconds = random.randrange(int(time_between.total_seconds()))
    random_datetime = start_date + datetime.timedelta(seconds=random_seconds)
    
    # Criar dados para o arquivo TOML
    data = {
        'config': {
            'timestamp': random_datetime,
            'description': 'Arquivo de configuração com datetime'
        }
    }
    
    # Gerar nome de arquivo aleatório
    filename = generate_random_filename('.toml')
    
    # Escrever o arquivo TOML
    with open(filename, 'w') as f:
        toml.dump(data, f)
    
    print(f"Arquivo '{filename}' criado com datetime: {random_datetime}")
    return filename

if __name__ == "__main__":
    # Instalar a biblioteca toml se necessário
    try:
        import toml
    except ImportError:
        import subprocess
        subprocess.check_call(['pip', 'install', 'toml'])
        import toml
    
    create_toml_with_datetime()
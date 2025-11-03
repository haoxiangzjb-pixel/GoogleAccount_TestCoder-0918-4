import xml.etree.ElementTree as ET
import random
import string
import os

def add_metadata_attributes(xml_string):
    """
    Adiciona atributos de metadados a elementos XML.
    """
    # Parseia o XML
    root = ET.fromstring(xml_string)
    
    # Função para gerar um nome aleatório
    def generate_random_name():
        return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    
    # Adiciona atributos de metadados a cada elemento
    for elem in root.iter():
        # Adiciona atributos de metadados
        elem.set('id', generate_random_name())
        elem.set('created_at', str(random.randint(2020, 2025)) + '-' + 
                 str(random.randint(1, 12)).zfill(2) + '-' + 
                 str(random.randint(1, 28)).zfill(2))
        elem.set('version', f"{random.randint(1, 9)}.{random.randint(0, 9)}")
    
    return root

def save_xml_to_random_file(root_element):
    """
    Salva o elemento XML em um arquivo com nome aleatório.
    """
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=15)) + '.xml'
    
    # Converte o elemento para string XML
    xml_str = ET.tostring(root_element, encoding='unicode')
    
    # Salva no arquivo
    with open(random_filename, 'w', encoding='utf-8') as file:
        file.write(xml_str)
    
    print(f"Arquivo XML salvo como: {random_filename}")
    return random_filename

# Exemplo de uso
if __name__ == "__main__":
    # XML de exemplo
    sample_xml = """
    <root>
        <item>
            <title>Exemplo 1</title>
            <description>Isto é um exemplo</description>
        </item>
        <item>
            <title>Exemplo 2</title>
            <description>Outro exemplo</description>
        </item>
    </root>
    """
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Salva em arquivo com nome aleatório
    save_xml_to_random_file(modified_root)
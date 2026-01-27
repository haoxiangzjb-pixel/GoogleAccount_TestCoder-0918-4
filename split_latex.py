#!/usr/bin/env python3
import re
import random
import string

def read_latex_file(filename):
    """Lê o conteúdo do arquivo LaTeX"""
    with open(filename, 'r', encoding='utf-8') as f:
        return f.read()

def split_sections(latex_content):
    """
    Divide o conteúdo LaTeX em seções e subseções.
    Retorna uma lista de dicionários com título e conteúdo.
    """
    sections = []
    
    # Padrões para seções
    patterns = [
        (r'\\section\{([^}]*)\}', 0),
        (r'\\subsection\{([^}]*)\}', 1),
        (r'\\subsubsection\{([^}]*)\}', 2),
    ]
    
    current_section = None
    current_level = -1
    current_content = []
    
    lines = latex_content.split('\n')
    
    for line in lines:
        matched = False
        
        for pattern, level in patterns:
            match = re.match(pattern, line.strip())
            if match:
                title = match.group(1)
                
                # Se já temos uma seção sendo construída, salva ela
                if current_section is not None:
                    sections.append({
                        'title': current_section,
                        'level': current_level,
                        'content': '\n'.join(current_content).strip()
                    })
                
                # Começa nova seção
                current_section = title
                current_level = level
                current_content = []
                matched = True
                break
        
        if not matched and current_section is not None:
            current_content.append(line)
    
    # Adiciona a última seção
    if current_section is not None:
        sections.append({
            'title': current_section,
            'level': current_level,
            'content': '\n'.join(current_content).strip()
        })
    
    return sections

def generate_random_filename(extension='.tex', length=8):
    """Gera um nome de arquivo aleatório"""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    timestamp = ''.join(random.choice(string.digits) for _ in range(4))
    return f"divided_{random_part}_{timestamp}{extension}"

def save_divided_sections(sections, output_filename):
    """Salva as seções divididas em um arquivo LaTeX"""
    with open(output_filename, 'w', encoding='utf-8') as f:
        f.write("% Documento LaTeX dividido automaticamente\n\n")
        
        for section in sections:
            indent = "  " * section['level']
            
            if section['level'] == 0:
                f.write(f"{indent}\\section{{{section['title']}}}\n")
            elif section['level'] == 1:
                f.write(f"{indent}\\subsection{{{section['title']}}}\n")
            elif section['level'] == 2:
                f.write(f"{indent}\\subsubsection{{{section['title']}}}\n")
            
            if section['content']:
                f.write(f"{section['content']}\n")
            
            f.write("\n")

def main():
    # Procura por arquivos .tex no diretório atual
    import os
    tex_files = [f for f in os.listdir('.') if f.endswith('.tex') and not f.startswith('divided_')]
    
    if not tex_files:
        print("Nenhum arquivo LaTeX encontrado no diretório atual.")
        return
    
    print("Arquivos LaTeX encontrados:")
    for i, file in enumerate(tex_files, 1):
        print(f"{i}. {file}")
    
    # Usa o primeiro arquivo encontrado
    input_file = tex_files[0]
    print(f"\nProcessando arquivo: {input_file}")
    
    # Lê e divide o documento
    latex_content = read_latex_file(input_file)
    sections = split_sections(latex_content)
    
    print(f"\nTotal de seções encontradas: {len(sections)}")
    
    # Salva em arquivo com nome aleatório
    output_file = generate_random_filename()
    save_divided_sections(sections, output_file)
    
    print(f"Documento dividido salvo em: {output_file}")
    
    # Mostra um resumo das seções
    print("\nResumo das seções:")
    for i, section in enumerate(sections[:5], 1):  # Mostra as primeiras 5
        indent = "  " * section['level']
        print(f"{indent}{i}. {section['title']} (nível {section['level']})")
    
    if len(sections) > 5:
        print(f"... e mais {len(sections) - 5} seções")

if __name__ == "__main__":
    main()

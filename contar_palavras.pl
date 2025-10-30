#!/usr/bin/perl
use strict;
use warnings;

# Função para gerar nome de arquivo aleatório
sub gerar_nome_aleatorio {
    my $tamanho = shift || 5;
    my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
    my $nome = 'contagem_palavras_';
    $nome .= $caracteres[rand @caracteres] for 1..$tamanho;
    $nome .= '.txt';
    return $nome;
}

# Texto de exemplo - você pode modificar este texto conforme necessário
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é importante para análise de texto.";

# Cria um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remove pontuação e converte para minúsculas, depois divide em palavras
$texto =~ s/[[:punct:]]//g;  # Remove pontuação
my @palavras = split /\s+/, lc($texto);

# Conta cada palavra
foreach my $palavra (@palavras) {
    # Ignora palavras vazias
    next if $palavra eq '';
    $contagem_palavras{$palavra}++;
}

# Gera nome aleatório para o arquivo
my $nome_arquivo = gerar_nome_aleatorio();

# Escreve a contagem no arquivo
open(my $fh, '>', "/workspace/$nome_arquivo") or die "Não foi possível abrir o arquivo $nome_arquivo: $!";

print $fh "Contagem de palavras:\n";
print $fh "====================\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Resultados salvos em: /workspace/$nome_arquivo\n";
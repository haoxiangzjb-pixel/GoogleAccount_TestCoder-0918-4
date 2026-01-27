#!/usr/bin/perl
use strict;
use warnings;
use Digest::MD5 qw(md5_hex);

# Texto de entrada para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Contando palavras, muitas palavras!";

# Hash para armazenar contagem de palavras
my %contagem;

# Processar o texto
# Remover pontuação e converter para minúsculas
$texto =~ s/[.,!?;:]//g;
$texto =~ s/(\w+)/lc($1)/ge;

# Dividir em palavras e contar
for my $palavra (split(/\s+/, $texto)) {
    if ($palavra) {
        $contagem{$palavra}++;
    }
}

# Gerar nome aleatório usando MD5 do timestamp
my $timestamp = time();
my $nome_arquivo = "contagem_" . substr(md5_hex($timestamp), 0, 8) . ".txt";

# Salvar resultado em arquivo
open(my $fh, '>', $nome_arquivo) or die "Não foi possível criar o arquivo: $!";
print $fh "Contagem de Palavras\n";
print $fh "=" x 30 . "\n\n";

foreach my $palavra (sort keys %contagem) {
    print $fh "$palavra: $contagem{$palavra}\n";
}
close($fh);

print "Resultado salvo no arquivo: $nome_arquivo\n";
print "\nConteúdo:\n";
print "-" x 30 . "\n";

# Ler e exibir o conteúdo do arquivo
open($fh, '<', $nome_arquivo) or die "Não foi possível abrir o arquivo: $!";
while (my $linha = <$fh>) {
    print $linha;
}
close($fh);
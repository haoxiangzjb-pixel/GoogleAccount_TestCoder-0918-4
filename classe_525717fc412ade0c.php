<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico chamado quando uma propriedade não declarada é atribuída
    public function __set($nome, $valor)
    {
        echo "Definindo propriedade '$nome' com valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico chamado quando uma propriedade não declarada é acessada
    public function __get($nome)
    {
        if (array_key_exists($nome, $this->propriedades)) {
            echo "Acessando propriedade '$nome' com valor '{$this->propriedades[$nome]}'\n";
            return $this->propriedades[$nome];
        } else {
            echo "Propriedade '$nome' não existe\n";
            return null;
        }
    }

    // Método mágico chamado quando isset() ou empty() é usado em uma propriedade não declarada
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando unset() é usado em uma propriedade não declarada
    public function __unset($nome)
    {
        echo "Removendo propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com as seguintes propriedades: " . 
               print_r($this->propriedades, true);
    }

    // Método mágico chamado quando o objeto é invocado como uma função
    public function __invoke($parametro = null)
    {
        echo "O objeto foi invocado como uma função";
        if ($parametro !== null) {
            echo " com parâmetro: $parametro";
        }
        echo "\n";
    }

    // Método mágico chamado quando um método não declarado é chamado
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com argumentos: " . 
             implode(', ', $argumentos) . "\n";
    }

    // Método mágico estático chamado quando um método estático não declarado é chamado
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar o método estático '$nome' com argumentos: " . 
             implode(', ', $argumentos) . "\n";
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Testando __set e __get
$objeto->nome = "Exemplo";
echo $objeto->nome . "\n";

// Testando __isset
var_dump(isset($objeto->nome));

// Testando __unset
unset($objeto->nome);
var_dump(isset($objeto->nome));

// Testando __toString
echo $objeto . "\n";

// Testando __invoke
$objeto("parâmetro de teste");

// Testando __call
$objeto->metodoInexistente("arg1", "arg2");

// Testando __callStatic
ClasseMagica::__callStatic("metodoEstaticoInexistente", ["arg1", "arg2"]);
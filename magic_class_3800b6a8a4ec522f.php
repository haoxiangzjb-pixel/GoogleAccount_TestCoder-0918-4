<?php

/**
 * Classe de exemplo demonstrando propriedades e métodos mágicos do PHP
 */
class MagicClass
{
    // Array para armazenar propriedades dinâmicas
    private array $properties = [];

    // Array para contar acessos às propriedades
    private array $accessCount = [];

    /**
     * __construct - Método mágico chamado quando um objeto é instanciado
     */
    public function __construct(public string $name = 'Objeto Mágico')
    {
        echo "Objeto '{$this->name}' foi criado!\n";
    }

    /**
     * __destruct - Método mágico chamado quando o objeto é destruído
     */
    public function __destruct()
    {
        echo "Objeto '{$this->name}' foi destruído!\n";
    }

    /**
     * __get - Método mágico chamado ao acessar uma propriedade inacessível
     */
    public function __get(string $name): mixed
    {
        echo "__get: Acessando propriedade '{$name}'\n";
        
        if (isset($this->properties[$name])) {
            $this->accessCount[$name] = ($this->accessCount[$name] ?? 0) + 1;
            return $this->properties[$name];
        }
        
        return null;
    }

    /**
     * __set - Método mágico chamado ao atribuir valor a uma propriedade inacessível
     */
    public function __set(string $name, mixed $value): void
    {
        echo "__set: Definindo propriedade '{$name}' = '{$value}'\n";
        $this->properties[$name] = $value;
        $this->accessCount[$name] = 0;
    }

    /**
     * __isset - Método mágico chamado ao usar isset() ou empty() em propriedades inacessíveis
     */
    public function __isset(string $name): bool
    {
        echo "__isset: Verificando se '{$name}' existe\n";
        return isset($this->properties[$name]);
    }

    /**
     * __unset - Método mágico chamado ao usar unset() em propriedades inacessíveis
     */
    public function __unset(string $name): void
    {
        echo "__unset: Removendo propriedade '{$name}'\n";
        unset($this->properties[$name], $this->accessCount[$name]);
    }

    /**
     * __call - Método mágico chamado ao invocar métodos inacessíveis
     */
    public function __call(string $name, array $arguments): mixed
    {
        echo "__call: Chamando método '{$name}' com argumentos: " . json_encode($arguments) . "\n";
        
        // Exemplo: permitir métodos dinâmicos como "getPropriedade", "setPropriedade"
        $prefix = substr($name, 0, 3);
        $property = lcfirst(substr($name, 3));
        
        if ($prefix === 'get') {
            return $this->$property ?? null;
        }
        
        if ($prefix === 'set') {
            $this->$property = $arguments[0] ?? null;
            return $this;
        }
        
        return null;
    }

    /**
     * __callStatic - Método mágico chamado ao invocar métodos estáticos inacessíveis
     */
    public static function __callStatic(string $name, array $arguments): void
    {
        echo "__callStatic: Chamando método estático '{$name}' com argumentos: " . json_encode($arguments) . "\n";
    }

    /**
     * __toString - Método mágico chamado quando o objeto é tratado como string
     */
    public function __toString(): string
    {
        return "MagicClass: {$this->name} com " . count($this->properties) . " propriedades";
    }

    /**
     * __invoke - Método mágico chamado quando o objeto é tratado como função
     */
    public function __invoke(mixed $parameter = null): void
    {
        echo "__invoke: Objeto invocado como função com parâmetro: " . var_export($parameter, true) . "\n";
    }

    /**
     * __clone - Método mágico chamado quando o objeto é clonado
     */
    public function __clone(): void
    {
        echo "__clone: Objeto '{$this->name}' foi clonado\n";
    }

    /**
     * __sleep - Método mágico chamado antes de serializar o objeto
     */
    public function __sleep(): array
    {
        echo "__sleep: Preparando objeto para serialização\n";
        return ['name', 'properties'];
    }

    /**
     * __wakeup - Método mágico chamado após desserializar o objeto
     */
    public function __wakeup(): void
    {
        echo "__wakeup: Objeto foi desserializado\n";
    }

    /**
     * __debugInfo - Método mágico chamado ao usar var_dump() no objeto
     */
    public function __debugInfo(): array
    {
        return [
            'name' => $this->name,
            'propertyCount' => count($this->properties),
            'accessCount' => $this->accessCount
        ];
    }
}

// Exemplo de uso
if (php_sapi_name() === 'cli') {
    echo "=== Demonstração de Métodos Mágicos ===\n\n";

    // Criar objeto (__construct)
    $obj = new MagicClass('Meu Objeto');
    echo "\n";

    // Usar __set e __get
    $obj->idade = 25;
    $obj->cidade = 'São Paulo';
    echo "\n";

    echo "Idade: {$obj->idade}\n";
    echo "Cidade: {$obj->cidade}\n\n";

    // Usar __isset
    echo "isset idade: " . (isset($obj->idade) ? 'sim' : 'não') . "\n";
    echo "isset pais: " . (isset($obj->pais) ? 'sim' : 'não') . "\n\n";

    // Usar __call
    $obj->getNome();
    $obj->setCor('Azul');
    echo "Cor: {$obj->cor}\n\n";

    // Usar __callStatic
    MagicClass::metodoEstatico('arg1', 'arg2');
    echo "\n";

    // Usar __toString
    echo "Objeto como string: {$obj}\n\n";

    // Usar __invoke
    $obj('parametro de teste');
    echo "\n";

    // Usar __clone
    $copia = clone $obj;
    echo "\n";

    // Usar __debugInfo
    var_dump($obj);
    echo "\n";

    // Usar __unset
    unset($obj->cidade);
    echo "\n";

    // Serialização (__sleep e __wakeup)
    $serialized = serialize($obj);
    echo "\n";
    $unserialized = unserialize($serialized);
    echo "\n";

    // O destrutor será chamado automaticamente no final do script
    echo "\n=== Fim da Demonstração ===\n";
}

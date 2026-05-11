<?php

/**
 * Classe de exemplo demonstrando propriedades e métodos mágicos do PHP.
 */
class MagicClass
{
    // Propriedades privadas para armazenar dados dinamicamente
    private array $data = [];
    private string $name;
    private int $age;

    /**
     * Método mágico __construct: Executado quando um objeto é instanciado.
     */
    public function __construct(string $name, int $age)
    {
        $this->name = $name;
        $this->age = $age;
        echo "Objeto '{$this->name}' foi criado.\n";
    }

    /**
     * Método mágico __destruct: Executado quando o objeto é destruído.
     */
    public function __destruct()
    {
        echo "Objeto '{$this->name}' foi destruído.\n";
    }

    /**
     * Método mágico __get: Executado ao ler uma propriedade inacessível ou inexistente.
     */
    public function __get(string $name)
    {
        if (array_key_exists($name, $this->data)) {
            return $this->data[$name];
        }
        echo "Propriedade '{$name}' não existe. Retornando null.\n";
        return null;
    }

    /**
     * Método mágico __set: Executado ao atribuir valor a uma propriedade inacessível ou inexistente.
     */
    public function __set(string $name, $value): void
    {
        $this->data[$name] = $value;
        echo "Propriedade '{$name}' definida com o valor: {$value}\n";
    }

    /**
     * Método mágico __isset: Executado ao chamar isset() ou empty() em propriedades inacessíveis.
     */
    public function __isset(string $name): bool
    {
        return isset($this->data[$name]);
    }

    /**
     * Método mágico __unset: Executado ao chamar unset() em uma propriedade inacessível.
     */
    public function __unset(string $name): void
    {
        unset($this->data[$name]);
        echo "Propriedade '{$name}' foi removida.\n";
    }

    /**
     * Método mágico __call: Executado ao invocar um método inacessível ou inexistente em um objeto.
     */
    public function __call(string $name, array $arguments)
    {
        echo "Método '{$name}' chamado com argumentos: " . implode(', ', $arguments) . "\n";
    }

    /**
     * Método mágico __callStatic: Executado ao invocar um método inacessível ou inexistente no contexto estático.
     */
    public static function __callStatic(string $name, array $arguments)
    {
        echo "Método estático '{$name}' chamado com argumentos: " . implode(', ', $arguments) . "\n";
    }

    /**
     * Método mágico __toString: Executado quando o objeto é tratado como uma string.
     */
    public function __toString(): string
    {
        return "MagicClass Object [Name: {$this->name}, Age: {$this->age}]";
    }

    /**
     * Método mágico __invoke: Executado quando o objeto é tratado como uma função.
     */
    public function __invoke(string $message)
    {
        echo "Objeto invocado com mensagem: {$message}\n";
    }

    /**
     * Método mágico __clone: Executado quando o objeto é clonado.
     */
    public function __clone()
    {
        echo "Objeto '{$this->name}' foi clonado.\n";
    }

    /**
     * Método mágico __sleep: Executado antes da serialização do objeto.
     */
    public function __sleep(): array
    {
        echo "Preparando objeto para serialização...\n";
        return ['name', 'age', 'data'];
    }

    /**
     * Método mágico __wakeup: Executado após a desserialização do objeto.
     */
    public function __wakeup()
    {
        echo "Objeto '{$this->name}' foi desserializado.\n";
    }

    /**
     * Método mágico __debugInfo: Personaliza a saída de var_dump().
     */
    public function __debugInfo(): array
    {
        return [
            'custom_name' => $this->name,
            'custom_age' => $this->age,
            'dynamic_data' => $this->data
        ];
    }
}

// --- Exemplo de Uso ---

echo "--- Instanciando o objeto ---\n";
$obj = new MagicClass("Alice", 30);

echo "\n--- Usando __set e __get ---\n";
$obj->city = "São Paulo"; // Chama __set
echo "Cidade: " . $obj->city . "\n"; // Chama __get
echo $obj->country . "\n"; // Chama __get para propriedade inexistente

echo "\n--- Usando __isset e __unset ---\n";
var_dump(isset($obj->city)); // Chama __isset
unset($obj->city); // Chama __unset
var_dump(isset($obj->city));

echo "\n--- Usando __call ---\n";
$obj->greet("Olá", "Bom dia"); // Chama __call

echo "\n--- Usando __callStatic ---\n";
MagicClass::staticMethod("Argumento 1"); // Chama __callStatic

echo "\n--- Usando __toString ---\n";
echo $obj . "\n"; // Chama __toString implicitamente

echo "\n--- Usando __invoke ---\n";
$obj("Mensagem de teste"); // Chama __invoke

echo "\n--- Usando __clone ---\n";
$clone = clone $obj;

echo "\n--- Usando __debugInfo ---\n";
var_dump($obj);

echo "\n--- Usando __sleep e __wakeup (Serialização) ---\n";
$serialized = serialize($obj);
echo "Objeto serializado.\n";
$unserialized = unserialize($serialized);
echo "Objeto desserializado.\n";

echo "\n--- Fim da execução (chamando __destruct) ---\n";
unset($obj);
unset($clone);
unset($unserialized);

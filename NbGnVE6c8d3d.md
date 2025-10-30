# Exemplos de Código com Sintaxe Destacada

## Exemplo em Python

```python
def hello_world():
    """
    Função que imprime 'Hello, World!' na tela
    """
    print("Hello, World!")
    
    # Exemplo de cálculo
    numbers = [1, 2, 3, 4, 5]
    squared_numbers = [n**2 for n in numbers]
    return squared_numbers

# Chamada da função
result = hello_world()
print(f"Quadrados: {result}")
```

## Exemplo em JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

// Exemplo de uso
const number = 5;
const result = factorial(number);
console.log(`O fatorial de ${number} é ${result}`);

// Exemplo com arrow function
const greet = (name) => {
    return `Olá, ${name}!`;
};

console.log(greet('Mundo'));
```

## Exemplo em C++

```cpp
#include <iostream>
#include <vector>
#include <string>

int main() {
    std::vector<std::string> items = {"maçã", "banana", "laranja"};
    
    std::cout << "Lista de frutas:" << std::endl;
    for (size_t i = 0; i < items.size(); ++i) {
        std::cout << (i + 1) << ". " << items[i] << std::endl;
    }
    
    // Cálculo simples
    int a = 10, b = 20;
    int sum = a + b;
    std::cout << "Soma: " << sum << std::endl;
    
    return 0;
}
```

## Exemplo em HTML com CSS e JavaScript

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo HTML</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f0f0f0;
        }
        
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        
        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Exemplo Interativo</h1>
        <p>Clique no botão para ver uma mensagem:</p>
        <button onclick="showMessage()">Clique aqui</button>
        <p id="message"></p>
    </div>

    <script>
        function showMessage() {
            const messages = [
                "Você clicou no botão!",
                "Parabéns por interagir!",
                "Isso é um exemplo de JavaScript em HTML!"
            ];
            
            const randomIndex = Math.floor(Math.random() * messages.length);
            document.getElementById('message').innerHTML = 
                '<strong>' + messages[randomIndex] + '</strong>';
        }
    </script>
</body>
</html>
```
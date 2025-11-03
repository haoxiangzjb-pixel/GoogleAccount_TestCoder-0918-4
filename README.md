# Módulo Angular Exemplo

Este é um exemplo de módulo Angular contendo componentes e serviços.

## Estrutura

- `angular-module-example.ts` - Módulo principal do Angular
- `app.component.ts` - Componente raiz da aplicação
- `header/` - Componente de cabeçalho
- `footer/` - Componente de rodapé
- `data/` - Componente que exibe dados do usuário
- `services/` - Serviços da aplicação

## Componentes

### AppComponent
- Componente raiz da aplicação
- Inclui os componentes de cabeçalho, conteúdo principal e rodapé

### HeaderComponent
- Exibe o cabeçalho da aplicação
- Inclui navegação com links

### FooterComponent
- Exibe o rodapé da aplicação

### DataComponent
- Exibe dados do usuário
- Faz chamada ao serviço UserService para obter os dados

## Serviços

### UserService
- Fornece dados de usuário
- Simula uma chamada HTTP para obter dados

## Para usar

Para usar este módulo em um projeto Angular:

1. Instale as dependências listadas no package.json
2. Importe o módulo em seu módulo principal
3. Use os componentes em seus templates
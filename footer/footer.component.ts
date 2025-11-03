import { Component } from '@angular/core';

@Component({
  selector: 'app-footer',
  template: `
    <footer>
      <p>&copy; 2023 Exemplo de App Angular. Todos os direitos reservados.</p>
    </footer>
  `,
  styleUrls: ['./footer.component.css']
})
export class FooterComponent {
  constructor() { }
}
import { Component } from '@angular/core';

@Component({
  selector: 'app-header',
  template: `
    <header>
      <h2>Cabeçalho do App</h2>
      <nav>
        <ul>
          <li><a routerLink="/">Home</a></li>
          <li><a routerLink="/about">Sobre</a></li>
          <li><a routerLink="/contact">Contato</a></li>
        </ul>
      </nav>
    </header>
  `,
  styleUrls: ['./header.component.css']
})
export class HeaderComponent {
  constructor() { }
}
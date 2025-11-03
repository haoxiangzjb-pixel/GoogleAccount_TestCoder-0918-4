import { Component, OnInit } from '@angular/core';
import { UserService } from '../services/user.service';

@Component({
  selector: 'app-data',
  template: `
    <div class="data-container">
      <h3>Dados do Usuário</h3>
      <div *ngIf="userData; else noData">
        <p>Nome: {{ userData.name }}</p>
        <p>Email: {{ userData.email }}</p>
      </div>
      <ng-template #noData>
        <p>Nenhum dado disponível.</p>
      </ng-template>
      <button (click)="loadUserData()">Carregar Dados</button>
    </div>
  `,
  styleUrls: ['./data.component.css']
})
export class DataComponent implements OnInit {
  userData: any;

  constructor(private userService: UserService) { }

  ngOnInit(): void {
    this.loadUserData();
  }

  loadUserData(): void {
    this.userService.getUserData().subscribe(
      data => {
        this.userData = data;
      },
      error => {
        console.error('Erro ao carregar dados do usuário', error);
      }
    );
  }
}
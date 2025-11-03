import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, of } from 'rxjs';
import { delay } from 'rxjs/operators';

@Injectable({
  providedIn: 'root'
})
export class UserService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/users/1'; // API de exemplo

  constructor(private http: HttpClient) { }

  getUserData(): Observable<any> {
    // Em uma aplicação real, isso faria uma chamada HTTP real
    // Por simplicidade, retornando dados simulados
    const mockData = {
      name: 'João Silva',
      email: 'joao.silva@example.com',
      phone: '(11) 98765-4321',
      website: 'joaosilva.com.br'
    };

    // Simulando uma chamada assíncrona
    return of(mockData).pipe(delay(500));
    
    // Para uma chamada real à API, descomente a linha abaixo:
    // return this.http.get(this.apiUrl);
  }
}
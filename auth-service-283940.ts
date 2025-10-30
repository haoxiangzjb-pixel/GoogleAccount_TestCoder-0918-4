import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  token: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en localStorage al iniciar
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de una llamada a la API de autenticación
    return new Observable(observer => {
      // Aquí normalmente harías una solicitud HTTP a tu backend
      setTimeout(() => {
        if (username === 'admin' && password === 'password') {
          const mockUser: User = {
            id: 1,
            username: username,
            email: 'admin@example.com',
            token: 'mock-jwt-token'
          };
          
          localStorage.setItem('currentUser', JSON.stringify(mockUser));
          this.currentUserSubject.next(mockUser);
          observer.next({ success: true, user: mockUser });
        } else {
          observer.error({ error: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  logout(): void {
    localStorage.removeItem('currentUser');
    localStorage.removeItem('token');
    this.currentUserSubject.next(null);
  }

  isLoggedIn(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  getToken(): string | null {
    const user = this.getCurrentUser();
    return user ? user.token : null;
  }
}
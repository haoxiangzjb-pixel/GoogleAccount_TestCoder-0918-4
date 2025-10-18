import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Определите структуру данных, которые вы ожидаете получить
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchingService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Пример API

  constructor(private http: HttpClient) { }

  /**
   * Метод для получения данных через HTTP GET запрос
   * @param endpoint Конечная точка API
   * @returns Observable с данными
   */
  getData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<DataResponse>(url);
  }

  /**
   * Метод для отправки данных через HTTP POST запрос
   * @param endpoint Конечная точка API
   * @param data Данные для отправки
   * @returns Observable с результатом
   */
  postData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataResponse>(url, data, { headers });
  }

  /**
   * Метод для обновления данных через HTTP PUT запрос
   * @param endpoint Конечная точка API
   * @param data Данные для обновления
   * @returns Observable с результатом
   */
  putData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataResponse>(url, data, { headers });
  }

  /**
   * Метод для удаления данных через HTTP DELETE запрос
   * @param endpoint Конечная точка API
   * @returns Observable с результатом
   */
  deleteData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<DataResponse>(url);
  }
}
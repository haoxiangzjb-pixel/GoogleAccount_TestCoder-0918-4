import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Define your API response interface here
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * Fetch data from the API
   * @param endpoint The API endpoint to fetch from
   * @returns Observable of the API response
   */
  fetchData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.get<ApiResponse>(url, { headers });
  }

  /**
   * Post data to the API
   * @param endpoint The API endpoint to post to
   * @param data The data to send
   * @returns Observable of the API response
   */
  postData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.post<ApiResponse>(url, data, { headers });
  }

  /**
   * Put data to the API
   * @param endpoint The API endpoint to put to
   * @param data The data to send
   * @returns Observable of the API response
   */
  putData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.put<ApiResponse>(url, data, { headers });
  }

  /**
   * Delete data from the API
   * @param endpoint The API endpoint to delete from
   * @returns Observable of the API response
   */
  deleteData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.delete<ApiResponse>(url, { headers });
  }
}
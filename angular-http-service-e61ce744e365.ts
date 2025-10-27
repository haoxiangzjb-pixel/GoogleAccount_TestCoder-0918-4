import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define the structure of your expected response data here
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API endpoint

  constructor(private http: HttpClient) { }

  /**
   * Makes a GET request to fetch data
   * @param endpoint The API endpoint to fetch data from
   * @returns Observable containing the response data
   */
  getData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<DataResponse>(url);
  }

  /**
   * Makes a POST request to send data
   * @param endpoint The API endpoint to send data to
   * @param data The data to send in the request body
   * @returns Observable containing the response data
   */
  postData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataResponse>(url, data, { headers });
  }

  /**
   * Makes a PUT request to update data
   * @param endpoint The API endpoint to update data at
   * @param data The data to send in the request body
   * @returns Observable containing the response data
   */
  putData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataResponse>(url, data, { headers });
  }

  /**
   * Makes a DELETE request to delete data
   * @param endpoint The API endpoint to delete data from
   * @returns Observable containing the response data
   */
  deleteData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<DataResponse>(url);
  }
}
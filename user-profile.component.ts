import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card">
      <h2>User Profile</h2>
      <div class="profile-info" *ngIf="user">
        <p><strong>ID:</strong> {{ user.id }}</p>
        <p><strong>Name:</strong> {{ user.name }}</p>
        <p><strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a></p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a></p>
        <div *ngIf="user.address" class="address-section">
          <h3>Address</h3>
          <p>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</p>
        </div>
        <div *ngIf="user.company" class="company-section">
          <h3>Company</h3>
          <p>{{ user.company.name }}</p>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #ccc;
      border-radius: 8px;
      padding: 16px;
      margin: 16px 0;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      max-width: 500px;
    }
    
    .profile-info p {
      margin: 8px 0;
    }
    
    .address-section, .company-section {
      margin-top: 12px;
      padding-top: 12px;
      border-top: 1px solid #eee;
    }
    
    h2 {
      margin-top: 0;
      color: #333;
    }
    
    h3 {
      margin-bottom: 4px;
      color: #555;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}
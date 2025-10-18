import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.firstName + ' ' + user.lastName" 
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}
        </div>
        <h2>{{ user.firstName }} {{ user.lastName }}</h2>
      </div>
      
      <div class="profile-details">
        <div class="detail-row">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        
        <div class="detail-row" *ngIf="user.phone">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-row">
          <label>Member since:</label>
          <span>{{ user.joinDate | date:'mediumDate' }}</span>
        </div>
        
        <div class="bio" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      max-width: 400px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin: 0 auto 10px;
    }
    
    .profile-header h2 {
      margin: 10px 0 0 0;
      color: #333;
    }
    
    .profile-details {
      text-align: left;
    }
    
    .detail-row {
      display: flex;
      margin-bottom: 12px;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-row label {
      font-weight: bold;
      width: 100px;
      color: #555;
    }
    
    .detail-row span {
      flex: 1;
      color: #333;
    }
    
    .bio label {
      font-weight: bold;
      color: #555;
    }
    
    .bio p {
      margin: 8px 0 0 0;
      line-height: 1.5;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}
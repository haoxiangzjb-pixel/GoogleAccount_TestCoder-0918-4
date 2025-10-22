import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar">
        <div class="default-avatar" *ngIf="!user.avatar">{{ user.name.charAt(0) }}</div>
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="email">{{ user.email }}</p>
          <p class="location" *ngIf="user.location">{{ user.location }}</p>
        </div>
      </div>
      <div class="profile-details">
        <p class="bio" *ngIf="user.bio">{{ user.bio }}</p>
        <div class="join-date">Member since: {{ user.joinDate | date:'longDate' }}</div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      max-width: 400px;
      margin: 20px auto;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
    }
    
    .avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      font-size: 1.5em;
    }
    
    .email {
      color: #666;
      margin: 0 0 5px 0;
    }
    
    .location {
      color: #888;
      margin: 0;
      font-size: 0.9em;
    }
    
    .bio {
      color: #333;
      line-height: 1.5;
    }
    
    .join-date {
      color: #888;
      font-size: 0.9em;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}
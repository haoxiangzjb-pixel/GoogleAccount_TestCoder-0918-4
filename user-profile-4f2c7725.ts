import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
             alt="User Avatar" 
             class="avatar">
        <div class="user-info">
          <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
          <p class="email">{{ userProfile.email }}</p>
          <p class="phone">{{ userProfile.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <h2>About</h2>
        <p>{{ userProfile.bio }}</p>
        
        <h2>Address</h2>
        <p>{{ userProfile.address }}</p>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email, .phone {
      margin: 3px 0;
      color: #666;
    }
    
    .profile-details h2 {
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .profile-details p {
      line-height: 1.6;
      color: #555;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    avatar: 'https://via.placeholder.com/150'
  };

  constructor() { }

  ngOnInit(): void {
    // This is where you would typically fetch user data from a service
  }
}
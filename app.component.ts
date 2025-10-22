import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="container">
      <h1>User Profile Component Demo</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
      max-width: 800px;
      margin: 0 auto;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  sampleUser: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    bio: 'Software developer with 5 years of experience in Angular and TypeScript.',
    joinDate: '2020-05-15',
    location: 'San Francisco, CA',
    avatar: 'https://via.placeholder.com/150'
  };
}
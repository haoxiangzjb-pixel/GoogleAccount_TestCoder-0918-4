import { Component } from '@angular/core';
import { DateFormatPipe } from './date-format.pipe';

@Component({
  selector: 'app-date-example',
  template: `
    <div>
      <h3>Date Format Pipe Examples:</h3>
      <p>Default format (yyyy-MM-dd): {{ currentDate | dateFormat }}</p>
      <p>Short format: {{ currentDate | dateFormat:'short' }}</p>
      <p>Long format: {{ currentDate | dateFormat:'long' }}</p>
      <p>Time format: {{ currentDate | dateFormat:'time' }}</p>
      <p>Custom format dd/MM/yyyy: {{ currentDate | dateFormat:'dd/MM/yyyy' }}</p>
      <p>Custom format MM-dd-yyyy: {{ currentDate | dateFormat:'MM-dd-yyyy' }}</p>
    </div>
  `,
  standalone: true,
  imports: [DateFormatPipe]
})
export class DateExampleComponent {
  currentDate: Date = new Date();
}
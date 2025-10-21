import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number | null | undefined, format: string = 'yyyy-MM-dd'): string {
    if (value === null || value === undefined) {
      return '';
    }

    let date: Date;

    // 将输入值转换为Date对象
    if (value instanceof Date) {
      date = value;
    } else if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设数字是时间戳
      date = new Date(value);
    } else {
      return '';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return '';
    }

    // 根据格式字符串格式化日期
    switch (format) {
      case 'short':
        return this.formatShort(date);
      case 'long':
        return this.formatLong(date);
      case 'time':
        return this.formatTime(date);
      case 'dd/MM/yyyy':
        return this.formatCustom(date, 'dd/MM/yyyy');
      case 'MM-dd-yyyy':
        return this.formatCustom(date, 'MM-dd-yyyy');
      case 'yyyy-MM-dd':
      default:
        return this.formatCustom(date, 'yyyy-MM-dd');
    }
  }

  private formatShort(date: Date): string {
    return date.toLocaleDateString();
  }

  private formatLong(date: Date): string {
    return date.toLocaleDateString('en-US', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  }

  private formatTime(date: Date): string {
    return date.toLocaleTimeString();
  }

  private formatCustom(date: Date, format: string): string {
    const day = date.getDate().toString().padStart(2, '0');
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const year = date.getFullYear().toString();
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    const seconds = date.getSeconds().toString().padStart(2, '0');

    return format
      .replace('dd', day)
      .replace('MM', month)
      .replace('yyyy', year)
      .replace('HH', hours)
      .replace('mm', minutes)
      .replace('ss', seconds);
  }
}
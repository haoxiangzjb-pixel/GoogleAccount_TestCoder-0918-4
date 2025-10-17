import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {

  transform(value: Date | string | number, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    let date: Date;

    // 将输入值转换为Date对象
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设数字是时间戳
      date = new Date(value);
    } else {
      date = value;
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return '';
    }

    // 根据格式字符串格式化日期
    const map: { [key: string]: string } = {
      'yyyy': date.getFullYear().toString(),
      'MM': (date.getMonth() + 1).toString().padStart(2, '0'),
      'dd': date.getDate().toString().padStart(2, '0'),
      'HH': date.getHours().toString().padStart(2, '0'),
      'mm': date.getMinutes().toString().padStart(2, '0'),
      'ss': date.getSeconds().toString().padStart(2, '0'),
      'HH24': date.getHours().toString().padStart(2, '0'),
      'MI': date.getMinutes().toString().padStart(2, '0'),
      'SS': date.getSeconds().toString().padStart(2, '0'),
    };

    // 替换格式字符串中的标记
    let formattedDate = format;
    for (const [token, replacement] of Object.entries(map)) {
      formattedDate = formattedDate.replace(new RegExp(token, 'g'), replacement);
    }

    return formattedDate;
  }
}
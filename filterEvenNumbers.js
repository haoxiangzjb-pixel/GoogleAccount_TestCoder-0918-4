const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的数组
 */
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error('输入必须是一个数组');
  }
  
  return arr.filter(num => {
    if (typeof num !== 'number') {
      throw new Error('数组中的所有元素都必须是数字');
    }
    return num % 2 === 0;
  });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机生成的文件名
 */
function generateRandomFileName(extension = '.txt') {
  const randomString = Math.random().toString(36).substring(2, 10);
  const timestamp = Date.now();
  return `filtered_evens_${timestamp}_${randomString}${extension}`;
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterAndSaveEvenNumbers(arr, outputDir = './') {
  try {
    // 过滤偶数
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const fileName = generateRandomFileName('.json');
    const filePath = path.join(outputDir, fileName);
    
    // 将结果转换为JSON并保存到文件
    const dataToSave = {
      originalArray: arr,
      evenNumbers: evenNumbers,
      count: evenNumbers.length
    };
    
    fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
    
    console.log(`偶数过滤完成！结果已保存到: ${filePath}`);
    return filePath;
  } catch (error) {
    console.error('保存文件时发生错误:', error.message);
    throw error;
  }
}

// 示例用法
if (require.main === module) {
  // 测试数据
  const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  
  console.log('原始数组:', testArray);
  
  // 直接过滤偶数
  const evenNumbers = filterEvenNumbers(testArray);
  console.log('过滤出的偶数:', evenNumbers);
  
  // 过滤并保存到文件
  const savedFilePath = filterAndSaveEvenNumbers(testArray, '/workspace');
  console.log('文件已保存到:', savedFilePath);
}

// 导出函数以便在其他地方使用
module.exports = {
  filterEvenNumbers,
  filterAndSaveEvenNumbers,
  generateRandomFileName
};
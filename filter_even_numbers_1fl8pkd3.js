/**
 * JavaScript函数，用于过滤数组中的偶数
 * 并将结果保存到随机命名的文件中
 */

const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组元素必须是数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [outputDir='/workspace'] - 输出目录
 * @returns {string} - 生成文件的路径
 */
function filterAndSaveEvenNumbers(arr, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const randomFileName = 'even_numbers_' + Math.random().toString(36).substring(2, 10) + '.json';
    const filePath = path.join(outputDir, randomFileName);
    
    // 将偶数数组写入文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数数组已保存到: ${filePath}`);
    console.log(`过滤出的偶数:`, evenNumbers);
    
    return filePath;
}

// 示例使用
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
    console.log('原始数组:', testArray);
    
    const evenNumbers = filterEvenNumbers(testArray);
    console.log('过滤出的偶数:', evenNumbers);
    
    // 保存到随机命名的文件
    const savedFilePath = filterAndSaveEvenNumbers(testArray);
    
    console.log('文件保存成功！');
}

// 导出函数以供其他模块使用
module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers
};
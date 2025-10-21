const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='/workspace'] - 保存文件的目录
 * @returns {string} 保存的文件路径
 */
function filterEvenNumbersAndSave(array, directory = '/workspace') {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error('第一个参数必须是数组');
    }
    
    if (typeof directory !== 'string') {
        throw new Error('目录路径必须是字符串');
    }
    
    // 检查目录是否存在，如果不存在则创建
    if (!fs.existsSync(directory)) {
        fs.mkdirSync(directory, { recursive: true });
    }
    
    // 过滤出偶数
    const evenNumbers = array.filter(num => {
        // 确保元素是数字
        if (typeof num !== 'number' || isNaN(num)) {
            console.warn(`警告: ${num} 不是有效数字，已跳过`);
            return false;
        }
        return num % 2 === 0;
    });
    
    // 生成随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = path.join(directory, randomFileName);
    
    // 将偶数数组转换为JSON并保存到文件
    const dataToSave = {
        originalArray: array,
        evenNumbers: evenNumbers,
        count: evenNumbers.length,
        timestamp: new Date().toISOString()
    };
    
    try {
        fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`原数组: [${array.join(', ')}]`);
        console.log(`偶数: [${evenNumbers.join(', ')}]`);
        console.log(`偶数个数: ${evenNumbers.length}`);
        
        return filePath;
    } catch (error) {
        console.error('保存文件时出错:', error);
        throw error;
    }
}

// 示例用法
try {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
    const savedFilePath = filterEvenNumbersAndSave(testArray);
    
    // 再次测试，使用不同的数组
    const anotherArray = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20];
    const anotherFilePath = filterEvenNumbersAndSave(anotherArray);
    
} catch (error) {
    console.error('执行出错:', error.message);
}

module.exports = { filterEvenNumbersAndSave };
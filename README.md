# 旋转动画演示

这个项目包含一个CSS旋转动画的演示。

## 文件说明

- `rotation-animation.css`: 包含旋转动画的CSS代码
- `demo.html`: 演示页面，展示不同速度的旋转动画效果
- `README.md`: 本说明文件

## 动画效果

CSS文件中定义了三种旋转动画：

1. `.rotating-element`: 基本旋转动画 (2秒/圈)
2. `.slow-rotation`: 慢速旋转 (4秒/圈)
3. `.fast-rotation`: 快速旋转 (1秒/圈)

## 如何查看演示

要查看动画效果，可以启动一个本地服务器：

```bash
cd /workspace
python3 -m http.server 8000
```

然后在浏览器中访问 `http://localhost:8000/demo.html`

## 使用方法

要将这些动画应用到您自己的项目中，只需：

1. 将 `rotation-animation.css` 文件添加到您的项目中
2. 在HTML元素上应用相应的CSS类
3. 根据需要调整动画速度或元素样式
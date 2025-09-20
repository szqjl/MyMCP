# Figma 集成工具使用指南

## 🎨 功能概述

Figma 集成工具让您能够直接在 Cursor 中与 Figma 设计文件进行交互，实现设计到代码的自动化流程。

## 🔧 主要功能

### 1. 获取设计文件信息
- 读取 Figma 文件基本信息
- 获取最后修改时间
- 查看文件版本历史

### 2. 提取设计令牌
- 自动提取颜色系统
- 提取字体规范
- 获取间距和效果规范

### 3. 组件库管理
- 读取 Figma 组件信息
- 同步组件到项目
- 生成组件文档

### 4. 设计同步
- 自动同步最新设计稿
- 生成设计规范文档
- 创建设计到代码的桥梁

## 🚀 使用方法

### 获取 Figma 访问令牌

1. 登录 [Figma](https://www.figma.com)
2. 进入 **Settings** → **Account** → **Personal access tokens**
3. 点击 **Generate new token**
4. 复制生成的令牌

### 获取文件密钥

1. 打开 Figma 设计文件
2. 从 URL 中复制文件 ID
   ```
   https://www.figma.com/file/FILE_KEY/File-Name
   ```
   其中 `FILE_KEY` 就是您需要的文件密钥

### 使用示例

在 Cursor 聊天中输入：

```
获取这个 Figma 文件的设计信息：
文件密钥：abc123def456
访问令牌：figd_xxxxxxxxxxxx
```

```
提取设计中的颜色和字体规范：
文件密钥：abc123def456
访问令牌：figd_xxxxxxxxxxxx
```

```
同步 Figma 组件库到我的项目：
文件密钥：abc123def456
访问令牌：figd_xxxxxxxxxxxx
项目路径：D:\my-project
```

## 📋 输出示例

### 设计文件信息
```json
{
  "success": true,
  "file_name": "移动应用设计",
  "last_modified": "2024-01-15T10:30:00Z",
  "version": "v2.1.0",
  "message": "Figma 文件信息获取成功"
}
```

### 设计令牌
```json
{
  "success": true,
  "design_tokens": {
    "colors": [
      {
        "name": "Primary Blue",
        "description": "主要蓝色 #007AFF",
        "key": "S:abc123"
      }
    ],
    "typography": [
      {
        "name": "Heading 1",
        "description": "大标题 24px Bold",
        "key": "S:def456"
      }
    ]
  },
  "total_styles": 15,
  "message": "成功提取 15 个设计样式"
}
```

### 组件信息
```json
{
  "success": true,
  "components": [
    {
      "name": "Button Primary",
      "description": "主要按钮组件",
      "key": "I:ghi789",
      "created_at": "2024-01-01T00:00:00Z",
      "modified_at": "2024-01-15T10:30:00Z"
    }
  ],
  "total_components": 25,
  "message": "成功获取 25 个组件信息"
}
```

## 🔄 实时互动说明

### ✅ 可以实现
- **设计稿同步** - 自动获取最新设计稿
- **组件提取** - 实时提取组件信息
- **规范生成** - 自动生成设计规范
- **版本对比** - 对比设计版本差异

### ❌ 限制
- **非实时协作** - 不是像 Figma 客户端那样的实时协作
- **API 限制** - 受 Figma API 调用频率限制
- **权限要求** - 需要 Figma 访问令牌

## 🛠️ 故障排除

### 常见问题

1. **API 请求失败**
   - 检查访问令牌是否正确
   - 确认文件密钥是否正确
   - 验证文件权限设置

2. **无法获取设计信息**
   - 确认文件是公开的或您有访问权限
   - 检查网络连接
   - 验证 Figma API 状态

3. **设计同步失败**
   - 检查项目路径是否正确
   - 确认有文件写入权限
   - 验证 Python 环境

## 💡 最佳实践

1. **定期同步** - 设置定期同步任务保持设计稿最新
2. **版本管理** - 使用 Git 管理设计同步的文件
3. **团队协作** - 与设计师共享设计令牌和规范
4. **自动化流程** - 结合 CI/CD 实现设计到代码的自动化

## 🔗 相关资源

- [Figma API 文档](https://www.figma.com/developers/api)
- [Figma 访问令牌管理](https://www.figma.com/developers/api#access-tokens)
- [设计令牌规范](https://spectrum.adobe.com/page/design-tokens/)

---

**最后更新**: 2024年9月20日

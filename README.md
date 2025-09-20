# MyMCP - 个人 MCP 工具包

## 🚀 简介

MyMCP 是一个完整的 MCP (Model Context Protocol) 工具包，包含项目分析、设计平台集成和实时文档获取功能。专为 Cursor 编辑器设计，让 AI 助手能够更好地理解和分析您的项目。

## ✨ 功能特性

### 1. 项目分析工具
- 📊 分析项目代码质量
- 📁 显示项目文件结构
- 📈 获取项目统计信息
- 🔍 代码质量评估

### 2. 设计平台集成工具
- 🎨 生成设计简报
- 🎯 推荐设计资源
- ✅ 验证设计规格
- 📋 生成设计检查清单

### 3. Context7 实时文档
- 📚 获取最新技术文档
- 🔍 查找代码示例
- 🆕 实时更新内容
- 💡 智能推荐

## 🛠️ 系统要求

- **Python 3.8+**
- **Node.js 16+**
- **Cursor 编辑器**

## 🚀 快速开始

### 方法1：一键部署（推荐）
```bash
# 下载并运行部署脚本
deploy_to_new_computer.bat
```

### 方法2：手动部署
1. 安装 Python 和 Node.js
2. 安装 MCP 库：`pip install mcp`
3. 运行部署脚本

## 📖 使用方法

### 在新项目中使用
```bash
# 部署 MCP 工具到项目
mcp.bat "D:\your-project"
```

### 在 Cursor 中使用
```
"分析这个项目的代码质量"
"为这个项目生成设计简报"
"获取React最新文档"
```

## 📁 文件结构

```
MyMCP/
├── simple_mcp_server.py          # 项目分析工具
├── design_mcp_server.py          # 设计平台集成工具
├── mcp.bat                       # 项目部署脚本
├── deploy_to_new_computer.bat    # 新电脑部署脚本
├── 新电脑部署指南.md             # 部署说明
└── README.md                     # 项目说明
```

## 🔧 配置说明

部署后会在项目中创建 `.cursor/mcp.json` 配置文件：

```json
{
  "mcpServers": {
    "项目分析工具": {
      "command": "python",
      "args": ["C:\\Users\\Jennifer\\mcp-tools\\simple_mcp_server.py"],
      "env": {
        "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools"
      }
    },
    "设计平台集成工具": {
      "command": "python",
      "args": ["C:\\Users\\Jennifer\\mcp-tools\\design_mcp_server.py"],
      "env": {
        "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools"
      }
    },
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    }
  }
}
```

## 🎯 使用示例

### 项目分析
- "分析这个项目的代码质量"
- "显示项目文件结构"
- "获取项目基本信息"

### 设计辅助
- "为我的小程序生成设计简报"
- "推荐一些图标资源"
- "验证设计规格：750x1334px"

### 技术文档
- "获取微信小程序最新API文档"
- "查找React组件使用方法"
- "获取某个技术的最新更新"

## 🔍 故障排除

### 常见问题
1. **Python 未找到** - 确保 Python 已安装并添加到 PATH
2. **Node.js 未找到** - 确保 Node.js 已安装并添加到 PATH
3. **MCP 库安装失败** - 使用国内镜像源安装
4. **权限问题** - 以管理员身份运行

### 解决方案
- 查看 `新电脑部署指南.md` 获取详细说明
- 检查系统要求是否满足
- 验证软件安装是否正确

## 📝 更新日志

### v1.0.0 (2024-09-19)
- ✅ 初始版本发布
- ✅ 项目分析工具
- ✅ 设计平台集成工具
- ✅ Context7 实时文档
- ✅ 一键部署脚本

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📞 支持

如有问题，请查看部署指南或提交 Issue。

---

**MyMCP** - 让 AI 助手更智能地理解您的项目！

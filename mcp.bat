@echo off
echo MCP Tools Quick Setup...

if "%1"=="" (
    echo Usage: mcp "project-path"
    echo Example: mcp "D:\my-project"
    pause
    exit /b 1
)

set "PROJECT_PATH=%1"
echo Project Path: %PROJECT_PATH%

:: Create .cursor directory
if not exist "%PROJECT_PATH%\.cursor" (
    mkdir "%PROJECT_PATH%\.cursor"
    echo Created .cursor directory
)

:: Create config file
echo {> "%PROJECT_PATH%\.cursor\mcp.json"
echo   "mcpServers": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "项目分析工具": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "python",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["C:\\Users\\Jennifer\\mcp-tools\\simple_mcp_server.py"],>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "env": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo         "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools">> "%PROJECT_PATH%\.cursor\mcp.json"
echo       }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "设计平台集成工具": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "python",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["C:\\Users\\Jennifer\\mcp-tools\\design_mcp_server.py"],>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "env": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo         "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools">> "%PROJECT_PATH%\.cursor\mcp.json"
echo       }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "context7": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "npx",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["-y", "@upstash/context7-mcp@latest"]>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "fetch": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "cmd",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["/c", "npx", "-y", "@kazuph/mcp-fetch", "--config", "{}"]>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "memory": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "npx",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["-y", "@modelcontextprotocol/server-memory"],>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "env": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo         "MEMORY_FILE_PATH": "%%PROJECT_PATH%%\\.cursor\\memory.json">> "%PROJECT_PATH%\.cursor\mcp.json"
echo       }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "leetcode-helper": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "npx",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["-y", "cursor-leetcode-mcp@latest"]>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "color-palette": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "npx",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["-y", "cursor-color-palette-mcp@latest"]>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "figma-integration": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "python",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["C:\\Users\\Jennifer\\mcp-tools\\figma_mcp_server.py"],>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "env": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo         "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools">> "%PROJECT_PATH%\.cursor\mcp.json"
echo       }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     },>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     "jishi-design": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "command": "python",>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "args": ["C:\\Users\\Jennifer\\mcp-tools\\jishi_design_mcp_server.py"],>> "%PROJECT_PATH%\.cursor\mcp.json"
echo       "env": {>> "%PROJECT_PATH%\.cursor\mcp.json"
echo         "PYTHONPATH": "C:\\Users\\Jennifer\\mcp-tools">> "%PROJECT_PATH%\.cursor\mcp.json"
echo       }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo     }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo   }>> "%PROJECT_PATH%\.cursor\mcp.json"
echo }>> "%PROJECT_PATH%\.cursor\mcp.json"

echo MCP config file created

echo.
echo Setup Complete!
echo Next Steps:
echo 1. Restart Cursor
echo 2. Use MCP tools in chat
echo.
echo Usage Examples:
echo - "Analyze project code quality"
echo - "Generate design brief for this project"
echo - "Get React latest documentation"
echo - "Use fetch to get webpage content"
echo - "Remember my coding preferences"
echo - "Analyze LeetCode algorithm problems"
echo - "Generate color palette for my brand"
echo - "Sync Figma design to my project"
echo - "Sync Jishi Design to my project"
echo.
pause
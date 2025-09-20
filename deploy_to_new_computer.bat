@echo off
echo MCP Tools Deployment to New Computer...
echo.

:: Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python first: https://www.python.org/downloads/
    pause
    exit /b 1
)

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js first: https://nodejs.org/
    pause
    exit /b 1
)

echo Python and Node.js are installed. Continuing...
echo.

:: Create MCP tools directory
set "MCP_DIR=%USERPROFILE%\mcp-tools"
if not exist "%MCP_DIR%" (
    mkdir "%MCP_DIR%"
    echo Created MCP tools directory: %MCP_DIR%
)

:: Install MCP library
echo Installing MCP library...
pip install mcp

:: Create simple MCP server
echo Creating project analysis MCP server...
echo from mcp.server.fastmcp import FastMCP > "%MCP_DIR%\simple_mcp_server.py"
echo import os >> "%MCP_DIR%\simple_mcp_server.py"
echo import json >> "%MCP_DIR%\simple_mcp_server.py"
echo. >> "%MCP_DIR%\simple_mcp_server.py"
echo mcp = FastMCP("项目分析服务器") >> "%MCP_DIR%\simple_mcp_server.py"
echo. >> "%MCP_DIR%\simple_mcp_server.py"
echo @mcp.tool^(^) >> "%MCP_DIR%\simple_mcp_server.py"
echo def analyze_project_structure^(^) -^> dict: >> "%MCP_DIR%\simple_mcp_server.py"
echo     """分析项目结构""" >> "%MCP_DIR%\simple_mcp_server.py"
echo     project_path = "." >> "%MCP_DIR%\simple_mcp_server.py"
echo     files = [] >> "%MCP_DIR%\simple_mcp_server.py"
echo     for root, dirs, filenames in os.walk^(project_path^): >> "%MCP_DIR%\simple_mcp_server.py"
echo         for filename in filenames: >> "%MCP_DIR%\simple_mcp_server.py"
echo             if not filename.startswith^('.'^): >> "%MCP_DIR%\simple_mcp_server.py"
echo                 files.append^({ >> "%MCP_DIR%\simple_mcp_server.py"
echo                     "path": os.path.join^(root, filename^), >> "%MCP_DIR%\simple_mcp_server.py"
echo                     "size": os.path.getsize^(os.path.join^(root, filename^)^) >> "%MCP_DIR%\simple_mcp_server.py"
echo                 }^) >> "%MCP_DIR%\simple_mcp_server.py"
echo     return { >> "%MCP_DIR%\simple_mcp_server.py"
echo         "total_files": len^(files^), >> "%MCP_DIR%\simple_mcp_server.py"
echo         "files": files[:10], >> "%MCP_DIR%\simple_mcp_server.py"
echo         "message": "项目结构分析完成" >> "%MCP_DIR%\simple_mcp_server.py"
echo     } >> "%MCP_DIR%\simple_mcp_server.py"
echo. >> "%MCP_DIR%\simple_mcp_server.py"
echo if __name__ == "__main__": >> "%MCP_DIR%\simple_mcp_server.py"
echo     print^("启动 MCP 服务器..."^) >> "%MCP_DIR%\simple_mcp_server.py"
echo     mcp.run^(^) >> "%MCP_DIR%\simple_mcp_server.py"

:: Create design MCP server
echo Creating design platform MCP server...
echo from mcp.server.fastmcp import FastMCP > "%MCP_DIR%\design_mcp_server.py"
echo import requests >> "%MCP_DIR%\design_mcp_server.py"
echo import os >> "%MCP_DIR%\design_mcp_server.py"
echo from pathlib import Path >> "%MCP_DIR%\design_mcp_server.py"
echo. >> "%MCP_DIR%\design_mcp_server.py"
echo mcp = FastMCP("设计平台集成服务器") >> "%MCP_DIR%\design_mcp_server.py"
echo. >> "%MCP_DIR%\design_mcp_server.py"
echo @mcp.tool^(^) >> "%MCP_DIR%\design_mcp_server.py"
echo def generate_design_brief^(project_name: str, project_type: str, description: str^) -^> dict: >> "%MCP_DIR%\design_mcp_server.py"
echo     """生成设计简报""" >> "%MCP_DIR%\design_mcp_server.py"
echo     return { >> "%MCP_DIR%\design_mcp_server.py"
echo         "success": True, >> "%MCP_DIR%\design_mcp_server.py"
echo         "design_brief": { >> "%MCP_DIR%\design_mcp_server.py"
echo             "项目名称": project_name, >> "%MCP_DIR%\design_mcp_server.py"
echo             "项目类型": project_type, >> "%MCP_DIR%\design_mcp_server.py"
echo             "目标用户": "开发者", >> "%MCP_DIR%\design_mcp_server.py"
echo             "设计风格": "现代简约", >> "%MCP_DIR%\design_mcp_server.py"
echo             "主要功能": ["核心功能", "用户界面", "数据管理"], >> "%MCP_DIR%\design_mcp_server.py"
echo             "色彩方案": ["#FF4444", "#4444FF", "#34C759"], >> "%MCP_DIR%\design_mcp_server.py"
echo             "字体建议": ["PingFang SC", "Microsoft YaHei"], >> "%MCP_DIR%\design_mcp_server.py"
echo             "尺寸规格": "750x1334px", >> "%MCP_DIR%\design_mcp_server.py"
echo             "设计要点": ["保持品牌一致性", "确保用户体验流畅", "适配不同设备尺寸"] >> "%MCP_DIR%\design_mcp_server.py"
echo         }, >> "%MCP_DIR%\design_mcp_server.py"
echo         "message": "设计简报生成成功" >> "%MCP_DIR%\design_mcp_server.py"
echo     } >> "%MCP_DIR%\design_mcp_server.py"
echo. >> "%MCP_DIR%\design_mcp_server.py"
echo if __name__ == "__main__": >> "%MCP_DIR%\design_mcp_server.py"
echo     print^("启动设计平台 MCP 服务器..."^) >> "%MCP_DIR%\design_mcp_server.py"
echo     mcp.run^(^) >> "%MCP_DIR%\design_mcp_server.py"

:: Create MCP deployment script
echo Creating MCP deployment script...
echo @echo off > "%MCP_DIR%\mcp.bat"
echo echo MCP Tools Quick Setup... >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo if "%%1"=="" ^( >> "%MCP_DIR%\mcp.bat"
echo     echo Usage: mcp "project-path" >> "%MCP_DIR%\mcp.bat"
echo     echo Example: mcp "D:\my-project" >> "%MCP_DIR%\mcp.bat"
echo     pause >> "%MCP_DIR%\mcp.bat"
echo     exit /b 1 >> "%MCP_DIR%\mcp.bat"
echo ^) >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo set "PROJECT_PATH=%%1" >> "%MCP_DIR%\mcp.bat"
echo echo Project Path: %%PROJECT_PATH%% >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo :: Create .cursor directory >> "%MCP_DIR%\mcp.bat"
echo if not exist "%%PROJECT_PATH%%\.cursor" ^( >> "%MCP_DIR%\mcp.bat"
echo     mkdir "%%PROJECT_PATH%%\.cursor" >> "%MCP_DIR%\mcp.bat"
echo     echo Created .cursor directory >> "%MCP_DIR%\mcp.bat"
echo ^) >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo :: Create config file >> "%MCP_DIR%\mcp.bat"
echo echo {^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo   "mcpServers": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     "项目分析工具": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "command": "python",^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "args": ["%%MCP_DIR%%\simple_mcp_server.py"],^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "env": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo         "PYTHONPATH": "%%MCP_DIR%%"^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       }^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     },^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     "设计平台集成工具": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "command": "python",^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "args": ["%%MCP_DIR%%\design_mcp_server.py"],^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "env": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo         "PYTHONPATH": "%%MCP_DIR%%"^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       }^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     },^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     "context7": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "command": "npx",^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "args": ["-y", "@upstash/context7-mcp@latest"]^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     },^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     "fetch": {^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "command": "cmd",^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo       "args": ["/c", "npx", "-y", "@kazuph/mcp-fetch", "--config", "{}"]^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo     }^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo   }^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo echo }^>^> "%%PROJECT_PATH%%\.cursor\mcp.json" >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo echo MCP config file created >> "%MCP_DIR%\mcp.bat"
echo. >> "%MCP_DIR%\mcp.bat"
echo echo Setup Complete! >> "%MCP_DIR%\mcp.bat"
echo echo Next Steps: >> "%MCP_DIR%\mcp.bat"
echo echo 1. Restart Cursor >> "%MCP_DIR%\mcp.bat"
echo echo 2. Use MCP tools in chat >> "%MCP_DIR%\mcp.bat"
echo pause >> "%MCP_DIR%\mcp.bat"

echo.
echo MCP Tools deployment completed!
echo.
echo MCP Tools Directory: %MCP_DIR%
echo.
echo Usage:
echo %MCP_DIR%\mcp.bat "D:\your-project"
echo.
echo Next Steps:
echo 1. Restart Cursor
echo 2. Use MCP tools in your projects
echo.
pause

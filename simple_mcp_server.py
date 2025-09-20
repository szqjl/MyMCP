#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
简单的 MCP 服务器
用于项目分析和代码检查
"""

from mcp.server.fastmcp import FastMCP
import os
import json
import sys
from pathlib import Path

# 创建 MCP 服务器实例
mcp = FastMCP("项目分析工具")

@mcp.tool()
def analyze_project_structure(project_path: str = ".") -> dict:
    """分析项目结构
    
    Args:
        project_path: 项目路径，默认为当前目录
        
    Returns:
        项目结构分析结果
    """
    try:
        project_path = Path(project_path).resolve()
        files = []
        total_size = 0
        
        # 遍历项目目录
        for root, dirs, filenames in os.walk(project_path):
            # 跳过隐藏目录和常见的不需要分析的目录
            dirs[:] = [d for d in dirs if not d.startswith('.') and d not in ['node_modules', '__pycache__', 'venv']]
            
            for filename in filenames:
                if not filename.startswith('.'):
                    file_path = os.path.join(root, filename)
                    try:
                        file_size = os.path.getsize(file_path)
                        total_size += file_size
                        files.append({
                            "path": str(Path(file_path).relative_to(project_path)),
                            "size": file_size,
                            "extension": Path(filename).suffix
                        })
                    except OSError:
                        continue
        
        # 按文件大小排序
        files.sort(key=lambda x: x['size'], reverse=True)
        
        # 统计文件类型
        extensions = {}
        for file in files:
            ext = file['extension'] or '无扩展名'
            extensions[ext] = extensions.get(ext, 0) + 1
        
        return {
            "project_path": str(project_path),
            "total_files": len(files),
            "total_size_mb": round(total_size / (1024 * 1024), 2),
            "largest_files": files[:5],  # 最大的5个文件
            "file_types": extensions,
            "success": True,
            "message": f"成功分析项目结构，共 {len(files)} 个文件"
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e),
            "message": "项目结构分析失败"
        }

@mcp.tool()
def get_file_content(filename: str, max_lines: int = 50) -> dict:
    """获取文件内容
    
    Args:
        filename: 文件名或路径
        max_lines: 最大显示行数，默认50行
        
    Returns:
        文件内容
    """
    try:
        file_path = Path(filename)
        if not file_path.exists():
            return {
                "success": False,
                "error": f"文件不存在: {filename}",
                "filename": filename
            }
        
        with open(file_path, 'r', encoding='utf-8') as f:
            lines = f.readlines()
        
        content = ''.join(lines[:max_lines])
        is_truncated = len(lines) > max_lines
        
        return {
            "filename": str(file_path),
            "content": content,
            "total_lines": len(lines),
            "displayed_lines": min(max_lines, len(lines)),
            "is_truncated": is_truncated,
            "success": True,
            "message": f"成功读取文件内容"
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e),
            "filename": filename,
            "message": "文件读取失败"
        }

@mcp.tool()
def analyze_code_quality(project_path: str = ".") -> dict:
    """分析代码质量
    
    Args:
        project_path: 项目路径
        
    Returns:
        代码质量分析结果
    """
    try:
        project_path = Path(project_path).resolve()
        code_files = []
        total_lines = 0
        total_chars = 0
        
        # 常见的代码文件扩展名
        code_extensions = {'.py', '.js', '.ts', '.jsx', '.tsx', '.java', '.cpp', '.c', '.h', '.cs', '.php', '.rb', '.go', '.rs'}
        
        for root, dirs, filenames in os.walk(project_path):
            dirs[:] = [d for d in dirs if not d.startswith('.') and d not in ['node_modules', '__pycache__', 'venv']]
            
            for filename in filenames:
                file_path = Path(root) / filename
                if file_path.suffix in code_extensions:
                    try:
                        with open(file_path, 'r', encoding='utf-8') as f:
                            lines = f.readlines()
                        
                        line_count = len(lines)
                        char_count = sum(len(line) for line in lines)
                        
                        code_files.append({
                            "path": str(file_path.relative_to(project_path)),
                            "lines": line_count,
                            "chars": char_count,
                            "extension": file_path.suffix
                        })
                        
                        total_lines += line_count
                        total_chars += char_count
                    except Exception:
                        continue
        
        # 按行数排序
        code_files.sort(key=lambda x: x['lines'], reverse=True)
        
        return {
            "project_path": str(project_path),
            "total_code_files": len(code_files),
            "total_lines": total_lines,
            "total_chars": total_chars,
            "largest_files": code_files[:5],
            "average_lines_per_file": round(total_lines / len(code_files), 2) if code_files else 0,
            "success": True,
            "message": f"成功分析代码质量，共 {len(code_files)} 个代码文件"
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e),
            "message": "代码质量分析失败"
        }

@mcp.tool()
def get_project_info(project_path: str = ".") -> dict:
    """获取项目基本信息
    
    Args:
        project_path: 项目路径
        
    Returns:
        项目基本信息
    """
    try:
        project_path = Path(project_path).resolve()
        
        # 检查常见的项目文件
        project_files = {
            "package.json": "Node.js 项目",
            "requirements.txt": "Python 项目", 
            "Cargo.toml": "Rust 项目",
            "pom.xml": "Java Maven 项目",
            "build.gradle": "Java Gradle 项目",
            "composer.json": "PHP 项目",
            "go.mod": "Go 项目",
            "app.json": "微信小程序项目",
            "project.config.json": "微信小程序项目"
        }
        
        detected_type = "未知项目类型"
        for file_name, project_type in project_files.items():
            if (project_path / file_name).exists():
                detected_type = project_type
                break
        
        # 获取目录名作为项目名
        project_name = project_path.name
        
        return {
            "project_name": project_name,
            "project_path": str(project_path),
            "project_type": detected_type,
            "success": True,
            "message": f"项目信息获取成功: {project_name}"
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e),
            "message": "项目信息获取失败"
        }

if __name__ == "__main__":
    print("🚀 启动 MCP 项目分析服务器...")
    print("📁 服务器位置:", os.getcwd())
    print("🔧 可用工具:")
    print("  - analyze_project_structure: 分析项目结构")
    print("  - get_file_content: 获取文件内容")
    print("  - analyze_code_quality: 分析代码质量")
    print("  - get_project_info: 获取项目信息")
    print("✨ 服务器已启动，等待连接...")
    
    mcp.run()

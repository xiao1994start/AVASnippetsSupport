@ECHO OFF
setlocal EnableDelayedExpansion
CD /D "%~dp0"

for %%v in ("AVASnippetsSupport*.vsix") do ( ECHO 清理旧版插件 %%v && del /F /Q "%%v" )

@REM * 标准化文件名
if not exist "%~dp0..\node" ( CD "%~dp0..\" && for /D %%i in ("*node*") do ( if /I "%%~nxi" NEQ "node_modules" ( ren "%%i" "node" ) ) && CD /D "%~dp0" )
ECHO 设置环境变量
set "PATH=%PATH:;C:\Program Files\Microsoft VS Code;=;%"
set "XPATH=%PATH%"
ECHO 设置临时系统环境变量
set "NODE_HOME=%~dp0..\node;%~dp0..\node\node_modules;"
set "PATH=%NODE_HOME%;%XPATH%;"

@REM  ECHO Node.js 版本号: && call node -v
@REM  ECHO npm 版本号: && call npm -g i npm --registry https://registry.npmmirror.com && call npm -v
@REM  ECHO 检查 软件仓库位置: && call npm root -g
@REM  @REM  * 自定义插件必备库
@REM  ECHO 正在安装 yo generate-code 库 && call npm install -g yo generator-code --registry https://registry.npmmirror.com
@REM  ECHO 正在安装 @vscode/vsce 打包库（使用Yeoman进行创建:https://code.visualstudio.com/api/get-started/your-first-extension） && call npm install -g @vscode/vsce --registry https://registry.npmmirror.com

CD /D "%~dp0"
ECHO.生成 package.json 文件 && call ECHO.|"%~dp0package.exe"
ECHO 封装插件 && call vsce package
for %%i in ("*.vsix") do (
  ECHO 更新: %%i && call code --install-extension "%%i"
  @REM  del /F /Q "..\%%i"
  @REM  copy /V /Y "%%i" "..\%%i"
)

endlocal
EXIT /B

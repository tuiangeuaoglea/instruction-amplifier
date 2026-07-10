@echo off
REM Instruction Amplifier — 安装快捷入口 (Windows)
REM 用法: cd .claude\skills\instruction-amplifier && install.bat
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%\..") do set "SKILLS_DIR=%%~fI"

for %%M in (quick standard deep) do (
    set "TARGET=!SKILLS_DIR!\instruction-amplifier-%%M"
    if not exist "!TARGET!" mkdir "!TARGET!"

    if "%%M"=="quick" set "DESC=Quick 深度 — 简单、单对象、轻量但可执行。适合小脚本、单文件修改、边界明确的任务。"
    if "%%M"=="standard" set "DESC=Standard 深度（默认）— 普通工程任务。适合涉及当前项目、多文件、需要上下文的任务。"
    if "%%M"=="deep" set "DESC=Deep 深度 — 复杂、多文件、架构、审查闭环。适合 Skill 开发、架构设计、专家任务委托书。"

    > "!TARGET!\SKILL.md" (
        echo ---
        echo name: instruction-amplifier-%%M
        echo description: !DESC!
        echo user-invocable: true
        echo disable-model-invocation: true
        echo ---
        echo.
        echo 你是 instruction-amplifier 的 %%M 模式快捷入口。用户已通过菜单选择了 %%M 深度。
        echo.
        echo 你的唯一职责：使用 Skill 工具调用 `instruction-amplifier`，args 设置为字符串 `%%M: ` 拼接用户的完整输入。
        echo.
        echo 不要自行处理用户请求。不要输出任何内容。只做路由转发。
    )
    echo ✓ 已创建 !TARGET!\SKILL.md
)

echo.
echo 安装完成！重启 Claude Code 后，输入 /instruction-amplifier 即可看到三个子模式。
endlocal

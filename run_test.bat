@echo off
REM ========================================
REM 百度性能测试执行脚本
REM ========================================

set JMETER_HOME=C:\apache-jmeter-5.6.3
set TEST_PLAN=baidu_test.jmx
set RESULT_DIR=results
set TIMESTAMP=%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set TIMESTAMP=%TIMESTAMP: =0%

REM 创建结果目录
if not exist %RESULT_DIR% mkdir %RESULT_DIR%

echo ========================================
echo 开始执行百度性能测试
echo 测试计划: %TEST_PLAN%
echo 时间戳: %TIMESTAMP%
echo ========================================

REM GUI模式运行(调试用)
REM %JMETER_HOME%\bin\jmeter.bat -t %TEST_PLAN%

REM 命令行模式运行(正式测试)
%JMETER_HOME%\bin\jmeter.bat -n -t %TEST_PLAN% -l %RESULT_DIR%\result_%TIMESTAMP%.jtl -e -o %RESULT_DIR%\report_%TIMESTAMP%

echo ========================================
echo 测试完成!
echo 结果文件: %RESULT_DIR%\result_%TIMESTAMP%.jtl
echo HTML报告: %RESULT_DIR%\report_%TIMESTAMP%
echo ========================================

pause
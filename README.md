# JMeter 百度性能测试项目

专业级JMeter性能测试脚本，包含完整功能演示。

## 文件说明

- `baidu_test.jmx` - JMeter测试计划
- `search_keywords.csv` - 搜索关键词参数化数据
- `run_test.bat` - Windows执行脚本
- `jmeter.properties.sample` - JMeter优化配置示例

## 功能特性

- setUp/tearDown线程组
- 多种逻辑控制器(事务、循环、If、While、随机、交替、吞吐量、ForEach等)
- CSV参数化、计数器、随机变量
- 正则/JSON/XPath/边界提取器
- 多种断言(响应、大小、持续时间、JSR223)
- JSR223/BeanShell前后置处理器
- 完整监听器(聚合报告、响应时间图、后端监听器等)

## 使用方法

```bash
# GUI模式
jmeter -t baidu_test.jmx

# 命令行模式(生成HTML报告)
jmeter -n -t baidu_test.jmx -l results/result.jtl -e -o results/report
```
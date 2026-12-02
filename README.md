# Red Pitaya 示波采样脉宽窗口触发系统

为示波采样链路设计数字触发逻辑，从有效样本中识别完整的正脉冲，只有脉宽落在设定窗口才输出单周期触发。支持采样使能间断、可调窗口和测量途中撤防。

## 系统源码

系统采用 [RedPitaya-FPGA](https://github.com/RedPitaya/RedPitaya-FPGA/tree/728a4f37e9c0a9b5ba1d9b7a0d44c38bbd2dc674) 的源码快照，点击下列目录或文件即可查看实现。

- [板卡采集工程](prj)
- [采样与信号处理](rtl)
- [板级设计](brd)
- [仿真](tbn)

[原工程构建与运行说明](README.upstream.md)

## 本仓库扩展

**[查看核心源码 · `pulse_width_trigger.sv`](project-extensions/fpga-triggered-scope/pulse_width_trigger.sv)**

[扩展说明、输入样例及运行步骤](project-extensions/fpga-triggered-scope/README.md)。运行其中命令前，将当前目录切换到 `project-extensions/fpga-triggered-scope`。


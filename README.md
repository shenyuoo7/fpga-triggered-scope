# Red Pitaya 示波采样脉宽窗口触发系统

为示波采样链路设计数字触发逻辑，从有效样本中识别完整的正脉冲，只有脉宽落在设定窗口才输出单周期触发。支持采样使能间断、可调窗口和测量途中撤防。

## 仿真脉宽恰好落在窗口边界时的触发

运行环境为 Icarus Verilog 和 vvp。

```sh
cd project-extensions/fpga-triggered-scope
sh run.sh
```

Icarus 仿真逐拍核对 128 个时钟。窗口设为 3 至 5 点时，3、5 点触发，2、6 点被过滤。4 位计数器的上下限都设为 15 点时，15 点触发，16 点因溢出被过滤。

## 实现与文档

- [查看核心源码 · pulse_width_trigger.sv](project-extensions/fpga-triggered-scope/pulse_width_trigger.sv)
- [板卡采集工程](prj) · [采样与信号处理](rtl) · [板级设计](brd) · [仿真](tbn)
- [接口、输入格式与示例](project-extensions/fpga-triggered-scope/IMPLEMENTATION.md)

## 开源组件与许可

Red Pitaya FPGA 提供示波采样与 FPGA 板级工程。 [Red Pitaya FPGA 固定版本](https://github.com/RedPitaya/RedPitaya-FPGA/tree/728a4f37e9c0a9b5ba1d9b7a0d44c38bbd2dc674) · [构建文档](README.upstream.md) · [许可说明](LICENSE)

# Red Pitaya 示波采样脉宽窗口触发系统

为示波采样链路设计数字触发逻辑，从有效样本中识别完整的正脉冲，只有脉宽落在设定窗口才输出单周期触发。支持采样使能间断、可调窗口和测量途中撤防。

**[查看核心源码 · `pulse_width_trigger.sv`](pulse_width_trigger.sv)**

[tb_pulse_width_trigger.sv](tb_pulse_width_trigger.sv)

## 快速运行

在本仓库根目录运行。环境要求：Icarus Verilog 和 vvp。

```sh
sh run.sh
```

## 验证范围

Icarus 仿真逐拍核对 128 个时钟。窗口设为 3 至 5 点时，3、5 点触发，2、6 点被过滤。4 位计数器的上下限都设为 15 点时，15 点触发，16 点因溢出被过滤。

[输入格式、接口说明与更多用法](IMPLEMENTATION.md)

## 接口与来源

接口或数据格式参考 RedPitaya-FPGA。[来源与对应版本](UPSTREAM.md)

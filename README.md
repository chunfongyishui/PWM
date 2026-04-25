# pwm.v PWM控制的核心代码。

重要参数说明

CLKFRQ： 输入时钟频率。

pwm_frq： 设置PWM的周期。

pwm_zkb： 设置PWM的占空比。设置为0时占空比最小输出低电平，设置为1000时占空比最大输出高电平。

pwms：PWM信号输出引脚。


# pwm_test.v 一个简单的测试项目。

在vivado环境中使用vio控制占空比进行输出。

pwm_frq 设置为50 每个周期为20ms。

如下图所示在vio中设置pwm_zkb为50。


![picture](picture/1.png)

如下图所示使用逻辑分析器抓出的波形，每个周期为20ms，高电平占比5.0%时间1ms。

![picture](picture/2.png)

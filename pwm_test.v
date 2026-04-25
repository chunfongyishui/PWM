
module top(
    input clk,
    output pwms
    );
    
    wire [15:0] pwm_zkb;
pwm#(
	.CLKFRQ(32'd40_000_000)
)pwm(
	.clk(clk),
	.rst(0),
	.pwm_frq(50),
	.pwm_zkb(pwm_zkb),
	.pwms(pwms)
);

vio_0 your_instance_name (
  .clk(clk),
  .probe_out0(pwm_zkb)
);
    
endmodule

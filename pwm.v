/*
pwm#(
	.CLKFRQ()
)pwm(
	.clk(),
	.rst(),
	.pwm_frq(),
	.pwm_zkb(),
	.pwms()
);
*/
module pwm#(
	parameter CLKFRQ = 32'd10_000_000
)(
	input clk,
	input rst,
	input [31:0] pwm_frq,
	input [15:0]pwm_zkb,
	output reg pwms
    );

	reg [31:0] frq_cnt;	always@(posedge clk)if(rst)frq_cnt <= 0;else frq_cnt <= (frq_cnt >= (CLKFRQ / pwm_frq) - 1) ? 0 : frq_cnt + 1;
	wire [31:0] zkb_f = (CLKFRQ * pwm_zkb) / (1000 * pwm_frq);
	always@(posedge clk)pwms <= zkb_f > frq_cnt;

endmodule

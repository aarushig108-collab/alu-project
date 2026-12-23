// ============================================================
// 8-bit ALU using the Carry Lookahead Adder for ADD and SUB
// ============================================================
module alu_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] op,
    output reg [7:0] result,
    output reg       carry_out,
    output           zero_flag,
    output           negative_flag
);
    wire [7:0] add_result, sub_result;
    wire       add_cout, sub_cout;

    // ADD: A + B
    carry_lookahead_adder_8bit adder_add (
        .a(a), .b(b), .cin(1'b0), .sum(add_result), .cout(add_cout)
    );

    // SUB: A + (~B) + 1
    carry_lookahead_adder_8bit adder_sub (
        .a(a), .b(~b), .cin(1'b1), .sum(sub_result), .cout(sub_cout)
    );

    always @(*) begin
        result    = 8'b0;
        carry_out = 1'b0;
        case (op)
            3'b000: begin result = add_result; carry_out = add_cout; end
            3'b001: begin result = sub_result; carry_out = sub_cout; end
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            3'b101: result = ~a;
            3'b110: begin result = a << 1; carry_out = a[7]; end
            3'b111: begin result = a >> 1; carry_out = a[0]; end
        endcase
    end

    assign zero_flag     = (result == 8'b0);
    assign negative_flag = result[7];
endmodule

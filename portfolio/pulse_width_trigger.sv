module pulse_width_trigger #(
    parameter integer WIDTH = 14
) (
    input  logic clk,
    input  logic rst_n,
    input  logic armed,
    input  logic sample_valid,
    input  logic level,
    input  logic [WIDTH-1:0] lower,
    input  logic [WIDTH-1:0] upper,
    output logic trigger
);
    logic seen_low;
    logic overflow;
    logic [WIDTH-1:0] count;

    always_ff @(posedge clk) begin
        trigger <= 1'b0;
        if (!rst_n || !armed) begin
            seen_low <= 1'b0;
            overflow <= 1'b0;
            count <= '0;
        end else if (sample_valid) begin
            if (!level) begin
                trigger <= seen_low && !overflow && lower != '0 &&
                           (count >= lower) && (count <= upper);
                seen_low <= 1'b1;
                overflow <= 1'b0;
                count <= '0;
            end else if (seen_low) begin
                if (&count)
                    overflow <= 1'b1;
                else
                    count <= count + 1'b1;
            end
        end
    end
endmodule

module tb_pulse_width_trigger;
    bit clk = 0;
    always #5 clk = ~clk;
    logic rst_n = 0, armed = 0, sample_valid = 0, level = 0;
    logic [3:0] lower = 3, upper = 5;
    wire trigger;
    int sample_index;
    int checks;
    pulse_width_trigger #(.WIDTH(4)) dut (.*);

    task tick(input bit valid, input bit high, input bit expected);
        @(negedge clk);
        sample_valid = valid;
        level = high;
        @(posedge clk);
        #1;
        if (trigger !== expected)
            $fatal(1, "tick %0d: trigger=%b expected=%b", sample_index, trigger, expected);
        sample_index++;
        checks++;
    endtask

    task pulse(input int width, input bit expected);
        repeat (width) tick(1, 1, 0);
        tick(1, 0, expected);
        tick(1, 0, 0);
    endtask

    initial begin
        tick(1, 0, 0);
        rst_n = 1;
        armed = 1;
        tick(1, 0, 0);
        pulse(2, 0);
        pulse(3, 1);
        pulse(5, 1);
        pulse(6, 0);
        pulse(27, 0); // Saturated counter must not wrap into a passing value.

        tick(1, 1, 0);
        tick(0, 0, 0);
        tick(1, 1, 0);
        tick(0, 0, 0);
        tick(1, 1, 0);
        tick(1, 0, 1);

        armed = 0;
        tick(1, 1, 0);
        armed = 1;
        repeat (5) tick(1, 1, 0); // Do not accept a partially observed pulse.
        tick(1, 0, 0);
        pulse(3, 1);

        repeat (3) tick(1, 1, 0);
        rst_n = 0;
        tick(1, 1, 0);
        rst_n = 1;
        tick(1, 0, 0);
        pulse(3, 1);

        lower = 0;
        upper = 5;
        pulse(3, 0);
        lower = 5;
        upper = 3;
        pulse(3, 0);
        lower = 15;
        upper = 15;
        pulse(15, 1);
        pulse(16, 0);
        $display("PASS: %0d clock checks for pulse-width trigger", checks);
        $finish;
    end
endmodule

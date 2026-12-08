module specify7;

    reg clk  = 1'b0;

    sub i_sub(
        .clk  (clk)
    );

    assign #5 clk = ~clk;

    initial
    begin
        #30;
        $finish;
    end

endmodule

module sub(
    input clk
);

  specify
    // Check fires (period limit):
    //      actual period: 10
    //      limit:         11
    // Should fail at time 15 and 25
    $period(posedge clk, 11);

    // Check does not fire when first edge
    // is at time lower than the limit
    $period(posedge clk, 6);

  endspecify

endmodule

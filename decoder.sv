module coin_decoder (
    input logic [1:0] coin, //two bit input
    output logic [4:0] value
);



    always_comb begin
        value = 5'd0; 
        case (coin)
            2'b00 : value = 7'd0;  // No coin
            2'b01 : value = 7'd5;  // Nickel
            2'b10 : value = 7'd10; // Dime
            2'b11 : value = 7'd25;  // Quarter

        endcase
    end

endmodule


// No clock needed for this
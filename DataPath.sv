module datapath (
    input  logic       clk,
    input  logic       rst,
    input  logic [6:0] value, 
    input  logic       load,
    input  logic       clear,

    output logic       enough, //output to controller to let it know if we have enough money
    output logic [6:0] change // 7 bits highest number Ill have is 70  
    
);

    logic [6:0] total_value; 
    logic [6:0] next_total; 


    always_comb begin
        next_total = total_value; //default value for next_total is the current total_value

        if (clear) begin
            next_total = 7'd0; //if clear is high, reset next_total to 0
        end else if (load) begin
            next_total = total_value + value; //if load is high given rule by the controller, then it will ad the value given by the decoder
        end 

    end

    always_ff @(posedge clk) begin
       if (rst || clear) begin
            total_value <= 7'd0; //if reset or clear is high, reset total_value to 0
        end 
        else if (load) begin
            total_value <= next_total; //otherwise, update total_value to next_total
        end
    end
    //Now I need the part for enough
    assign enough = (total_value >= 7'd50) ? 1'b1 : 1'b0; //if total_value is greater than or equal to 50 cents, set enough to 1, will always check
    assign change = enough ? (total_value - 7'd50) : 7'd0;
    //


endmodule

module controller (
    input logic clk,
    input logic rst,
    input logic enough,//takes from datapath to let it know if we have enough money

    output logic load, //tells data path to add incoming coins (on clock)
    output logic clear, //send back to datapath to clear the total value
    output logic dispense

);

    typedef enum logic [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        DISPENSE = 2'b10
    } state_t;


    state_t state, next_state;  //Variables made to hold the current state and the next state of the controller

    

    always_ff @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always_comb begin
        next_state = state;
        load = 1'b0;
        clear = 1'b0;
        dispense = 1'b0;

        case (state)
            IDLE: next_state = LOAD; //always go to load state, will always be in load state until enough is high
            LOAD: begin //
                load = 1'b1;
                if (enough)
                    next_state = DISPENSE;
            end
            DISPENSE: begin
                clear = 1'b1;
                dispense = 1'b1;
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end



endmodule

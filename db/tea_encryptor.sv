module tea_encryptor (
    input  logic        clk,
    input  logic        reset_n,
    input  logic [31:0] key_part,
    input  logic [31:0] data_part,
    input  logic        key_valid,
    input  logic        data_valid,
    output logic [31:0] cipher_part,
    output logic        cipher_ready,
    output logic        key_ack,      // acknowledgment for key part received
    output logic        data_ack,     // acknowledgment for data part received
    output logic        key_complete  // indicates full key is loaded
);
    typedef enum {
        IDLE, LOAD_KEY, LOAD_DATA, ENCRYPT, OUTPUT_V0, OUTPUT_V1, DONE
    } state_t;

    state_t current_state, next_state;
    logic [1:0] key_counter, data_counter;
    logic [31:0] key_reg [4];
    logic [31:0] v0, v1;
    logic [31:0] sum;
    logic [5:0] round_counter;
    logic key_loading_done;    // Internal flag for key loading completion for the transition from key loading to data loading
    logic [31:0] temp_v0, temp_v1, temp_sum; // Temporary registers for variables to ensure correct TEA round update 

    // State transitions
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            current_state <= IDLE;
            key_counter <= 0;
            data_counter <= 0;
            sum <= 0;
            round_counter <= 0;
            cipher_ready <= 0;
            key_ack <= 0; //Reset also clears key_complete, key_ack, data_ack, key_loading_done
            data_ack <= 0;
            key_complete <= 0;
            key_loading_done <= 0;
        end else begin
            current_state <= next_state;
            
            // Reset acknowledgments by default
            key_ack <= 0;
            data_ack <= 0;

            case (current_state)
                LOAD_KEY: begin
                    if (key_valid) begin
                        key_reg[key_counter] <= key_part;
                        key_ack <= 1;  // Acknowledge receiving key part
                        
                        if (key_counter == 2'd3) begin
                            key_counter <= 0;
                            key_loading_done <= 1;
                            key_complete <= 1;
                        end else begin
                            key_counter <= key_counter + 1;
                        end
                    end
                end

                LOAD_DATA: begin
                    if (data_valid) begin
                        if (data_counter == 0) begin
                            v0 <= data_part;
                        end else begin
                            v1 <= data_part;
                        end
                        data_ack <= 1;  // Acknowledge receiving data part
                        data_counter <= data_counter + 1;
                    end
                end

                ENCRYPT: begin
    data_counter <= 2'b00;
    key_complete <= 0;  // Reset for next encryption

   
    temp_sum = sum + 32'h9E3779B9;

    temp_v0 = v0 + (((v1 << 4) + key_reg[0]) ^ (v1 + temp_sum) ^ ((v1 >> 5) + key_reg[1]));
    temp_v1 = v1 + (((temp_v0 << 4) + key_reg[2]) ^ (temp_v0 + temp_sum) ^ ((temp_v0 >> 5) + key_reg[3]));

    // Assign updated values to registers
    sum <= temp_sum;
    v0 <= temp_v0;
    v1 <= temp_v1;

    round_counter <= round_counter + 6'd1;
end


                OUTPUT_V0: begin
                    cipher_ready <= 1;
                    cipher_part <= v0;
                end

                OUTPUT_V1: begin
                    cipher_ready <= 1;
                    cipher_part <= v1;
                end

                DONE: begin
                    cipher_ready <= 0;
                end

                default: begin
                    cipher_ready <= 0;
                end
            endcase
        end
    end

    // state machine logic
    always_comb begin
        next_state = current_state;
        
        case (current_state)
            IDLE: begin
                if (key_valid && !key_loading_done)
                    next_state = LOAD_KEY;
                else if (data_valid && key_loading_done)
                    next_state = LOAD_DATA;
            end

            LOAD_KEY: begin
                if (key_loading_done)
                    next_state = IDLE;
            end

            LOAD_DATA: begin
                if (data_counter == 2'd2)
                    next_state = ENCRYPT;
            end

            ENCRYPT: begin
                if (round_counter == 31)
                    next_state = OUTPUT_V0;
            end

            OUTPUT_V0: next_state = OUTPUT_V1;
            OUTPUT_V1: next_state = DONE;
            DONE: next_state = IDLE;
        endcase
    end

endmodule
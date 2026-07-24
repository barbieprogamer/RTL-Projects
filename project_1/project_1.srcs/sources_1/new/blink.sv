typedef enum logic [2:0] {
    OFF, INC, HOLD, DEC
} state_t;

state_t state;

module pulse #(
    parameter [3:0] starting_stage,
    parameter [15:0] starting_brightness
)(
    input  logic clk,
    output logic led
);

    logic [3:0] stage = starting_stage; 
    state_t state;
    
    localparam int STAGE_TRANS_COUNTER_WIDTH = 24;
    logic [(STAGE_TRANS_COUNTER_WIDTH - 1):0] stage_trans_counter = 0;
    logic [15:0] pwm_counter = 0;
    logic [15:0] brightness = starting_brightness;
    
    always_comb begin
        case (stage)
            4'd0: state = HOLD; 
            4'd1: state = HOLD; 
            4'd2: state = HOLD; 
            4'd3: state = DEC; 
            4'd4: state = OFF; 
            4'd5: state = OFF; 
            4'd6: state = OFF; 
            4'd7: state = OFF; 
            4'd8: state = OFF; 
            4'd9: state = INC; 
            4'd10: state = HOLD; 
            4'd11: state = HOLD; 
            default: state = HOLD;
        endcase
    end
    
    always_ff @(posedge clk) begin
        stage_trans_counter <= stage_trans_counter + 1;  
        pwm_counter <= pwm_counter + 1; 
        
        if(stage_trans_counter == {STAGE_TRANS_COUNTER_WIDTH{1'b1}})begin
            if(stage == 11)
                stage <= 4'd0;        
            else
                stage <= stage + 1;
        end            
    
    
    end
    
    always_comb begin
        case (state)
            HOLD: led = 1;
            OFF: led = 0;
            INC, DEC: led = (pwm_counter < brightness) ? 1 : 0;
            default: led = 0;
        endcase            
    end
        
    always_ff @(posedge clk)begin
        if (pwm_counter == '1) begin
            case (state)
            INC: brightness <= brightness + (1 << (32 - STAGE_TRANS_COUNTER_WIDTH));                     
            DEC: brightness <= brightness - (1 << (32 - STAGE_TRANS_COUNTER_WIDTH));
            default: brightness <= brightness;         
            endcase
        end
    end
endmodule
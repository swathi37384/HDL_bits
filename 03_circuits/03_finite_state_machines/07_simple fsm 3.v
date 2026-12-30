module top_module(
    input clk,
    input in,
    input areset,
    output out); //

    parameter A=2'd0,B=2'd1,C=2'd2,D=2'd3;
    reg [1:0] present,next;
    // State transition logic
    always@(*)begin
        case(present)
            A:begin
                if(in)
                    next=B;
                else
                    next=A;
            end
            B:begin
                if(in)
                    next=B;
                else
                    next=C;
            end
            C:begin
                if(in)
                    next=D;
                else
                    next=A;
            end
            D:begin
                if(in)
                    next=B;
                else
                    next=C;
            end
            default :next=A;
        endcase
    end
        
    // State flip-flops with asynchronous reset
    always@(posedge clk or posedge areset)begin
        if(areset)
            present<=A;
        else
            present<=next;
    end
            
    // Output logic
    assign out =(present==D);

endmodule

module snake_game (
    input        clk,
    input        reset,

    input        up,
    input        down,
    input        left,
    input        right,

    output reg [3:0] snake_x,
    output reg [3:0] snake_y,

    output reg [3:0] food_x,
    output reg [3:0] food_y,

    output reg [7:0] score,
    output reg       game_over
);

reg [1:0] direction;

// Direction encoding
parameter UP    = 2'b00;
parameter DOWN  = 2'b01;
parameter LEFT  = 2'b10;
parameter RIGHT = 2'b11;

always @(posedge clk or posedge reset) begin

    if (reset) begin

        snake_x  <= 4'd4;
        snake_y  <= 4'd4;

        food_x   <= 4'd6;
        food_y   <= 4'd4;

        score    <= 8'd0;
        game_over <= 1'b0;

        direction <= RIGHT;

    end

    else if (!game_over) begin

        // Direction control
        if (up)
            direction <= UP;

        else if (down)
            direction <= DOWN;

        else if (left)
            direction <= LEFT;

        else if (right)
            direction <= RIGHT;

        // Snake movement
        case (direction)

            UP: begin
                if (snake_y == 0)
                    game_over <= 1'b1;
                else
                    snake_y <= snake_y - 1'b1;
            end

            DOWN: begin
                if (snake_y == 15)
                    game_over <= 1'b1;
                else
                    snake_y <= snake_y + 1'b1;
            end

            LEFT: begin
                if (snake_x == 0)
                    game_over <= 1'b1;
                else
                    snake_x <= snake_x - 1'b1;
            end

            RIGHT: begin
                if (snake_x == 15)
                    game_over <= 1'b1;
                else
                    snake_x <= snake_x + 1'b1;
            end

        endcase

        // Food collision
        if ((snake_x == food_x) && (snake_y == food_y)) begin

            score <= score + 1'b1;

            // Generate new food position
            food_x <= food_x + 4'd3;
            food_y <= food_y + 4'd2;

        end

    end

end

endmodule
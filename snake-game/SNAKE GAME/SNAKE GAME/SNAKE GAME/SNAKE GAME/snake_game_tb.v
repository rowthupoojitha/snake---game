`timescale 1ns/1ps

module snake_game_tb;

reg clk;
reg reset;

reg up;
reg down;
reg left;
reg right;

wire [3:0] snake_x;
wire [3:0] snake_y;

wire [3:0] food_x;
wire [3:0] food_y;

wire [7:0] score;
wire game_over;

snake_game uut (
    .clk(clk),
    .reset(reset),

    .up(up),
    .down(down),
    .left(left),
    .right(right),

    .snake_x(snake_x),
    .snake_y(snake_y),

    .food_x(food_x),
    .food_y(food_y),

    .score(score),
    .game_over(game_over)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $display("---------------------------------------------");
    $display("          VERILOG SNAKE GAME");
    $display("---------------------------------------------");
    $display("Time | Snake X | Snake Y | Food X | Food Y | Score | Game Over");
    $display("---------------------------------------------");

    // Reset
    reset = 1;
    up = 0;
    down = 0;
    left = 0;
    right = 0;

    #10;

    reset = 0;

    // Move right
    right = 1;
    #10;
    right = 0;

    $display("%4t |    %d    |    %d    |   %d    |   %d    |   %d   |     %b",
             $time, snake_x, snake_y, food_x, food_y, score, game_over);

    #10;

    $display("%4t |    %d    |    %d    |   %d    |   %d    |   %d   |     %b",
             $time, snake_x, snake_y, food_x, food_y, score, game_over);

    // Move down
    down = 1;
    #10;
    down = 0;

    $display("%4t |    %d    |    %d    |   %d    |   %d    |   %d   |     %b",
             $time, snake_x, snake_y, food_x, food_y, score, game_over);

    #10;

    $display("%4t |    %d    |    %d    |   %d    |   %d    |   %d   |     %b",
             $time, snake_x, snake_y, food_x, food_y, score, game_over);

    // Move left
    left = 1;
    #10;
    left = 0;

    $display("%4t |    %d    |    %d    |   %d    |   %d    |   %d   |     %b",
             $time, snake_x, snake_y, food_x, food_y, score, game_over);

    $display("---------------------------------------------");
    $display("Simulation Completed Successfully.");
    $display("---------------------------------------------");

    $finish;

end

endmodule

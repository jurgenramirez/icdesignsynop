module register_bank_tb;
    logic clk, rst, wr_en;
    logic [7:0] in;
    logic [7:0] out;

    // 2. Instancias TU módulo (conexión por nombre, como la diapositiva #3)
    register_bank #(.WIDTH(8)) dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .in(in),
        .out(out)
    );

    // 3. Generas el reloj: cambia cada 5 unidades de tiempo
    always #5 clk = ~clk;

    // 4. Aplicas estímulos y observas
    initial begin
        $dumpfile("dump.vcd");   // para ver las ondas después
        $dumpvars;
        $monitor("t=%0t | rst=%b wr_en=%b in=%h | out=%h", $time, rst, wr_en, in, out);


        clk = 0; rst = 1; wr_en = 0; in = 8'h00;  // arrancamos en reset
        #10 rst = 0;                                // soltamos el reset

        #10 in = 8'hAB; wr_en = 1;   // metemos un dato con enable activo
        #10 wr_en = 0;               // apagamos enable
        #10 in = 8'h55;              // cambiamos in... pero out NO debe cambiar
        #10 rst = 1;                 // reset otra vez -> out debe volver a 0
        #10 rst = 0;

        #10 $display("Test terminado. out = %h", out);
        $finish;
    end
endmodule
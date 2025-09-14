module tea_encryptor_tb();
  // Signals to connect to the TEA module
  logic clk = 0;           // Clock (starts at 0)
  logic reset_n;           // Active-low reset
  logic [31:0] key_part;   // 32-bit key segment input
  logic [31:0] data_part;  // 32-bit plaintext segment input
  logic key_valid;         // Valid signal for key
  logic data_valid;        // Valid signal for plaintext
  logic [31:0] cipher_part; // 32-bit ciphertext output
  logic cipher_ready;      // Valid signal for ciphertext
  logic key_ack;
  logic data_ack;
  logic key_complete;

  // Test vector variables
  logic [31:0] tv_v0, tv_v1;     // Plaintext from test vector file
  logic [31:0] tv_k0, tv_k1, tv_k2, tv_k3; // Key from test vector file 
  logic [31:0] tv_expected_v0, tv_expected_v1; // Expected ciphertext from the test vector file
  integer test_count = 0;        // Total test cases done
  integer error_count = 0;       // Failed test cases 
  integer file;                  // File handle (declared before use)
  int scan_result;               // Declared outside the loop


  // Instantiate the TEA module
  tea_encryptor dut (
    .clk(clk),
    .reset_n(reset_n),
    .key_part(key_part),
    .data_part(data_part),
    .key_valid(key_valid),
    .data_valid(data_valid),
    .cipher_part(cipher_part),
    .cipher_ready(cipher_ready),
    .key_ack(key_ack),
    .data_ack(data_ack),
    .key_complete(key_complete)
  ) ;

  // Clock generator (10ns period)
  always #5 clk = ~clk;

  // Add debug monitoring for sum, v0, and v1 during encryption
  always @(posedge clk) begin
    if (dut.current_state == dut.ENCRYPT) begin
      $display("Round %0d: sum=%h v0=%h v1=%h",
              dut.round_counter, dut.sum, dut.v0, dut.v1);
    end
  end

  // Testbench initial block
  initial begin
    // Initialize signals
    reset_n = 0;
    key_valid = 0;
    data_valid = 0;
    key_part = 0;
    data_part = 0;

    // Reset the module
    #20 reset_n = 1;

    // Open test vector file
    $display("[INFO] Loading test vectors...");
    file = $fopen("tv/tea_test_vectors.txt", "r");
    if (!file) begin
      $display("Error opening test vector file!");
      $finish;
    end

    // Read test vectors
    while (!$feof(file)) begin
      // Read one test case (format: v0 v1 k0 k1 k2 k3 expected_v0 expected_v1)
      scan_result = $fscanf(file, "%h %h %h %h %h %h %h %h",
                             tv_v0, tv_v1, tv_k0, tv_k1, tv_k2, tv_k3, tv_expected_v0, tv_expected_v1);

      if (scan_result != 8) break; // End of file or invalid line

      test_count++;
      $display("\n[TEST %0d] Plaintext: %h %h | Key: %h %h %h %h",
              test_count, tv_v0, tv_v1, tv_k0, tv_k1, tv_k2, tv_k3);

      // Load Key (4 parts)
      key_valid = 1;
      key_part = tv_k0;
      wait(key_ack);           // Wait for acknowledgment
      @(posedge clk);
      
      key_part = tv_k1;
      wait(key_ack);
      @(posedge clk);
      
      key_part = tv_k2;
      wait(key_ack);
      @(posedge clk);
      
      key_part = tv_k3;
      wait(key_ack);
      @(posedge clk);
      
      wait(key_complete);      // Wait for full key loading completion
      key_valid = 0;

      // Load Plaintext (2 parts)
      data_valid = 1;
      data_part = tv_v0;
      wait(data_ack);          // Wait for acknowledgment
      @(posedge clk);
      
      data_part = tv_v1;
      wait(data_ack);
      @(posedge clk);
      data_valid = 0;
      #10; // Wait for data to be processed

      // Wait for encryption to finish and check results
      wait (cipher_ready);
      @(posedge clk); // Wait for first output (v0)
      if (cipher_part !== tv_expected_v0) begin
        $display("[ERROR] v0 mismatch! Got: %h | Expected: %h",
                cipher_part, tv_expected_v0);
        $display("Final sum: %h", dut.sum);
        $display("Final round_counter: %d", dut.round_counter);
        error_count++;
      end

      @(posedge clk); // Wait for second output (v1)
      if (cipher_part !== tv_expected_v1) begin
        $display("[ERROR] v1 mismatch! Got: %h | Expected: %h",
                cipher_part, tv_expected_v1);
        error_count++;
      end
    end

    // Close file and stop
    $fclose(file);
    $display("\n[SUMMARY] Tests: %0d | Errors: %0d", test_count, error_count);
    $stop;
  end
endmodule
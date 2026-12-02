integer checks = 0, errors = 0;
string last_check = "none", variant_id;
reg [63:0] case_id;
integer deadline_ns;

task automatic check(input bit passed, input string name, input string detail);
    checks++;
    last_check = name;
    if (!passed) begin
        errors++;
        // Preserve the first failing samples and the full failure count.
        if (errors <= 80)
            $display("CHECK_FAIL %s t_ns=%0.3f %s", name, $realtime, detail);
    end
endtask

task automatic end_result;
    $display("RESULT %0s %s checks=%0d errors=%0d last=%s",
             case_id, variant_id, checks, errors, last_check);
    if (errors != 0) $fatal(1, "functional mismatch");
    $finish;
endtask

task automatic read_identity;
    if (!$value$plusargs("case=%s", case_id) ||
        !$value$plusargs("variant=%s", variant_id) ||
        !$value$plusargs("deadline=%d", deadline_ns) || deadline_ns <= 0)
        $fatal(1, "missing or invalid test identity/deadline");
endtask

task automatic deadline;
    #(deadline_ns);
    $display("SIM_TIMEOUT %0s %s checks=%0d errors=%0d last=%s t_ns=%0.3f",
             case_id, variant_id, checks, errors, last_check, $realtime);
    $fatal(1, "simulation deadline");
endtask

// Wasm export surface for the browser demo. This file should stay thin and
// delegate real guest behavior to BrowserRuntime and the shared Runner.

///|
let browser_runtime : Ref[BrowserRuntime] = {
  val: BrowserRuntime::new_smoke(),
}

///|
#export_name("browser_init")
pub fn browser_init() -> Unit {
  // Reset to the tiny smoke guest. Linux artifacts are loaded explicitly so the
  // browser can recover from a bad artifact set without reconstructing JS state.
  browser_runtime.val = BrowserRuntime::new_smoke()
}

///|
#export_name("browser_step")
pub fn browser_step() -> Unit {
  browser_runtime.val.step_when_paused()
}

///|
#export_name("browser_run_tick")
pub fn browser_run_tick() -> Unit {
  browser_runtime.val.run_tick()
}

///|
#export_name("browser_run_for")
pub fn browser_run_for(step_budget : Int32) -> Unit {
  browser_runtime.val.run_for(step_budget)
}

///|
#export_name("browser_toggle_run")
pub fn browser_toggle_run() -> Unit {
  browser_runtime.val.toggle_run()
}

///|
#export_name("browser_reset")
pub fn browser_reset() -> Unit {
  browser_init()
}

///|
#cfg(target="wasm-gc")
#export_name("browser_send_input")
pub fn browser_send_input(text : String) -> Unit {
  browser_runtime.val.send_input(text)
}

///|
#export_name("browser_send_input_byte")
pub fn browser_send_input_byte(value : Int32) -> Unit {
  browser_runtime.val.send_input_byte(value)
}

///|
#export_name("browser_flush_input")
pub fn browser_flush_input() -> Unit {
  browser_runtime.val.flush_input_when_paused()
}

///|
#export_name("browser_begin_artifact")
pub fn browser_begin_artifact(kind : Int32) -> Unit {
  browser_runtime.val.begin_artifact(kind)
}

///|
#export_name("browser_push_artifact_byte")
pub fn browser_push_artifact_byte(value : Int32) -> Unit {
  browser_runtime.val.push_artifact_byte(value)
}

///|
#export_name("browser_push_artifact_words4")
pub fn browser_push_artifact_words4(
  word0 : Int32,
  word1 : Int32,
  word2 : Int32,
  word3 : Int32,
  count : Int32,
) -> Unit {
  browser_runtime.val.push_artifact_words4(word0, word1, word2, word3, count)
}

///|
#export_name("browser_finish_artifact")
pub fn browser_finish_artifact() -> Bool {
  browser_runtime.val.finish_artifact()
}

///|
#export_name("browser_load_linux_from_artifacts")
pub fn browser_load_linux_from_artifacts() -> Bool {
  browser_runtime.val.try_load_linux_from_artifacts()
}

///|
#export_name("browser_artifact_loaded_mask")
pub fn browser_artifact_loaded_mask() -> Int32 {
  browser_runtime.val.artifact_loaded_mask()
}

///|
#export_name("browser_artifact_size")
pub fn browser_artifact_size(kind : Int32) -> Int32 {
  browser_runtime.val.artifact_size(kind)
}

///|
#export_name("browser_guest_kind")
pub fn browser_guest_kind() -> Int32 {
  browser_runtime.val.guest()
}

///|
#export_name("browser_total_steps")
pub fn browser_total_steps() -> UInt64 {
  browser_runtime.val.steps()
}

///|
#export_name("browser_decode_cache_hits")
pub fn browser_decode_cache_hits() -> UInt64 {
  browser_runtime.val.decode_cache_hits()
}

///|
#export_name("browser_decode_cache_misses")
pub fn browser_decode_cache_misses() -> UInt64 {
  browser_runtime.val.decode_cache_misses()
}

///|
#export_name("browser_translate_cache_hits")
pub fn browser_translate_cache_hits() -> UInt64 {
  browser_runtime.val.translate_cache_hits()
}

///|
#export_name("browser_translate_cache_misses")
pub fn browser_translate_cache_misses() -> UInt64 {
  browser_runtime.val.translate_cache_misses()
}

///|
#export_name("browser_console_length")
pub fn browser_console_length() -> Int32 {
  browser_runtime.val.console_length()
}

///|
#export_name("browser_console_code_at")
pub fn browser_console_code_at(index : Int32) -> Int32 {
  browser_runtime.val.console_code_at(index)
}

///|
#export_name("browser_pc")
pub fn browser_pc() -> UInt64 {
  browser_runtime.val.pc()
}

///|
#export_name("browser_privilege")
pub fn browser_privilege() -> Int32 {
  browser_runtime.val.privilege()
}

///|
#export_name("browser_reg")
pub fn browser_reg(index : Int32) -> UInt64 {
  browser_runtime.val.reg(index)
}

///|
#export_name("browser_is_running")
pub fn browser_is_running() -> Bool {
  browser_runtime.val.is_running()
}

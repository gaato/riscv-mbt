# Task 0071 — MoonBit 1.0 RC2

Status: done

## Scope

Pin compiler, core and runner together at `1.0.0-rc2+ca74ebe6d`. Keep the
emulator as a library and the browser entry point as a foreign library.
The entry functions use `#export_name`. Only Wasm GC takes a JS string for
`browser_send_input`, so the function and its private helper share that guard.
The GDB milestone and task 0067 are unchanged.

## Validation

- Native check with warnings denied, formatting, native interfaces and release
  builds of main, c_sample, alpine_probe and official_survey passed.
- Native ran 616 tests with no failures, including the official ELF fixtures.
  With OpenSBI 1.6 and Debian's RISC-V Linux 6.12.117 image supplied locally,
  the firmware, S-mode handoff, single-hart and SMP smoke tests all ran.
  Those boot inputs are optional and are not bundled with the project.
- The first hosted run with fresh sources detected a missing RV64GC row.
  [riscv-tests #677](https://github.com/riscv-software-src/riscv-tests/pull/677)
  added `fence` for both XLENs after the local fixture cache was built.
  Both rows now run alongside `fence_i`. At upstream `61d7d486`, the
  Tumbleweed GCC 16 build produced 152 binaries. All 146 gating rows passed,
  including the 133 applicable RV64GC rows. Six remain survey-only.
- The native driver reports two panic tests as unsupported. CI also runs
  `moon test riscv_bus_test.mbt --target wasm` to cover both out-of-bounds
  reads. All eight bus tests passed on Wasm.
- Browser checks and `scripts/build-browser-demo.sh` passed. The built export
  names match the previous pin on both targets (27 on Wasm, 28 on Wasm GC).
  The browser package is checked separately because the root's native test
  helpers use filesystem APIs unavailable on Wasm GC.
- Chromium 157 echoed both the prefilled input and a line sent from the
  keyboard on each target. Step advanced the counter from 4,096 to 4,097
  and Reset returned it to zero. With temporary manifests pointing at the
  local OpenSBI, single-hart DTB and Debian kernel, both targets reached the
  ttyS0 boot marker. This check used no initramfs and stopped before userspace.

# ri-347 · A hardware Enter in a live controller's field, or with Next (OneNative remaining-issues 347)

- `source/`: a small coordinator app written for this run. **Enter** (a live controller) has a Before button, two outlet fields whose `editingDidEndOnExit` target disables the field (Stop) or pushes **Detail** (Go), a secure field whose return key is Next (PIN, shown without its placeholder: ticket 349), an After button, a search bar whose return key is Next (Find) and a Last button. The label counts the presses: `B S A L`.
- `android-before/`: OneNative master (e8ad850) output, untouched. `android-after/`: OneNative branch `remaining-issues-347-hardware-enter-outlet-next` output, untouched.
- `.github/workflows/ri347-android-run.yml` builds both and runs `tools/ri347-android-run.sh` on an API 34 emulator: Enter as `keyevent 66`, `--longpress 66` and `160` in each field; the RESULT lines are in the log.

Run 53117069626: before, the live fields ignored Enter and PIN / Find pressed the next button; after, each acts once and nothing is pressed.

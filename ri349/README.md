# ri-349 · A storyboard text field without code (OneNative remaining-issues 349)

- `source/`: one storyboard screen written for this run, with no code behind it: five text fields with a placeholder (plain, secure, one whose return key is Next, one in a 24 pt font with `$` and quotes in its placeholder, and one 40 points high).
- `android-before/`: OneNative master (0d64be8) output, untouched. `android-after/`: OneNative branch `remaining-issues-349-plain-text-field` output, untouched.
- `.github/workflows/ri349-android-run.yml` builds both and runs `tools/ri349-android-run.sh` on an API 34 emulator: what the screen shows, then `ab`, Enter, `cd` typed into each field. The SHOWN, KEYBOARD and RESULT lines and a picture (base64) are in the log.

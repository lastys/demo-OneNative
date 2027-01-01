# ri-87 · View model logic vectors (OneNative remaining-issues 87)

Two small view models, each in its own folder:

- `counter/`: an `ObservableObject` with `@Published` state, an init with a default, and four actions (`increment()`, `add(title:)`, `toggle(index:)`, `reset()`).
- `tally/`: an `@Observable` class on the main actor, with an action that gives a value back (`initials()`, still a stub in the Kotlin, so not called).

In each: `original/` is the Swift app OneNative converted, `converted/` the Kotlin view model it wrote, `main.swift` and `sources/` the Swift harness
`OneNative logic` wrote, and `expected.txt` what the converted Kotlin printed on the JVM (with OneNative's stand-ins for androidx and kotlinx).

The workflow `ri87-logic.yml` compiles each harness with swiftc on macOS (Combine) and on Linux (the harness's stand-ins for `ObservableObject` and
`@Published`), runs it, and lists every value Swift and Kotlin print differently. No phone is needed.

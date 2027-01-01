# ri-89 · Requests made the same way (OneNative remaining-issues 89)

One small app, `posts/`, whose code makes and sends requests:

- `Endpoint`, an enum whose cases each make a URL with `URLComponents` (a path, a query item of a number or of text).
- `CommentsClient`, a class whose `commentsRequest(postID:sort:)` builds a `URLRequest` with a header, and whose `deleteComment(id:)` and
  static `health()` send one with a `URLSession`.
- `PostsAPI`, a struct that sends a GET with a bearer token (`posts(page:)`), a GET of a URL made from text (`search(query:)`), and a POST of a
  JSON body (`create(title:body:)`).
- `avatarURL(user:size:)`, a top-level function that makes a URL from text.

`original/` is the Swift app, `swift/` what `OneNative logic` compiles on the Swift side (the app's files that need no Apple SDK, OneNative's
stand-in for URLSession, and the harness `main.swift`), `kotlin/RequestsMain.kt` the Kotlin harness, and `expected.txt` what each call printed
in Kotlin on the JVM, against the converted app and OneNative's stand-in for OkHttp and Android's `Uri`.

Each function is called with the same inputs on both sides (text: empty, a URL, spaces, accented letters, emoji, and the characters a URL
reserves). The stand-ins send nothing: each request is recorded and answered with status 200 and `{}`. The workflow `ri89-requests.yml`
compiles the Swift with swiftc on macOS and Linux, runs every call, and lists each value the two sides printed differently. No phone is needed.

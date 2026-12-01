# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **11**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** PeopleActivity -> WindowGroup(id: "people") — The secondary Activity `PeopleActivity` was declared as the App scene `WindowGroup(id: "people")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** FeedActivity -> WindowGroup(id: "feed") — The secondary Activity `FeedActivity` was declared as the App scene `WindowGroup(id: "feed")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** TagsActivity -> WindowGroup(id: "tags") — The secondary Activity `TagsActivity` was declared as the App scene `WindowGroup(id: "tags")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## Lists  _(from `app\src\main\java\com\example\ri18\Lists.kt`)_

Generated: `Lists.swift`

- **[Medium]** Person: data class → struct — `Person` (from app\src\main\java\com\example\ri18\Lists.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Chat: data class → struct — `Chat` (from app\src\main\java\com\example\ri18\Lists.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Tag: data class → struct — `Tag` (from app\src\main\java\com\example\ri18\Lists.kt) was declared as a Swift struct with its stored properties.

## ActivityFeed  _(from `app\src\main\res\layout\activity_feed.xml`)_

Generated: `ActivityFeedView.swift`

- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** ChatListView view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — Lifecycle callback onCreate is not translated (it has no SwiftUI counterpart here)

## ActivityPeople  _(from `app\src\main\res\layout\activity_people.xml`)_

Generated: `ActivityPeopleView.swift`

- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** PersonListView view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — Lifecycle callback onCreate is not translated (it has no SwiftUI counterpart here)

## ActivityTags  _(from `app\src\main\res\layout\activity_tags.xml`)_

Generated: `ActivityTagsView.swift`

- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** TagListView view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — Lifecycle callback onCreate is not translated (it has no SwiftUI counterpart here)

## ItemSection  _(from `app\src\main\res\layout\item_section.xml`)_

Generated: `ItemSectionView.swift`

- **[Low]** .font modifier — `.system(size: 22)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** .bold modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## ItemMessage  _(from `app\src\main\res\layout\item_message.xml`)_

Generated: `ItemMessageView.swift`

- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## ChatListView  _(from `app\src\main\res\layout\item_section.xml`)_

Generated: `ChatListView.swift`

- **[Medium]** ChatAdapter -> ChatListView — RecyclerView adapter translated to a List (or LazyVGrid for GridLayoutManager) of the item layout's row view. The items array is empty until data wiring is translated (ticket 15); DiffUtil is not needed because SwiftUI diffs the list itself. Paging 3 stays a non-goal.

## ItemPerson  _(from `app\src\main\res\layout\item_person.xml`)_

Generated: `ItemPersonView.swift`

- **[Low]** .font modifier — `.system(size: 20)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## PersonListView  _(from `app\src\main\res\layout\item_person.xml`)_

Generated: `PersonListView.swift`

- **[Medium]** PersonAdapter -> PersonListView — RecyclerView adapter translated to a List (or LazyVGrid for GridLayoutManager) of the item layout's row view. The items array is empty until data wiring is translated (ticket 15); DiffUtil is not needed because SwiftUI diffs the list itself. Paging 3 stays a non-goal.

## ItemTag  _(from `app\src\main\res\layout\item_tag.xml`)_

Generated: `ItemTagView.swift`

- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.

## TagListView  _(from `app\src\main\res\layout\item_tag.xml`)_

Generated: `TagListView.swift`

- **[Medium]** TagAdapter -> TagListView — RecyclerView adapter translated to a List (or LazyVGrid for GridLayoutManager) of the item layout's row view. The items array is empty until data wiring is translated (ticket 15); DiffUtil is not needed because SwiftUI diffs the list itself. Paging 3 stays a non-goal.


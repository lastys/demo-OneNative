import SwiftUI

/// ri-32: the iPhone run of OneNative's remaining-issues ticket 32 (one command for the end user).
/// `OneNative convert <project> --verify` runs every check of the acceptance set on a user's own project and ends with the scoreboard's
/// table for it. This run takes a project that is NOT in the acceptance set (a recipes list written for the test, `Original/`), checks that
/// the table it printed is true on both phones: on the iPhone the original Swift, in the Android demo app OneNative's converted Compose
/// (`android/.../ri32recipes`, untouched, OneNative 7f1b078). The table said 0 checklist differences, so every step should look the same on both.
/// Steps V1 to V5 are the checklist's checks in the order a person meets them; V4 (where a tap goes) is beyond what the checklist checks today.
/// `Ri32VerifyTableView` shows the table as the command printed it. Only this file and that view are written for the run.
extension Feature {
    static let ri32OneCommand = Feature(
        id: "ri-32",
        title: "One command on a project outside the set",
        ticket: "remaining-issues 32",
        summary: "iOS to Android: `OneNative convert <project> --verify` on a recipes list that is not in the acceptance set. On the iPhone the original Swift; in the Android demo app OneNative's converted Compose. The command's table said 0 checklist differences and 0 stubs (the compile check could not run on the PC that made it): each step should look the same on both phones. Its first run found that link rows lost their titles on Android (fixed before this build).",
        steps: [
            Step(id: "V1 · The list",
                 whatToDo: "Open \"Recipes\".",
                 whatYouShouldSee: "A screen titled \"Recipes\" (large title) with a list: a switch \"Vegetarian only\" (off), then two rows \"Soup\" and \"Salad\", each with a chevron."),
            Step(id: "V2 · The rows have their names",
                 whatToDo: "Read the two link rows.",
                 whatYouShouldSee: "\"Soup\" and \"Salad\" on the left of each row. On Android an empty row with only a chevron is the bug the command found (ticket 65): it should be fixed in this build."),
            Step(id: "V3 · The switch",
                 whatToDo: "Tap \"Vegetarian only\", then tap it again.",
                 whatYouShouldSee: "It turns on, then off. The rows do not change (the original filters nothing)."),
            Step(id: "V4 · Open a recipe",
                 whatToDo: "Tap \"Soup\", read the screen, go back, then tap \"Salad\".",
                 whatYouShouldSee: "Soup: \"Soup\" over \"20 minutes\", with a way back to \"Recipes\". Salad: \"Salad\" over \"10 minutes\". The checklist does not check where a link row goes yet, so a difference here is news."),
            Step(id: "V5 · The table",
                 whatToDo: "Open \"Verify table\" and compare it with what you saw.",
                 whatYouShouldSee: "Checklist differences 0, stubs 0, declined items 0; compile errors and the logic \"not measured\" with the reason. If V1 to V4 differ between the phones, the table was not true: note which step."),
        ],
        entries: [
            Entry(id: "recipes", title: "Recipes") { AnyView(Ri32RecipesView()) },
            Entry(id: "table", title: "Verify table") { AnyView(Ri32VerifyTableView()) },
        ]
    )
}

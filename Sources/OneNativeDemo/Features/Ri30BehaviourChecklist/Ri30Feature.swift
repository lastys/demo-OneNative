import SwiftUI

/// ri-30: the iPhone run of OneNative's remaining-issues ticket 30 (the behaviour checklist on both platforms).
/// `OneNative checklist <project>` writes each screen's checklist from the source (its rows, its controls with their labels, the texts it shows,
/// where each tap goes, what each switch changes) and checks it statically against the converted app. For OneNative's notes and tabs samples it
/// found every check on both sides (notes 17 of 17, tabs 6 of 6, OneNative 3a3f5cc). This run checks the same list by hand on the running apps:
/// on the iPhone, the original Swift (`Original/`, renamed only, see each file); on Android, OneNative's converted Compose (`android/.../ri30notes`,
/// `android/.../ri30tabs`, untouched). The steps are the checklist's checks, in the order a person meets them:
/// N1 a list, shows "Notes"; N2 a button <value>, shows a value (x2); N3 a button "Add", shows "Add"; N4 tapping "Add" shows a sheet, shows "New note";
/// N5 tapping <value> opens notedetail; N6 shows a value (x2); N7 a switch "Liked", shows "Liked"; N8 "Liked" changes liked; N9 a button "Share", shows "Share";
/// T1 shows "Welcome"; T2 a list, a switch "Notifications", shows "Notifications", shows "Version 1.0"; T3 "Notifications" changes enabled.
/// T2's tab tap is not a check of OneNative's checklist (it does not read tab items yet); it is how the person reaches the Settings tab.
/// Only this file is written for the run.
extension Feature {
    static let ri30BehaviourChecklist = Feature(
        id: "ri-30",
        title: "Behaviour checklist on both platforms",
        ticket: "remaining-issues 30",
        summary: "iOS to Android: the checklist OneNative writes for its notes and tabs samples (rows, controls and their labels, texts, where a tap goes, what a switch changes), checked by hand. On the iPhone the original Swift; in the Android demo app OneNative's converted Compose, with the same steps. OneNative's static check found every check on both sides (notes 17 of 17, tabs 6 of 6); each step here should look the same on both phones.",
        steps: [
            Step(id: "N1 · The list",
                 whatToDo: "Open \"Notes\".",
                 whatYouShouldSee: "A screen titled \"Notes\" with a list of one row."),
            Step(id: "N2 · The row",
                 whatToDo: "Read the row.",
                 whatYouShouldSee: "The note's title \"Hello\" over its body \"First note\"; the whole row is one button (it opens the note, step N5)."),
            Step(id: "N3 · Add",
                 whatToDo: "Look at the top bar.",
                 whatYouShouldSee: "A button \"Add\"."),
            Step(id: "N4 · The sheet",
                 whatToDo: "Tap \"Add\", then close the sheet (swipe it down).",
                 whatYouShouldSee: "A sheet opens that shows \"New note\"; after closing it you are back on the list."),
            Step(id: "N5 · Open the note",
                 whatToDo: "Tap the row.",
                 whatYouShouldSee: "The note's screen opens, with a way back to \"Notes\"."),
            Step(id: "N6 · The note's texts",
                 whatToDo: "Read the note's screen.",
                 whatYouShouldSee: "The title \"Hello\" (large) and the body \"First note\"."),
            Step(id: "N7 · The switch",
                 whatToDo: "Look under the texts.",
                 whatYouShouldSee: "A switch labelled \"Liked\", off."),
            Step(id: "N8 · The switch changes",
                 whatToDo: "Tap the switch, then tap it again.",
                 whatYouShouldSee: "It turns on, then off again. Nothing else on the screen changes."),
            Step(id: "N9 · Share",
                 whatToDo: "Tap \"Share\".",
                 whatYouShouldSee: "A button \"Share\" under the switch. Tapping it does nothing: its action is empty in the original."),
            Step(id: "T1 · Home",
                 whatToDo: "Open \"Tabs\".",
                 whatYouShouldSee: "The Home tab: a star and the text \"Welcome\", with a tab bar of Home and Settings."),
            Step(id: "T2 · Settings",
                 whatToDo: "Tap \"Settings\" in the tab bar.",
                 whatYouShouldSee: "A list with a switch \"Notifications\" (on) and the text \"Version 1.0\"."),
            Step(id: "T3 · The switch changes",
                 whatToDo: "Tap the \"Notifications\" switch.",
                 whatYouShouldSee: "It turns off. Tap it again and it turns on."),
        ],
        entries: [
            Entry(id: "notes", title: "Notes") { AnyView(Ri30NotesView()) },
            Entry(id: "tabs", title: "Tabs") { AnyView(Ri30TabsView()) },
        ]
    )
}

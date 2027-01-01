import Foundation

// from global.widgetAddingIsSupported
func widgetAddingIsSupported(_ context: Any?) -> Bool {
    // declined (no iOS form): `Build.VERSION` has no iOS counterpart. The Swift that was here:
    // return Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
    // AppWidgetManager.getInstance(context).isRequestPinAppWidgetSupported
    fatalError("declined (no iOS form): Build.VERSION")
}

import SwiftUI

struct ChatItem: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val background = if (selected) {
    //         Modifier.background(MaterialTheme.colorScheme.primaryContainer)
    //     } else {
    //         Modifier
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `background` are at least declared; replace its type and add the real logic manually.
    var background: Any?
    var key: Conversation
    var selectedKey: NavKey
    var onNavigate: (NavKey) -> ()

    var body: some View {
        let selected = key == selectedKey
        HStack(alignment: .top, spacing: 0) {
            let iconTint = selected ? Color.accentColor : Color.secondary
            Image("ic_jetchat")
                .renderingMode(.template)
                .padding(.leading, 16)
                .padding(.top, 16)
                .padding(.bottom, 16)
            Text(key.channel)
                .font(.callout)
                .foregroundColor(selected ? Color.accentColor : Color.primary)
                .padding(.leading, 12)
        }
            .clipShape(Circle())
            .padding(.horizontal, 12)
            .frame(minHeight: 56, alignment: .top)
            // declined (no iOS form): `.then(`
            // .then(background)
            // .frame(maxWidth: .infinity, alignment: .leading)
            // .contentShape(Rectangle())
            // .onTapGesture { onNavigate(key) }
    }
}

import SwiftUI

struct DividerItem: View {
    var body: some View {
        Divider()
            .foregroundColor(Color.primary.opacity(0.12))
    }
}

import SwiftUI

struct DrawerHeader: View {
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            JetchatIconView(contentDescription: nil)
                .frame(width: 24, height: 24)
            Image("jetchat_logo")
                .renderingMode(.template)
                .foregroundColor(Color.primary)
                .padding(.leading, 8)
        }
            .padding(16)
    }
}

import SwiftUI

struct DrawerItemHeader: View {
    var text: String

    var body: some View {
        ZStack(alignment: .topLeading) {
            Text(text)
                .font(.footnote)
                .foregroundColor(Color.secondary)
        }
            .padding(.horizontal, 28)
            .frame(minHeight: 52)
    }
}

import SwiftUI

struct ProfileItem: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val background = if (key == selectedKey) {
    //         Modifier.background(MaterialTheme.colorScheme.primaryContainer)
    //     } else {
    //         Modifier
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `background` are at least declared; replace its type and add the real logic manually.
    var background: Any?
    var text: String
    var profilePic: String?
    var key: Profile
    var selectedKey: NavKey
    var onNavigate: (NavKey) -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            if let profilePic = profilePic {
                Image(profilePic)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 24, height: 24)
                    .padding(.leading, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    // declined (no iOS form): `.then(`
                    // .then(Modifier.clip(CircleShape))
                    // .clipped()
            }
            else {
                Spacer()
                    .frame(width: 24, height: 24)
                    .padding(.leading, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
            }
            Text(text)
                .font(.callout)
                .foregroundColor(Color.primary)
                .padding(.leading, 12)
        }
            .clipShape(Circle())
            .padding(.horizontal, 12)
            .frame(minHeight: 56, alignment: .top)
            // declined (no iOS form): `.then(`
            // .then(background)
            // .frame(maxWidth: .infinity, alignment: .leading)
            // .contentShape(Rectangle())
            // .onTapGesture { onNavigate(key) }
    }
}

import SwiftUI

struct WidgetDiscoverability: View {
    let context: Any? = nil   // Android's Context (LocalContext.current): what it is handed to does not read it in Swift

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Text(OneNativeStrings.string("add_widget_to_home_page"))
                .font(.callout)
                .foregroundColor(Color.primary)
                .padding(.leading, 12)
        }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture {
                addWidgetToHomeScreen(context)
            }
            .clipShape(Circle())
            .padding(.horizontal, 12)
            .frame(minHeight: 56, alignment: .top)
    }
}

// from global.addWidgetToHomeScreen
func addWidgetToHomeScreen(_ context: Any?) {
    // declined (no iOS form): `AppWidgetManager` has no iOS counterpart. The Swift that was here:
    // let appWidgetManager = AppWidgetManager.getInstance(context)
    // let myProvider = ComponentName(context, WidgetReceiver::class.java)
    // if (widgetAddingIsSupported(context)) {
    // appWidgetManager.requestPinAppWidget(myProvider, nil, nil)
    // }
    fatalError("declined (no iOS form): AppWidgetManager")
}


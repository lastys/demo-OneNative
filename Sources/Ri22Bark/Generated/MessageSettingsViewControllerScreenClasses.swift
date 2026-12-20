import Foundation

indirect enum BackupOrRestoreActionEnum {
    case export
    case `import`(Data)
}

import SwiftUI

struct tableViewFooter: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val version = try { context.packageManager.getPackageInfo(context.packageName, 0).let { "${it.versionName} (${it.longVersionCode})" } } catch (e: Exception) { "" }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `version` are at least declared; replace its type and add the real logic manually.
    var version: Any?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("\("version".localized) \(version)")
                .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
                .font(.system(size: 12))
            HStack(alignment: .top, spacing: 0) {
                Text("privacyPolicy".localized)
                    .onTapGesture { UIApplication.shared.open(URL(string: "https://api.day.app/privacy")!)  }
                    .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
                    .font(.system(size: 12))
                Text("  ·  ")
                    .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
                    .font(.system(size: 12))
                Text("userAgreement".localized)
                    .onTapGesture { UIApplication.shared.open(URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula")!)  }
                    .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
                    .font(.system(size: 12))
            }
                .padding(.top, 6)
        }
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

import SwiftUI

struct tableViewRow_MessageSettingsViewControllerScreen: View {
    var item: Any?
    var onDelete: (Any?) -> () = { _ in }
    var onSelect: (Any?) -> ()

    var body: some View {
        if case let .label(item_text)? = (item as? MessageSettingItem) {
            // declined (no iOS form): `text`
            // let text = item_text
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(text ?? "")")
                }
                Spacer()
            }
                .onTapGesture { onSelect(item)  }
            Divider()
        }
        else {
            if case let .backup(item_viewModel)? = (item as? MessageSettingItem) {
                let viewModel = item_viewModel
                ZStack(alignment: .topLeading) {
                    MutableTextCellRow(item: viewModel)
                }
                    .onTapGesture { onSelect(item)  }
                    .frame(maxWidth: .infinity, alignment: .leading)
                Divider()
            }
            else {
                if case let .archiveSetting(item_viewModel)? = (item as? MessageSettingItem) {
                    let viewModel = item_viewModel
                    ZStack(alignment: .topLeading) {
                        ArchiveSettingCellRow(item: viewModel)
                    }
                        .onTapGesture { onSelect(item)  }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Divider()
                }
                else {
                    if case let .detail(item_title, item_text, item_textColor, item_url)? = (item as? MessageSettingItem) {
                        let title = item_title
                        // declined (no iOS form): `text`
                        // let text = item_text
                        let textColor = item_textColor
                        HStack(alignment: .center, spacing: 12) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("\(title ?? "")")
                            }
                            Spacer()
                            Text("\(text ?? "")")
                        }
                            .onTapGesture { onSelect(item)  }
                        Divider()
                    }
                    else {
                        if case let .deviceToken(item_viewModel)? = (item as? MessageSettingItem) {
                            let viewModel = item_viewModel
                            ZStack(alignment: .topLeading) {
                                MutableTextCellRow(item: viewModel)
                            }
                                .onTapGesture { onSelect(item)  }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            Divider()
                        }
                        else {
                            if case let .spacer(item_height, item_color)? = (item as? MessageSettingItem) {
                                let height = item_height
                                let color = item_color
                                Spacer()
                                    .frame(height: CGFloat(height))
                                    .frame(maxWidth: .infinity)
                            }
                            else {
                                if case let .donate(item_title, item_productId)? = (item as? MessageSettingItem) {
                                    let title = item_title
                                    let productId = item_productId
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

import SwiftUI

struct tableViewSectionFooter: View {
    // declined (no iOS form): `String`
    // var text: String

    var body: some View {
        // declined (no iOS form): `text`
        // Text(text)
        // .padding(.leading, 28)
        // .padding(.trailing, 28)
        // .padding(.top, 8)
        // .padding(.bottom, 6)
        // .frame(maxWidth: .infinity)
        // .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
        // .font(.system(size: 12))
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
}

import SwiftUI

struct tableViewSectionHeader: View {
    // declined (no iOS form): `String`
    // var text: String

    var body: some View {
        // declined (no iOS form): `text`
        // Text(text)
        // .padding(.leading, 29)
        // .padding(.trailing, 29)
        // .padding(.top, 12)
        // .padding(.bottom, 12)
        // .frame(maxWidth: .infinity)
        // .foregroundColor((UIColor(named: "grey_darken1").map { Color($0) } ?? Color.secondary))
        // .font(.system(size: 12))
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
}

import SwiftUI

struct ArchiveSettingCellRow: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val checked by item.on.asDriver(onErrorDriveWith: .empty()).collectAsState(item.on.value)` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `checked` are at least declared; replace its type and add the real delegate logic manually.
    var checked: Any?
    @ObservedObject var item: ArchiveSettingCellViewModel

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("defaultArchiveSettings".localized)
            }
            Spacer()
            Toggle("", isOn: Binding(get: { item.on.value }, set: { item.on.accept($0) }))
        }
    }
}

import SwiftUI

struct MutableTextCellRow: View {
    @ObservedObject var item: MutableTextCellViewModel

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("\(item.title ?? "")")
            }
            Spacer()
            // declined (no iOS form): `.observedText()`
            // Text(item.text.observedText())
        }
    }
}


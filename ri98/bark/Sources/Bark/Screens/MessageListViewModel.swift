import Foundation
import Combine
import RealmSwift
import RxRelay
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `MessageListViewModel` (app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt).
final class MessageListViewModel: ObservableObject {
    var type: MessageListType = MessageListType.list
    var sourceType: MessageSourceType = MessageSourceType.all
    var page: Int = 0
    let pageCount: Int = 20
    var groups: Results<Message>? = nil
    var results: Results<Message>? = nil
    var errorAlert: PublishRelay<String> = PublishRelay()
    var searchText: String = ""
    static let typeKey = "me.fin.messageListType"

    init() {
    }

    func getResults(_ filterGroups: [String?], _ searchText: String?) -> Results<Message>? {
        do {
            let realm = try Realm()
            var results = realm.objects(Message.self).sorted(byKeyPath: "createDate", ascending: false)
            if filterGroups.count > 0 {
                results = results.filter("group in %@", filterGroups)
            }
            do {
                let text = searchText
                if let text = text, text.count > 0 {
                    results = results.filter("title CONTAINS[c] %@ OR subtitle CONTAINS[c] %@ OR body CONTAINS[c] %@", text, text, text)
                }
            }
            return results
        } catch let error {
            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1) {
                self.errorAlert.accept(error.localizedDescription)
            }
        }
        return nil
    }

    func reloadResults(_ filterGroups: [String?], _ searchText: String?) {
        self.searchText = searchText ?? ""
        results = getResults(filterGroups, searchText)
        do {
            let subject0 = sourceType
            if case .all = subject0 {
                groups = getGroups()
            }
        }
    }

    func getGroups() -> Results<Message>? {
        do {
            let realm = (try? Realm())
            if let realm = realm {
                return realm.objects(Message.self).sorted(byKeyPath: "createDate", ascending: false).distinct(by: ["group"])
            }
        }
        return nil
    }

    func getListNextPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        let result = results
        guard let result = result else {
            return []
        }
        let startIndex = page * pageCount
        let endIndex = min(startIndex + pageCount, result.count)
        if !(endIndex > startIndex) {
            return []
        }
        var messages: [MessageListCellItem] = []
        for i in startIndex..<endIndex {
            messages.append(MessageListCellItem.message(model: MessageItemModel(message: result[i])))
        }
        return messages
    }

    func getGroupNextPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        let groups = self.groups
        guard let groups = groups else {
            return []
        }
        let results = self.results
        guard let results = results else {
            return []
        }
        let startIndex = page * pageCount
        let endIndex = min(startIndex + pageCount, groups.count)
        if !(endIndex > startIndex) {
            return []
        }
        var items: [MessageListCellItem] = []
        for i in startIndex..<endIndex {
            let group = groups[i].group
            let messageResult = getMessages(results, group)
            var messages: [MessageItemModel] = []
            for i in 0..<min(messageResult.count, 5) {
                messages.append(MessageItemModel(message: messageResult[i]))
            }
            if messages.count == 1 {
                items.append(MessageListCellItem.message(model: messages[0]))
            } else if messages.count > 0 {
                items.append(MessageListCellItem.messageGroup(name: group ?? "default".localized, totalCount: messageResult.count, messages: messages))
            }
        }
        return items
    }

    func getMessages(_ `in`: Results<Message>, _ group: String?) -> Results<Message> {
        do {
            let group = group
            if let group = group {
                return `in`.filter("group == %@", group)
            } else {
                return `in`.filter("group == nil")
            }
        }
    }

    func getPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        do {
            let subject0 = self.sourceType
            if case .group = subject0 {
                return getListNextPage(page, pageCount)
            }
        }
        if type == MessageListType.list || !searchText.isEmpty {
            return getListNextPage(page, pageCount)
        }
        return getGroupNextPage(page, pageCount)
    }

    func getNextPage() -> [MessageListCellItem] {
        do {
            defer {
                page += 1
            }
            return getPage(self.page, self.pageCount)
        }
    }

    func transform(input: Input) -> Output {
        let titleRelay = BehaviorRelay<String>(value: "historyMessage".localized)
        let messagesRelay = BehaviorRelay<[MessageSection]>(value: [])
        let refreshAction = BehaviorRelay<MJRefreshAction>(value: MJRefreshAction.none)
        let filterGroups: BehaviorRelay<[String?]> = {
    if case .group(let subject0_value) = self.sourceType {
        let name = subject0_value
        return BehaviorRelay<[String?]>(value: [name])
    }
    return BehaviorRelay<[String?]>(value: [])
}()
        let searchText = input.searchText.startWith("").distinctUntilChanged() { p0, p1 in p0 == p1 }
        _ = filterGroups.asObservable().asObservable().subscribe(onNext: { filterGroups in
            if (filterGroups.count <= 0) {
            titleRelay.accept("historyMessage".localized)
            } else {
            titleRelay.accept(filterGroups.map { $0 ?? "default".localized }.joined(separator: " , "))
            }
        })
        let queryState = Observable.combineLatest(filterGroups.asObservable(), searchText.asObservable()) { a, b in (a, b) }
        let initialLoad = input.initialLoad.asObservable().map { _ in () }
        let messageTypeChanged = input.groupToggleTap.compactMap { _ in
    self.type = self.type == MessageListType.group ? MessageListType.list : MessageListType.group
    return self.type
}
        _ = Observable.merge(initialLoad.asObservable(), input.refresh.asObservable().map { _ in () }, searchText.skip(1).map { _ in () }, messageTypeChanged.asObservable().map { _ in () }).withLatestFrom(queryState).asObservable().subscribe(onNext: { (groups, searchText) in
            self.reloadResults(groups, searchText)
            self.page = 0
            let messages = self.getNextPage()
            messagesRelay.accept([MessageSection(header: "model", messages: messages)])
            refreshAction.accept(MJRefreshAction.endRefresh)
        })
        _ = input.loadMore.asObservable().delay(.milliseconds(10), scheduler: MainScheduler.instance).asObservable().subscribe(onNext: { it in
            let items = self.getNextPage()
            refreshAction.accept(MJRefreshAction.endLoadmore)
            do {
            if var section = messagesRelay.value.first {
            section = { var copy = $0; copy.messages = $1; return copy }(section, section.messages + items)
            messagesRelay.accept([section])
            } else {
            messagesRelay.accept([MessageSection(header: "model", messages: items)])
            }
            }
        })
        _ = input.reload.asObservable().subscribe(onNext: { it in
            if (!(self.page > 0)) {
            return
            }
            if (!(self.page <= 10)) {
            return
            }
            let messages = self.getPage(0, self.page * self.pageCount)
            messagesRelay.accept([MessageSection(header: "model", messages: messages)])
        })
        _ = input.itemDelete.asObservable().subscribe(onNext: { item in
            var section = messagesRelay.value.first
            guard var section else {
            return
            }
            let subject1 = item
            switch subject1 {
            case .message(let subject1_model):
            let model = subject1_model
            Task { @MainActor in
            do {
            try await MessageDeletionCoordinator.delete(ids: [model.id])
            } catch {
            self.errorAlert.accept(error.localizedDescription)
            }
            }
            var changedMessages = section.messages
            changedMessages = changedMessages.filterNot { cellItem in
            if case .message(let subject2_model) = cellItem {
            let m = subject2_model
            return m.id == model.id
            }
            return false
            }
            section.messages = changedMessages
            case .messageGroup(let subject1_name, _, let subject1_messages):
            let groupName = subject1_name
            let messages = subject1_messages
            if let first = messages.first {
            let messageResult: Results<Message>?
            if let group = first.group {
            messageResult = self.results?.filter("group == %@", group)
            } else {
            messageResult = self.results?.filter("group == nil")
            }
            if let messageResult = messageResult {
            let messageIds = Array(messageResult.map { $0.id })
            Task { @MainActor in
            do {
            try await MessageDeletionCoordinator.delete(ids: messageIds)
            } catch {
            self.errorAlert.accept(error.localizedDescription)
            }
            }
            }
            }
            var changedMessages2 = section.messages
            changedMessages2 = changedMessages2.filterNot { cellItem in
            if case .messageGroup(let subject3_name, _, _) = cellItem {
            let name = subject3_name
            return name == groupName
            }
            return false
            }
            section.messages = changedMessages2
            }
            messagesRelay.accept([section])
        })
        _ = input.itemDeleteInGroup.asObservable().subscribe(onNext: { model in
            let results = self.results
            guard let results else {
            return
            }
            var section = messagesRelay.value.first
            guard var section else {
            return
            }
            Task { @MainActor in
            do {
            try await MessageDeletionCoordinator.delete(ids: [model.id])
            } catch {
            self.errorAlert.accept(error.localizedDescription)
            }
            }
            if let index = section.messages.indexOfFirst { item in
            let subject4 = item
            if case let .messageGroup(subject4_name, subject4_totalCount, subject4_messages)? = (subject4 as? MessageListCellItem) {
            let messages = subject4_messages
            return messages.contains { item in item.id == model.id }
            }
            return false
            }.takeIf { $0 >= 0 } {
            if case .messageGroup(let subject5_name, _, let subject5_messages) = section.messages[index] {
            let name = subject5_name
            var messages = subject5_messages
            let messagesResult = self.getMessages(results, messages.first?.group)
            messages = Array(messagesResult.prefix(5)).map { MessageItemModel(message: $0) }
            if (messages.count == 0) {
            section.messages = Array(section.messages.prefix(index)) + section.messages.dropFirst(index + 1)
            } else {
            section.messages = Array(section.messages.prefix(index)) + [MessageListCellItem.messageGroup(name: name, totalCount: messagesResult.count, messages: messages)] + section.messages.dropFirst(index + 1)
            }
            }
            }
            messagesRelay.accept([section])
        })
        _ = input.delete.asObservable().subscribe(onNext: { range in
            let messages = self.getResults(filterGroups.value, nil)?.filter("createDate >= %@ and createDate <= %@ ", range.startDate, range.endDate)
            guard let messages else {
            return
            }
            let messageIds = Array(messages.map { $0.id })
            Task { @MainActor in
            do {
            try await MessageDeletionCoordinator.delete(ids: messageIds)
            } catch {
            self.errorAlert.accept(error.localizedDescription)
            }
            }
            self.page = 0
            messagesRelay.accept([MessageSection(header: "model", messages: self.getNextPage())])
        })
        let groupToggleButtonHidden = {
    if case .group(_) = self.sourceType {
        return true
    }
    return false
}()
        return Output(messages: messagesRelay.asDriver(onErrorJustReturn: []), refreshAction: refreshAction.asDriver(onErrorDriveWith: .empty()), type: Observable.merge(messageTypeChanged.asObservable(), Observable.just(self.type)).asDriver(onErrorDriveWith: .empty()), title: titleRelay.asDriver(onErrorDriveWith: .empty()), groupToggleButtonHidden: Observable.just(groupToggleButtonHidden).asDriver(onErrorDriveWith: .empty()), errorAlert: errorAlert.asDriver(onErrorDriveWith: .empty()))
    }

    // TODO(OneNative): `type (initial value)` was not translated — the block that computed its initial value (``return@run``) was not translated: it starts as `MessageListType.list`
}

extension MessageListViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MessageListViewModel {
        MessageListViewModel()
    }
}

import Foundation
import Combine
import RealmSwift
import RxRelay
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `MessageListViewModel` (app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt).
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

    // TODO(OneNative): `getResults` was not translated — the call `Realm(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function. The Kotlin it came from:
    //   fun getResults(filterGroups: List<String?>, searchText: String?): Results<Message>? {
    //           try {
    //               val realm = try! Realm()
    //               var results = realm.objects(Message::class).sorted(byKeyPath = "createDate", ascending = false)
    //               if (filterGroups.count > 0) {
    //                   results = results.filter("group in %@", filterGroups)
    //               }
    //               run {
    //                   val text = searchText
    //                   if (text != null && text.count > 0) {
    //                       results = results.filter("title CONTAINS[c] %@ OR subtitle CONTAINS[c] %@ OR body CONTAINS[c] %@", text, text, text)
    //                   }
    //               }
    //               return results
    //           } catch (error: Exception) {
    //               DispatchQueue.main.asyncAfter(deadline = DispatchTime.now() + 1) { this.errorAlert.accept(error.localizedDescription) }
    //           }
    //           return null
    //       }
    func getResults(_ filterGroups: [String?], _ searchText: String?) -> Results<Message>? {
        fatalError("TODO: port getResults from Kotlin")
    }

    // TODO(OneNative): `reloadResults` was not translated — `is`. The Kotlin it came from:
    //   fun reloadResults(filterGroups: List<String?>, searchText: String?) {
    //           this.searchText = searchText ?: ""
    //           results = getResults(filterGroups = filterGroups, searchText = searchText)
    //           run {
    //               val subject0 = sourceType
    //               if (subject0 is MessageSourceType.all) {
    //                   groups = getGroups()
    //               }
    //           }
    //       }
    func reloadResults(_ filterGroups: [String?], _ searchText: String?) {
        fatalError("TODO: port reloadResults from Kotlin")
    }

    // TODO(OneNative): `getGroups` was not translated — the call `run(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function. The Kotlin it came from:
    //   fun getGroups(): Results<Message>? {
    //           run {
    //               val realm = runCatching { try! Realm() }.getOrNull()
    //               if (realm != null) {
    //                   return realm.objects(Message::class).sorted(byKeyPath = "createDate", ascending = false).distinct(by = listOf("group"))
    //               }
    //           }
    //           return null
    //       }
    func getGroups() -> Results<Message>? {
        fatalError("TODO: port getGroups from Kotlin")
    }

    // TODO(OneNative): `getListNextPage` was not translated — an infix call or unknown operator `until`. The Kotlin it came from:
    //   fun getListNextPage(page: Int, pageCount: Int): List<MessageListCellItem> {
    //           val result = results
    //           if (result == null) {
    //               return listOf()
    //           }
    //           val startIndex = page * pageCount
    //           val endIndex = minOf(startIndex + pageCount, result.count)
    //           if (!(endIndex > startIndex)) {
    //               return listOf()
    //           }
    //           var messages: MutableList<MessageListCellItem> = mutableListOf()
    //           for (i in startIndex until endIndex) {
    //               messages.add(MessageListCellItem.message(model = MessageItemModel(message = result[i])))
    //           }
    //           return messages
    //       }
    func getListNextPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        fatalError("TODO: port getListNextPage from Kotlin")
    }

    // TODO(OneNative): `getGroupNextPage` was not translated — an infix call or unknown operator `until`. The Kotlin it came from:
    //   fun getGroupNextPage(page: Int, pageCount: Int): List<MessageListCellItem> {
    //           val groups = groups
    //           if (groups == null) {
    //               return listOf()
    //           }
    //           val results = results
    //           if (results == null) {
    //               return listOf()
    //           }
    //           val startIndex = page * pageCount
    //           val endIndex = minOf(startIndex + pageCount, groups.count)
    //           if (!(endIndex > startIndex)) {
    //               return listOf()
    //           }
    //           var items: MutableList<MessageListCellItem> = mutableListOf()
    //           for (i in startIndex until endIndex) {
    //               val group = groups[i].group
    //               val messageResult = getMessages(in: results, group = group)
    //               var messages: MutableList<MessageItemModel> = mutableListOf()
    //               for (i in 0 until minOf(messageResult.count, 5)) {
    //                   messages.add(MessageItemModel(message = messageResult[i]))
    //               }
    //               if (messages.count == 1) {
    //                   items.add(MessageListCellItem.message(model = messages[0]))
    //               } else {
    //                   if (messages.count > 0) {
    //                       items.add(MessageListCellItem.messageGroup(name = group ?: "default".localized, totalCount = messageResult.count, messages = messages))
    //                   }
    //               }
    //           }
    //           return items
    //       }
    func getGroupNextPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        fatalError("TODO: port getGroupNextPage from Kotlin")
    }

    // TODO(OneNative): `getMessages` was not translated — unexpected keyword `in`. The Kotlin it came from:
    //   fun getMessages(`in`: Results<Message>, group: String?): Results<Message> {
    //           run {
    //               val group = group
    //               if (group != null) {
    //                   return `in`.filter("group == %@", group)
    //               } else {
    //                   return `in`.filter("group == nil")
    //               }
    //           }
    //       }
    func getMessages(_ `in`: Results<Message>, _ group: String?) -> Results<Message> {
        fatalError("TODO: port getMessages from Kotlin")
    }

    // TODO(OneNative): `getPage` was not translated — `is`. The Kotlin it came from:
    //   fun getPage(page: Int, pageCount: Int): List<MessageListCellItem> {
    //           run {
    //               val subject0 = this.sourceType
    //               if (subject0 is MessageSourceType.group) {
    //                   return getListNextPage(page = page, pageCount = pageCount)
    //               }
    //           }
    //           if (type == MessageListType.list || !searchText.isEmpty()) {
    //               return getListNextPage(page = page, pageCount = pageCount)
    //           }
    //           return getGroupNextPage(page = page, pageCount = pageCount)
    //       }
    func getPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        fatalError("TODO: port getPage from Kotlin")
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
        let queryState = Observable.combineLatest(filterGroups.asObservable(), searchText) { a, b in (a, b) }
        let initialLoad = input.initialLoad.asObservable().map { _ in () }
        let messageTypeChanged = input.groupToggleTap.compactMap { 
    self.type = self.type == MessageListType.group ? MessageListType.list : MessageListType.group
    return self.type
}
        _ = Observable.merge(initialLoad, input.refresh.asObservable().map { _ in () }, searchText.skip(1).map { _ in () }, messageTypeChanged.asObservable().map { _ in () }).withLatestFrom(queryState).asObservable().subscribe(onNext: { (groups, searchText) in
            self.reloadResults(groups, searchText)
            self.page = 0
            let messages = self.getNextPage()
            messagesRelay.accept([MessageSection(header: "model", messages: messages)])
            refreshAction.accept(MJRefreshAction.endRefresh)
        })
        _ = input.loadMore.asObservable().delay(.milliseconds(10), scheduler: MainScheduler.instance).asObservable().subscribe(onNext: { it in
            let items = self.getNextPage()
            refreshAction.accept(MJRefreshAction.endLoadmore)
            if var section = messagesRelay.value.first {
            section.messages = section.messages + items
            messagesRelay.accept([section])
            } else {
            messagesRelay.accept([MessageSection(header: "model", messages: items)])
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
            let section = messagesRelay.value.first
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
            section.messages = section.messages.filterNot { cellItem in
            if case .message(let subject2_model) = cellItem {
            let m = subject2_model
            return m.id == model.id
            }
            return false
            }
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
            section.messages = section.messages.filterNot { cellItem in
            if case .messageGroup(let subject3_name, _, _) = cellItem {
            let name = subject3_name
            return name == groupName
            }
            return false
            }
            }
            messagesRelay.accept([section])
        })
        _ = input.itemDeleteInGroup.asObservable().subscribe(onNext: { model in
            let results = self.results
            guard let results else {
            return
            }
            let section = messagesRelay.value.first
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
            run {
            let subject4 = item
            if case let .messageGroup(subject4_name, subject4_totalCount, subject4_messages)? = (subject4 as? MessageListCellItem) {
            let messages = subject4_messages
            return messages.contains { item in item.id == model.id }
            }
            }
            false
            }.takeIf { $0 >= 0 } {
            if case .messageGroup(let subject5_name, _, let subject5_messages) = section.messages[index] {
            let name = subject5_name
            var messages = subject5_messages
            let messagesResult = self.getMessages(results, messages.first?.group)
            messages = Array(messagesResult.prefix(5)).map { MessageItemModel(message: $0) }
            if (messages.count == 0) {
            section.messages = section.messages.also { $0.remove(at: index) }
            } else {
            section.messages = section.messages.also { $0[index] = MessageListCellItem.messageGroup(name: name, totalCount: messagesResult.count, messages: messages) }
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

    // TODO(OneNative): `type (initial value)` was not translated — the block that computed its initial value (`the call `run(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function`) was not translated: it starts as `MessageListType.list`
}

extension MessageListViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MessageListViewModel {
        MessageListViewModel()
    }
}

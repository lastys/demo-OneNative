import Foundation
import Combine
import RealmSwift

/// Translated by OneNative from the Kotlin ViewModel `MessageListViewModel` (app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt).
final class MessageListViewModel: ObservableObject {
    var type: MessageListType = MessageListType.list
    var sourceType: MessageSourceType = MessageSourceType.all
    var page: Int = 0
    let pageCount: Int = 20
    var groups: Results<Message>? = nil
    var results: Results<Message>? = nil
    // declined (no iOS form): `String`
    // var errorAlert: PublishRelay<String> = PublishRelay()
    // declined (no iOS form): `String`
    // var searchText: String = ""
    static let typeKey = "me.fin.messageListType"

    init() {
    }

    // TODO(OneNative): `getResults` was not translated — the type `T` isn't a primitive, collection or type declared in the project. The Kotlin it came from:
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
    // declined (no iOS form): `String`
    // func getResults(_ filterGroups: [String?], _ searchText: String?) -> Results<Message>? {
    // fatalError("TODO: port getResults from Kotlin")
    // }

    // declined (no iOS form): `String`
    // func reloadResults(_ filterGroups: [String?], _ searchText: String?) {
    // self.searchText = searchText ?? ""
    // results = getResults(filterGroups, searchText)
    // do {
    // let subject0 = sourceType
    // if case .all = subject0 {
    // groups = getGroups()
    // }
    // }
    // }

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

    // TODO(OneNative): `getOrderedGroupNames` was not translated — the member call `.reserveCapacity(…)` on `MutableList<String?>` isn't in the supported subset. The Kotlin it came from:
    //   fun getOrderedGroupNames(groups: Results<Message>): List<String?> {
    //           var pinnedGroups: MutableList<String?> = mutableListOf()
    //           var normalGroups: MutableList<String?> = mutableListOf()
    //           pinnedGroups.reserveCapacity(groups.count)
    //           normalGroups.reserveCapacity(groups.count)
    //           val pinSettingManager = GroupPinSettingManager.shared
    //           for (message in groups) {
    //               val group = message.group
    //               if (pinSettingManager.isPinned(group)) {
    //                   pinnedGroups.add(group)
    //               } else {
    //                   normalGroups.add(group)
    //               }
    //           }
    //           pinnedGroups.addAll(normalGroups)
    //           return pinnedGroups
    //       }
    // declined (no iOS form): `String`
    // func getOrderedGroupNames(_ groups: Results<Message>) -> [String?] {
    // fatalError("TODO: port getOrderedGroupNames from Kotlin")
    // }

    func getGroupNextPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        // declined (no iOS form): `group` has no iOS counterpart. The Swift that was here:
        // let groups = self.groups
        // guard let groups = groups else {
        // return []
        // }
        // let results = self.results
        // guard let results = results else {
        // return []
        // }
        // let orderedGroupNames = getOrderedGroupNames(groups)
        // let startIndex = page * pageCount
        // let endIndex = min(startIndex + pageCount, orderedGroupNames.count)
        // if !(endIndex > startIndex) {
        // return []
        // }
        // var items: [MessageListCellItem] = []
        // for i in startIndex..<endIndex {
        // let group = orderedGroupNames[i]
        // let messageResult = getMessages(results, group)
        // var messages: [MessageItemModel] = []
        // for i in 0..<min(messageResult.count, 5) {
        // messages.append(MessageItemModel(message: messageResult[i]))
        // }
        // if messages.count == 1 {
        // items.append(MessageListCellItem.singleGroupMessage(model: messages[0]))
        // } else if messages.count > 0 {
        // items.append(MessageListCellItem.messageGroup(name: group ?? "default".localized, totalCount: messageResult.count, messages: messages))
        // }
        // }
        // return items
        // 
        fatalError("declined (no iOS form): group")
    }

    // declined (no iOS form): `String`
    // func getMessages(_ `in`: Results<Message>, _ group: String?) -> Results<Message> {
    // do {
    // let group = group
    // if let group = group {
    // return `in`.filter("group == %@", group)
    // } else {
    // return `in`.filter("group == nil")
    // }
    // }
    // }

    func getPage(_ page: Int, _ pageCount: Int) -> [MessageListCellItem] {
        // declined (no iOS form): `subject0` has no iOS counterpart. The Swift that was here:
        // do {
        // let subject0 = self.sourceType
        // if case .group = subject0 {
        // return getListNextPage(page, pageCount)
        // }
        // }
        // if type == MessageListType.list || !searchText.isEmpty {
        // return getListNextPage(page, pageCount)
        // }
        // return getGroupNextPage(page, pageCount)
        // 
        fatalError("declined (no iOS form): subject0")
    }

    func getNextPage() -> [MessageListCellItem] {
        do {
            defer {
                page += 1
            }
            return getPage(self.page, self.pageCount)
        }
    }

    // TODO(OneNative): `transform` was not translated — a statement that is not a declaration, a subscription or the returned Output: `// ONENATIVE-REVIEW (confidence: low): a statement was not translated ...`. The Kotlin it came from:
    //   override fun transform(input: Input): Output {
    //           val titleRelay = BehaviorRelay<String>(value = "historyMessage".localized)
    //           val messagesRelay = BehaviorRelay<List<MessageSection>>(value = listOf())
    //           val refreshAction = BehaviorRelay<MJRefreshAction>(value = MJRefreshAction.none)
    //           val filterGroups: BehaviorRelay<List<String?>> = run {
    //               run {
    //                   val subject0 = this.sourceType
    //                   if (subject0 is MessageSourceType.group) {
    //                       val name = subject0.value
    //                       return@run BehaviorRelay<List<String?>>(value = listOf(name))
    //                   }
    //               }
    //               BehaviorRelay<List<String?>>(value = listOf())
    //           }
    //           val searchText = input.searchText.startWith("").distinctUntilChanged() { p0, p1 -> p0 == p1 }
    //           filterGroups.asObservable().onEach { filterGroups ->
    //               if (filterGroups.count <= 0) {
    //                   titleRelay.accept("historyMessage".localized)
    //               } else {
    //                   titleRelay.accept(filterGroups.map { it ?: "default".localized }.joinToString(" , "))
    //               }
    //           }.launchIn(viewModelScope)
    //           val queryState = combine(filterGroups.asObservable(), searchText) { a, b -> a to b }
    //           val initialLoad = input.initialLoad.asObservable().map { _ in () }
    //           val messageTypeChanged = input.groupToggleTap.mapNotNull {
    //               this.type = if (this.type == MessageListType.group) MessageListType.list else MessageListType.group
    //               this.type
    //           }
    //           merge(initialLoad, input.refresh.asObservable().map { _ in () }, searchText.skip(1).map { _ in () }, messageTypeChanged.asObservable().map { _ in () }).withLatestFrom(queryState).onEach { (groups, searchText) ->
    //               this.reloadResults(filterGroups = groups, searchText = searchText)
    //               this.page = 0
    //               val messages = this.getNextPage()
    //               messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
    //               refreshAction.accept(MJRefreshAction.endRefresh)
    //           }.launchIn(viewModelScope)
    //           input.loadMore.asObservable().onEach { kotlinx.coroutines.delay(10) }.onEach {
    //               val items = this.getNextPage()
    //               refreshAction.accept(MJRefreshAction.endLoadmore)
    //               run {
    //                   val section = messagesRelay.value.firstOrNull()
    //                   if (section != null) {
    //                       section.messages = section.messages + items
    //                       messagesRelay.accept(listOf(section))
    //                   } else {
    //                       messagesRelay.accept(listOf(MessageSection(header = "model", messages = items)))
    //                   }
    //               }
    //           }.launchIn(viewModelScope)
    //           input.reload.onEach {
    //               val self = this
    //               if (self == null) {
    //                   return@onEach
    //               }
    //               if (!(this.page > 0)) {
    //                   return@onEach
    //               }
    //               if (!(this.page <= 10)) {
    //                   return@onEach
    //               }
    //               val messages = this.getPage(page = 0, pageCount = this.page * this.pageCount)
    //               messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
    //           }.launchIn(viewModelScope)
    //           // ONENATIVE-REVIEW (confidence: low): a statement was not translated — several patterns that bind values.
    //           input.itemDeleteInGroup.onEach { model ->
    //               viewModelScope.launch {
    //                   try {
    //                       MessageDeletionCoordinator.delete(ids = listOf(model.id))
    //                   } catch (error: Exception) {
    //                       this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
    //                   }
    //                   if (!(this@MessageListViewModel.page > 0)) {
    //                       return@launch
    //                   }
    //                   val messages = this@MessageListViewModel.getPage(page = 0, pageCount = this@MessageListViewModel.page * this@MessageListViewModel.pageCount)
    //                   messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
    //               }
    //           }.launchIn(viewModelScope)
    //           input.delete.onEach { range ->
    //               val messages = this.getResults(filterGroups = filterGroups.value, searchText = null)?.filter("createDate >= %@ and createDate <= %@ ", range.startDate, range.endDate)
    //               if (messages == null) {
    //                   return@onEach
    //               }
    //               val messageIds = messages.map { it.id }.toList()
    //               viewModelScope.launch {
    //                   try {
    //                       MessageDeletionCoordinator.delete(ids = messageIds)
    //                   } catch (error: Exception) {
    //                       this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
    //                   }
    //                   this@MessageListViewModel.page = 0
    //                   messagesRelay.accept(listOf(MessageSection(header = "model", messages = this@MessageListViewModel.getNextPage())))
    //               }
    //           }.launchIn(viewModelScope)
    //           val groupToggleButtonHidden = run {
    //               run {
    //                   val subject2 = this.sourceType
    //                   if (subject2 is MessageSourceType.group) {
    //                       return@run true
    //                   }
    //               }
    //               false
    //           }
    //           return Output(messages = messagesRelay.asDriver(listOf()), refreshAction = refreshAction.asDriver(onErrorDriveWith: .empty()), type = merge(messageTypeChanged.asDriver(onErrorDriveWith: .empty()), flowOf(this.type)), title = titleRelay.asDriver(onErrorDriveWith: .empty()), groupToggleButtonHidden = flowOf(groupToggleButtonHidden), errorAlert = errorAlert.asDriver(onErrorDriveWith: .empty()))
    //       }
    func transform(input: Input) -> Output {
        fatalError("TODO: port transform from Kotlin")
    }

    // TODO(OneNative): `type (initial value)` was not translated — the block that computed its initial value (`the call `run(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function`) was not translated: it starts as `MessageListType.list`
}

extension MessageListViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MessageListViewModel {
        MessageListViewModel()
    }
}

package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class MessageListType(val rawValue: Int) {
    list(0),
    group(1)
}

sealed class MessageSourceType {
    object all                           : MessageSourceType()
    data class group(val value: String?) : MessageSourceType()
}

class MessageListViewModel                           : androidx.lifecycle.ViewModel(), ViewModelType<MessageListViewModel.Input, MessageListViewModel.Output> {
    data class Input(val initialLoad: Driver<Unit>, val refresh: Driver<Unit>, val loadMore: Driver<Unit>, val itemDelete: Driver<MessageListCellItem>, val itemDeleteInGroup: Driver<MessageItemModel>, val delete: Driver<MessageDeleteTimeRange>, val groupToggleTap: Driver<Unit>, val searchText: Observable<String?>, val reload: Driver<Unit>)
    data class Output(val messages: Driver<List<MessageSection>>, val refreshAction: Driver<MJRefreshAction>, val type: Driver<MessageListType>, val title: Driver<String>, val groupToggleButtonHidden: Driver<Boolean>, val errorAlert: Driver<String>)
    var type: MessageListType = run {
        run {
            val t = Settings.getAs<MessageListType>(MessageListViewModel.typeKey)
            if (t != null) {
                return@run t
            }
        }
        MessageListType.list
    }
    var sourceType: MessageSourceType = MessageSourceType.all
    var page = 0
    val pageCount = 20
    @get:JvmName("getGroupsProperty") var groups: Results<Message>? = null
    var results: Results<Message>? = null
    var errorAlert: PublishRelay<String> = PublishRelay()
    var searchText: String = ""
    companion object {
        val typeKey = "me.fin.messageListType"
    }
    fun getResults(filterGroups: List<String?>, searchText: String?): Results<Message>? {
        try {
            val realm = Realm()
            var results = realm.objects(Message::class).sorted(byKeyPath = "createDate", ascending = false)
            if (filterGroups.count > 0) {
                results = results.filter("group in %@", filterGroups)
            }
            run {
                val text = searchText
                if (text != null && text.count > 0) {
                    results = results.filter("title CONTAINS[c] %@ OR subtitle CONTAINS[c] %@ OR body CONTAINS[c] %@", text, text, text)
                }
            }
            return results
        } catch (error: Exception) {
            DispatchQueue.main.asyncAfter(deadline = DispatchTime.now() + 1) { this.errorAlert.accept(error.localizedDescription) }
        }
        return null
    }
    fun reloadResults(filterGroups: List<String?>, searchText: String?) {
        this.searchText = searchText ?: ""
        results = getResults(filterGroups = filterGroups, searchText = searchText)
        run {
            val subject0 = sourceType
            if (subject0 is MessageSourceType.all) {
                groups = getGroups()
            }
        }
    }
    fun getGroups(): Results<Message>? {
        run {
            val realm = runCatching { Realm() }.getOrNull()
            if (realm != null) {
                return realm.objects(Message::class).sorted(byKeyPath = "createDate", ascending = false).distinct(by = listOf("group"))
            }
        }
        return null
    }
    fun getListNextPage(page: Int, pageCount: Int): List<MessageListCellItem> {
        val result = results
        if (result == null) {
            return listOf()
        }
        val startIndex = page * pageCount
        val endIndex = minOf(startIndex + pageCount, result.count)
        if (!(endIndex > startIndex)) {
            return listOf()
        }
        var messages: MutableList<MessageListCellItem> = mutableListOf()
        for (i in startIndex until endIndex) {
            messages.add(MessageListCellItem.message(model = MessageItemModel(message = result[i])))
        }
        return messages
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'reserveCapacity'. Original Kotlin as generated:
    // fun getOrderedGroupNames(groups: Results<Message>): List<String?> {
    // var pinnedGroups: MutableList<String?> = mutableListOf()
    // var normalGroups: MutableList<String?> = mutableListOf()
    // pinnedGroups.reserveCapacity(groups.count)
    // normalGroups.reserveCapacity(groups.count)
    // val pinSettingManager = GroupPinSettingManager.shared
    // for (message in groups) {
    // val group = message.group
    // if (pinSettingManager.isPinned(group)) {
    // pinnedGroups.add(group)
    // } else {
    // normalGroups.add(group)
    // }
    // }
    // pinnedGroups.addAll(normalGroups)
    // return pinnedGroups
    // }
    fun getOrderedGroupNames(groups: Results<Message>): List<String?> {
        TODO("Port from Swift: getOrderedGroupNames")
    }
    fun getGroupNextPage(page: Int, pageCount: Int): List<MessageListCellItem> {
        val groups = groups
        if (groups == null) {
            return listOf()
        }
        val results = results
        if (results == null) {
            return listOf()
        }
        val orderedGroupNames = getOrderedGroupNames(groups)
        val startIndex = page * pageCount
        val endIndex = minOf(startIndex + pageCount, orderedGroupNames.count)
        if (!(endIndex > startIndex)) {
            return listOf()
        }
        var items: MutableList<MessageListCellItem> = mutableListOf()
        for (i in startIndex until endIndex) {
            val group = orderedGroupNames[i]
            val messageResult = getMessages(`in` = results, group = group)
            var messages: MutableList<MessageItemModel> = mutableListOf()
            for (i in 0 until minOf(messageResult.count, 5)) {
                messages.add(MessageItemModel(message = messageResult[i]))
            }
            if (messages.count == 1) {
                items.add(MessageListCellItem.singleGroupMessage(model = messages[0]))
            } else {
                if (messages.count > 0) {
                    items.add(MessageListCellItem.messageGroup(name = group ?: "default".localized, totalCount = messageResult.count, messages = messages))
                }
            }
        }
        return items
    }
    fun getMessages(`in`: Results<Message>, group: String?): Results<Message> {
        run {
            val group = group
            if (group != null) {
                return `in`.filter("group == %@", group)
            } else {
                return `in`.filter("group == nil")
            }
        }
    }
    fun getPage(page: Int, pageCount: Int): List<MessageListCellItem> {
        run {
            val subject0 = this.sourceType
            if (subject0 is MessageSourceType.group) {
                return getListNextPage(page = page, pageCount = pageCount)
            }
        }
        if (type == MessageListType.list || !searchText.isEmpty()) {
            return getListNextPage(page = page, pageCount = pageCount)
        }
        return getGroupNextPage(page = page, pageCount = pageCount)
    }
    fun getNextPage(): List<MessageListCellItem> {
        try {
            return getPage(page = this.page, pageCount = this.pageCount)
        } finally {
            page += 1
        }
    }
    override fun transform(input: Input): Output {
        val titleRelay = BehaviorRelay<String>(value = "historyMessage".localized)
        val messagesRelay = BehaviorRelay<List<MessageSection>>(value = listOf())
        val refreshAction = BehaviorRelay<MJRefreshAction>(value = MJRefreshAction.none)
        val filterGroups: BehaviorRelay<List<String?>> = run {
            run {
                val subject0 = this.sourceType
                if (subject0 is MessageSourceType.group) {
                    val name = subject0.value
                    return@run BehaviorRelay<List<String?>>(value = listOf(name))
                }
            }
            BehaviorRelay<List<String?>>(value = listOf())
        }
        val searchText = input.searchText.onStart { emit("") }.distinctUntilChanged() { p0, p1 -> p0 == p1 }
        filterGroups.asObservable().onEach { filterGroups ->
            if (filterGroups.count <= 0) {
                titleRelay.accept("historyMessage".localized)
            } else {
                titleRelay.accept(filterGroups.map { it ?: "default".localized }.joinToString(" , "))
            }
        }.launchIn(viewModelScope)
        val queryState = combine(filterGroups.asObservable(), searchText) { a, b -> a to b }
        val initialLoad = input.initialLoad.asObservable().map { Unit }
        val messageTypeChanged = input.groupToggleTap.mapNotNull {
            this.type = if (this.type == MessageListType.group) MessageListType.list else MessageListType.group
            this.type
        }
        merge(initialLoad, input.refresh.asObservable().map { Unit }, searchText.drop(1).map { Unit }, messageTypeChanged.asObservable().map { Unit }).withLatestFrom(queryState).onEach { (groups, searchText) ->
            this.reloadResults(filterGroups = groups, searchText = searchText)
            this.page = 0
            val messages = this.getNextPage()
            messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
            refreshAction.accept(MJRefreshAction.endRefresh)
        }.launchIn(viewModelScope)
        input.loadMore.asObservable().onEach { kotlinx.coroutines.delay(10) }.onEach {
            val items = this.getNextPage()
            refreshAction.accept(MJRefreshAction.endLoadmore)
            run {
                val section = messagesRelay.value.firstOrNull()
                if (section != null) {
                    section.messages = section.messages + items
                    messagesRelay.accept(listOf(section))
                } else {
                    messagesRelay.accept(listOf(MessageSection(header = "model", messages = items)))
                }
            }
        }.launchIn(viewModelScope)
        input.reload.onEach {
            val self = this
            if (self == null) {
                return@onEach
            }
            if (!(this.page > 0)) {
                return@onEach
            }
            if (!(this.page <= 10)) {
                return@onEach
            }
            val messages = this.getPage(page = 0, pageCount = this.page * this.pageCount)
            messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
        }.launchIn(viewModelScope)
        // ONENATIVE-REVIEW (confidence: low): a statement was not translated — several patterns that bind values.
        input.itemDeleteInGroup.onEach { model ->
            viewModelScope.launch {
                try {
                    MessageDeletionCoordinator.delete(ids = listOf(model.id))
                } catch (error: Exception) {
                    this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
                }
                if (!(this@MessageListViewModel.page > 0)) {
                    return@launch
                }
                val messages = this@MessageListViewModel.getPage(page = 0, pageCount = this@MessageListViewModel.page * this@MessageListViewModel.pageCount)
                messagesRelay.accept(listOf(MessageSection(header = "model", messages = messages)))
            }
        }.launchIn(viewModelScope)
        input.delete.onEach { range ->
            val messages = this.getResults(filterGroups = filterGroups.value, searchText = null)?.filter("createDate >= %@ and createDate <= %@ ", range.startDate, range.endDate)
            if (messages == null) {
                return@onEach
            }
            val messageIds = messages.map { it.id }.toList()
            viewModelScope.launch {
                try {
                    MessageDeletionCoordinator.delete(ids = messageIds)
                } catch (error: Exception) {
                    this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
                }
                this@MessageListViewModel.page = 0
                messagesRelay.accept(listOf(MessageSection(header = "model", messages = this@MessageListViewModel.getNextPage())))
            }
        }.launchIn(viewModelScope)
        val groupToggleButtonHidden = run {
            run {
                val subject2 = this.sourceType
                if (subject2 is MessageSourceType.group) {
                    return@run true
                }
            }
            false
        }
        return Output(messages = messagesRelay.asDriver(listOf()), refreshAction = refreshAction.asDriver(), type = merge(messageTypeChanged.asDriver(), flowOf(this.type)), title = titleRelay.asDriver(), groupToggleButtonHidden = flowOf(groupToggleButtonHidden), errorAlert = errorAlert.asDriver())
    }
}


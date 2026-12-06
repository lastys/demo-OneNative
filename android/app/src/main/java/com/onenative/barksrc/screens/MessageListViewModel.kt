package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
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
    object all                          : MessageSourceType()
    data class group(val value: String?) : MessageSourceType()
}

class MessageListViewModel                          : androidx.lifecycle.ViewModel(), ViewModelType<MessageListViewModel.Input, MessageListViewModel.Output> {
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
    fun getGroupNextPage(page: Int, pageCount: Int): List<MessageListCellItem> {
        val groups = groups
        if (groups == null) {
            return listOf()
        }
        val results = results
        if (results == null) {
            return listOf()
        }
        val startIndex = page * pageCount
        val endIndex = minOf(startIndex + pageCount, groups.count)
        if (!(endIndex > startIndex)) {
            return listOf()
        }
        var items: MutableList<MessageListCellItem> = mutableListOf()
        for (i in startIndex until endIndex) {
            val group = groups[i].group
            val messageResult = getMessages(`in` = results, group = group)
            var messages: MutableList<MessageItemModel> = mutableListOf()
            for (i in 0 until minOf(messageResult.count, 5)) {
                messages.add(MessageItemModel(message = messageResult[i]))
            }
            if (messages.count == 1) {
                items.add(MessageListCellItem.message(model = messages[0]))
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
        input.itemDelete.onEach { item ->
            val section = messagesRelay.value.firstOrNull()
            if (section == null) {
                return@onEach
            }
            when (val subject1 = item) {
                is MessageListCellItem.message -> {
                    val model = subject1.model
                    viewModelScope.launch {
                        try {
                            MessageDeletionCoordinator.delete(ids = listOf(model.id))
                        } catch (error: Exception) {
                            this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
                        }
                    }
                    section.messages = section.messages.filterNot { cellItem ->
                        run {
                            val subject2 = cellItem
                            if (subject2 is MessageListCellItem.message) {
                                val m = subject2.model
                                return@filterNot m.id == model.id
                            }
                        }
                        false
                    }
                }
                is MessageListCellItem.messageGroup -> {
                    val groupName = subject1.name
                    val messages = subject1.messages
                    run {
                        val first = messages.firstOrNull()
                        if (first != null) {
                            val messageResult: Results<Message>?
                            run {
                                val group = first.group
                                if (group != null) {
                                    messageResult = this.results?.filter("group == %@", group)
                                } else {
                                    messageResult = this.results?.filter("group == nil")
                                }
                            }
                            run {
                                val messageResult = messageResult
                                if (messageResult != null) {
                                    val messageIds = messageResult.map { it.id }.toList()
                                    viewModelScope.launch {
                                        try {
                                            MessageDeletionCoordinator.delete(ids = messageIds)
                                        } catch (error: Exception) {
                                            this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    section.messages = section.messages.filterNot { cellItem ->
                        run {
                            val subject3 = cellItem
                            if (subject3 is MessageListCellItem.messageGroup) {
                                val name = subject3.name
                                return@filterNot name == groupName
                            }
                        }
                        false
                    }
                }
            }
            messagesRelay.accept(listOf(section))
        }.launchIn(viewModelScope)
        input.itemDeleteInGroup.onEach { model ->
            val self = this
            if (self == null) {
                return@onEach
            }
            val results = results
            if (results == null) {
                return@onEach
            }
            val section = messagesRelay.value.firstOrNull()
            if (section == null) {
                return@onEach
            }
            viewModelScope.launch {
                try {
                    MessageDeletionCoordinator.delete(ids = listOf(model.id))
                } catch (error: Exception) {
                    this@MessageListViewModel.errorAlert.accept(error.localizedDescription)
                }
            }
            run {
                val index = section.messages.indexOfFirst { item ->
                    run {
                        val subject4 = item
                        if (subject4 is MessageListCellItem.messageGroup) {
                            val messages = subject4.messages
                            return@indexOfFirst messages.any { item -> item.id == model.id }
                        }
                    }
                    false
                }.takeIf { it >= 0 }
                if (index != null) {
                    run {
                        val subject5 = section.messages[index]
                        if (subject5 is MessageListCellItem.messageGroup) {
                            val name = subject5.name
                            var messages = subject5.messages
                            val messagesResult = this.getMessages(`in` = results, group = messages.firstOrNull()?.group)
                            messages = messagesResult.take(5).map { MessageItemModel(message = it) }
                            if (messages.count == 0) {
                                section.messages = section.messages.toMutableList().also { it.removeAt(index) }
                            } else {
                                section.messages = section.messages.toMutableList().also { it[index] = MessageListCellItem.messageGroup(name = name, totalCount = messagesResult.count, messages = messages) }
                            }
                        }
                    }
                }
            }
            messagesRelay.accept(listOf(section))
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
            }
            this.page = 0
            messagesRelay.accept(listOf(MessageSection(header = "model", messages = this.getNextPage())))
        }.launchIn(viewModelScope)
        val groupToggleButtonHidden = run {
            run {
                val subject6 = this.sourceType
                if (subject6 is MessageSourceType.group) {
                    return@run true
                }
            }
            false
        }
        return Output(messages = messagesRelay.asDriver(listOf()), refreshAction = refreshAction.asDriver(), type = merge(messageTypeChanged.asDriver(), flowOf(this.type)), title = titleRelay.asDriver(), groupToggleButtonHidden = flowOf(groupToggleButtonHidden), errorAlert = errorAlert.asDriver())
    }
}


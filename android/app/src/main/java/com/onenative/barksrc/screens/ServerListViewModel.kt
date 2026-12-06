package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ServerListViewModel                          : androidx.lifecycle.ViewModel(), ViewModelType<ServerListViewModel.Input, ServerListViewModel.Output> {
    data class Input(val selectServer: Driver<Server>, val copyServer: Driver<Server>, val deleteServer: Driver<Server>, val resetServer: Driver<Pair<Server, String?>>, val setServerName: Driver<Pair<Server, String?>>)
    data class Output(val servers: Driver<List<SectionModel<String, ServerListTableViewCellViewModel>>>, val showSnackbar: Driver<String>, val copy: Driver<String>)
    var serverStates: MutableMap<String, Boolean> = mutableMapOf()

    @OptIn(kotlinx.coroutines.ExperimentalCoroutinesApi::class) override fun transform(input: Input): Output {
        val showSnackbar = PublishRelay<String>()
        val copy = input.copyServer.map { server -> "${server.address}/${server.key}/" }
        input.setServerName.onEach { (server, name) -> ServerManager.shared.setServerName(server = server, name = name) }.launchIn(viewModelScope)
        val deleteCheck = input.deleteServer.map { server ->
            if (ServerManager.shared.servers.count > 1) {
                return@map server
            }
            null
        }.asObservable()
        deleteCheck.filter { it == null }.map { "deleteFailed".localized }.onEach { showSnackbar.accept(it) }.launchIn(viewModelScope)
        val delete = deleteCheck.mapNotNull { it }.flatMapLatest { server ->
            if (server.key.count > 0) {
                return@flatMapLatest BarkApi.register(address = server.address, key = server.key, devicetoken = "deleted").request().filterResponseError()
            }
            flowOf(Result.success(JSON())).onEach { kotlinx.coroutines.delay(300) }
        }
        val serverDeleted = delete.withLatestFrom(input.deleteServer).map { server -> ServerManager.shared.removeServer(server = server) }
        serverDeleted.map { "deletedSuccessfully".localized }.onEach { showSnackbar.accept(it) }.launchIn(viewModelScope)
        val resetServer = input.resetServer.map { Triple(it.first, it.second, Client.shared.deviceToken.value) }.asObservable()
        resetServer.filter { (it.third?.count ?: 0) <= 0 }.map { "resetFailed2".localized }.onEach { showSnackbar.accept(it) }.launchIn(viewModelScope)
        resetServer.filter { (it.third?.count ?: 0) > 0 && it.first.key.count > 0 }.flatMapLatest { BarkApi.register(address = it.first.address, key = it.first.key, devicetoken = "deleted").request().filterResponseError() }.launchIn(viewModelScope)
        val serverReseted = resetServer.filter { (it.third?.count ?: 0) > 0 }.flatMapLatest { r ->
            val server = r.first
            val newKey = r.second
            val deviceToken = r.third!!
            BarkApi.register(address = server.address, key = newKey, devicetoken = deviceToken).request().filterResponseError()
        }.map { result ->
            when (val subject0 = result) {
                is Result.Success -> {
                    val json = subject0.value
                    return@map json["data", "key"].rawString()
                }
                is Result.Failure -> {
                    return@map null
                }
            }
        }
        val serverResetSuccess = serverReseted.mapNotNull { it }.withLatestFrom(input.resetServer) { newKey, r ->
            val server = r.first
            server.key = newKey
            ServerManager.shared.updateServerKey(server = server)
        }
        serverReseted.filter { it == null }.map { "resetFailed".localized }.onEach { showSnackbar.accept(it) }.launchIn(viewModelScope)
        val serverStateChanged = PublishRelay<Unit>()
        ServerManager.shared.servers.map { server ->
            BarkApi.ping(baseURL = server.address).request().filterResponseError().map { result ->
                when (val subject1 = result) {
                    is Result.Success -> {
                        this.serverStates[server.id] = true
                    }
                    is Result.Failure -> {
                        this.serverStates[server.id] = false
                    }
                }
            }
        }.merge().onEach { serverStateChanged.accept(Unit) }.launchIn(viewModelScope)
        val servers = merge(flowOf(Unit), serverDeleted, serverResetSuccess, input.setServerName.map { Unit }.asObservable(), serverStateChanged.asObservable()).map { listOf(SectionModel(model = "servers", items = ServerManager.shared.servers.map { ServerListTableViewCellViewModel(server = it, state = this.serverStates[it.id]) })) }.asDriver()
        input.selectServer.onEach { server ->
            ServerManager.shared.setCurrentServer(serverId = server.id)
            showSnackbar.accept("setSuccessfully".localized)
        }.launchIn(viewModelScope)
        return Output(servers = servers, showSnackbar = showSnackbar.asDriver(), copy = copy)
    }
}


package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class NewServerViewModel                          : androidx.lifecycle.ViewModel(), ViewModelType<NewServerViewModel.Input, NewServerViewModel.Output> {
    data class Input(val noticeClick: Driver<Unit>, val done: Driver<String>, val viewDidAppear: Driver<Unit>, val didScan: Driver<String>)
    data class Output(val showKeyboard: Driver<Boolean>, val notice: Driver<android.net.Uri>, val urlText: Driver<String>, val showSnackbar: Driver<String>, val pop: Driver<String>)
    var url: String = ""
    val pop = PublishRelay<String>()

    @OptIn(kotlinx.coroutines.ExperimentalCoroutinesApi::class) override fun transform(input: Input): Output {
        val showKeyboard = PublishRelay<Boolean>()
        val urlText = PublishRelay<String>()
        val showSnackbar = PublishRelay<String>()
        val notice = input.noticeClick.map { urlOrNull("deployUrl".localized)!! }.asDriver()
        input.viewDidAppear.map { "https://" }.asObservable().take(1).onEach { text ->
            showKeyboard.accept(true)
            urlText.accept(text)
        }.launchIn(viewModelScope)
        input.didScan.mapNotNull { text -> urlOrNull(text) }.onEach { url -> urlText.accept(url.toString()) }.launchIn(viewModelScope)
        input.done.asObservable().flatMapLatest { url ->
            showKeyboard.accept(false)
            if (urlOrNull(url) != null) {
                this.url = url
                return@flatMapLatest BarkApi.ping(baseURL = url).request().filterResponseError()
            } else {
                showSnackbar.accept("InvalidURL".localized)
                return@flatMapLatest emptyFlow()
            }
        }.onEach { response ->
            when (val subject0 = response) {
                is Result.Success -> {
                    val server = Server(address = this.url, key = "")
                    ServerManager.shared.addServer(server = server)
                    ServerManager.shared.setCurrentServer(serverId = server.id)
                    ServerManager.shared.syncAllServers()
                    this.pop.accept(urlOrNull(this.url)?.host ?: "")
                    showSnackbar.accept("AddedSuccessfully".localized)
                }
                is Result.Failure -> {
                    val error = subject0.error
                    showSnackbar.accept("${"InvalidServer".localized}${error.rawString()}")
                }
            }
        }.launchIn(viewModelScope)
        return Output(showKeyboard = showKeyboard.asDriver(), notice = notice, urlText = urlText.asDriver(), showSnackbar = showSnackbar.asDriver(), pop = pop.asDriver())
    }
}


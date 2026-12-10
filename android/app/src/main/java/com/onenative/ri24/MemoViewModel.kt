package com.onenative.ri24

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class MemoViewModel(private val dao: MemoDao) : ViewModel() {
    private val _pinnedCount = MutableStateFlow(0)
    val pinnedCount: StateFlow<Int> = _pinnedCount.asStateFlow()

    fun add(title: String) {
        viewModelScope.launch { dao.add(Memo(title = title)) }
    }

    fun togglePin(memo: Memo) {
        viewModelScope.launch {
            dao.update(memo.copy(pinned = !memo.pinned))
            _pinnedCount.value = dao.byPinned(true).size
        }
    }

    fun remove(memo: Memo) {
        viewModelScope.launch {
            dao.remove(memo)
            _pinnedCount.value = dao.byPinned(true).size
        }
    }
}

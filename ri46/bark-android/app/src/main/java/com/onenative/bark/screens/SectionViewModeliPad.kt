package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

data class SectionItem(val image: UIImage?, val title: String)

class SectionViewModel  : androidx.lifecycle.ViewModel(), ViewModelType<SectionViewModel.Input, SectionViewModel.Output> {
    class Input
    data class Output(val items: Observable<List<SectionModel<String, SectionItem>>>)
    fun initSectionItems(): Observable<List<SectionModel<String, SectionItem>>> {
        val sectionItems = listOf(SectionItem(image = UIImage(named = "baseline_gite_black_24pt"), title = "service".localized), SectionItem(image = Icon.history, title = "historyMessage".localized), SectionItem(image = UIImage(named = "baseline_manage_accounts_black_24pt"), title = "settings".localized))
        val section = listOf(SectionModel(model = "", items = sectionItems))
        return flowOf(section)
    }
    override fun transform(input: Input): Output {
        val sectionItems = initSectionItems()
        return Output(items = sectionItems)
    }
}


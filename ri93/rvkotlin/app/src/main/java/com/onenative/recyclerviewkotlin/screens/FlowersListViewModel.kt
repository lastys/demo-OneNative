package com.onenative.recyclerviewkotlin.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory

class FlowersListViewModel(
    private val dataSource: DataSource
) : ViewModel() {
    var flowersLiveData: Any? = null // Swift: val flowersLiveData: LiveData<[Flower]> = dataSource.getFlowerList()
    fun insertFlower(flowerName: String?, flowerDescription: String?) {
        TODO("port from Swift")
        // Swift:
        // guard let flowerName = flowerName, let flowerDescription = flowerDescription else {
        // return
        // }
        // let image = dataSource.getRandomFlowerImageAsset()
        // let newFlower = Flower(id: Int64.random(in: .min ... .max), name: flowerName, image: image, description: flowerDescription)
        // dataSource.addFlower(newFlower)
    }

    companion object {
        fun factory(dataSource: DataSource): ViewModelProvider.Factory = viewModelFactory {
            initializer { FlowersListViewModel(dataSource = dataSource) }
        }
    }
}

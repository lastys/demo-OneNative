package com.onenative.recyclerviewkotlin.screens

import androidx.lifecycle.LiveData
import androidx.lifecycle.MutableLiveData

class DataSource(resources: Resources) {
    val initialFlowerList: List<Flower> = flowerList(resources)
    val flowersLiveData: MutableLiveData<List<Flower>> = MutableLiveData(initialFlowerList)
    fun addFlower(flower: Flower) {
        val currentList = flowersLiveData.value
        if (currentList == null) {
            flowersLiveData.postValue(listOf(flower))
        } else {
            var updatedList = currentList!!
            updatedList = updatedList.toMutableList().apply { add(0, flower) }
            flowersLiveData.postValue(updatedList)
        }
    }
    fun removeFlower(flower: Flower) {
        val currentList = flowersLiveData.value
        if (currentList != null) {
            var updatedList = currentList!!
            updatedList = updatedList.filterNot { it == flower }
            flowersLiveData.postValue(updatedList)
        }
    }
    fun getFlowerForId(id: Long): Flower? {
        flowersLiveData.value?.let { flowers ->
            return flowers.firstOrNull { it.id == id}
        }
        return null
    }
    fun getFlowerList(): LiveData<List<Flower>> {
        return flowersLiveData
    }
    fun getRandomFlowerImageAsset(): String? {
        val randomNumber = initialFlowerList.indices.randomOrNull()!!
        return initialFlowerList[randomNumber].image
    }
    companion object {
        var INSTANCE: DataSource? = null
        fun getDataSource(resources: Resources): DataSource {
            return synchronized(DataSource::class) { 
                val newInstance = INSTANCE ?: DataSource(resources)
                INSTANCE = newInstance
                return newInstance
            }
        }
    }
}


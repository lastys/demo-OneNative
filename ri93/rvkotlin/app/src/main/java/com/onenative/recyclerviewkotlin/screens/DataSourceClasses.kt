package com.onenative.recyclerviewkotlin.screens

class DataSource(val initialFlowerList: List<Flower>, val flowersLiveData: MutableLiveData<List<Flower>>) {
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(resources: Resources) {
    //     self.initialFlowerList = flowerList(resources)
    //     self.flowersLiveData = MutableLiveData(initialFlowerList)
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ resources: Resources) {
    //     self.initialFlowerList = flowerList(resources)
    //     self.flowersLiveData = MutableLiveData(initialFlowerList)
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an array `insert`/`remove(at:)`. Original Swift:
    // func addFlower(_ flower: Flower) {
    //     let currentList = flowersLiveData.value
    //     if (currentList == nil) {
    //         flowersLiveData.postValue([flower])
    //     } else {
    //         var updatedList = currentList!
    //         updatedList.insert(flower, at: 0)
    //         flowersLiveData.postValue(updatedList)
    //     }
    // }
    fun addFlower(flower: Flower) {
        TODO("Port from Swift: addFlower")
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
    /** Swift's `==`. */
    private fun isEqualTo(rhs: DataSource): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is DataSource && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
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


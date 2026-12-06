package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'objectSchema'. Original Kotlin as generated:
// fun Object.toDictionary(): Map<String, Any> {
// var dicProps = mutableMapOf<String, Any>()
// this.objectSchema.properties.forEach() { property ->
// if (property.isArray) {
// var arr: MutableList<Map<String, Any>> = mutableListOf()
// for (obj in this.dynamicList(property.name)) {
// arr.add(obj.toDictionary())
// }
// dicProps[property.name] = arr as Any
// } else {
// run {
// val value = this[property.name] as? Object
// if (value != null) {
// dicProps[property.name] = value.toDictionary() as Any
// } else {
// run {
// val value = this[property.name] as? Date
// if (value != null) {
// dicProps[property.name] = Int64(value.timeIntervalSince1970) as Any
// } else {
// val value = this[property.name]
// dicProps[property.name] = value as Any
// }
// }
// }
// }
// }
// }
// return dicProps
// }
fun Object.toDictionary(): Map<String, Any> {
    TODO("Port from Swift: toDictionary")
}


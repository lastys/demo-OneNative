package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun RealmObject.toDictionary(): Map<String, Any> {
    var dicProps = mutableMapOf<String, Any>()
    this.objectSchema.properties.forEach() { property ->
        if (property.isArray) {
            var arr: MutableList<Map<String, Any>> = mutableListOf()
            for (obj in this.dynamicList(property.name)) {
                arr.add(obj.toDictionary())
            }
            dicProps[property.name] = arr.asAnyObject()
        } else {
            run {
                val value = this[property.name] as? RealmObject
                if (value != null) {
                    dicProps[property.name] = value.toDictionary().asAnyObject()
                } else {
                    run {
                        val value = this[property.name] as? Date
                        if (value != null) {
                            dicProps[property.name] = Int64(value.timeIntervalSince1970).asAnyObject()
                        } else {
                            val value = this[property.name]
                            dicProps[property.name] = value.asAnyObject()
                        }
                    }
                }
            }
        }
    }
    return dicProps
}


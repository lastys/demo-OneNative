package com.onenative.swiftuiforms.screens

class Persistence {
    val container: NSPersistentContainer = NSPersistentContainer.loaded(name = "Items")
    companion object {
        val shared = Persistence()
    }
}


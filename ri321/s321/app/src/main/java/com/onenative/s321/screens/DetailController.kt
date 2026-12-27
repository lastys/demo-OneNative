package com.onenative.s321.screens

interface DetailControllerDelegate {
    fun detailController(controller: DetailController, didPick: String)
    fun detailControllerDidCancel(controller: DetailController)
}


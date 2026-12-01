package com.example.ri17

import android.os.Bundle
import android.view.View
import androidx.appcompat.app.AppCompatActivity
import androidx.databinding.DataBindingUtil
import androidx.databinding.ObservableField
import androidx.lifecycle.MutableLiveData

class Profile(val title: ObservableField<String> = ObservableField("Hello")) {
    val count = MutableLiveData("5")
}

class ProfileActivity : AppCompatActivity() {
    private val profile = Profile()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val binding: ActivityProfileBinding = DataBindingUtil.setContentView(this, R.layout.activity_profile)
        binding.user = profile
        binding.lifecycleOwner = this
    }

    fun rename(view: View) {
        profile.title.set("Renamed")
    }

    fun resetCount(view: View) {
        profile.count.value = "0"
    }
}

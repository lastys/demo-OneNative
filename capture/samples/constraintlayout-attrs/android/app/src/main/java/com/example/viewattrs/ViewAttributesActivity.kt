package com.example.viewattrs

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity

class ViewAttributesActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.view_attributes)
        logFrames("ViewAttributes")
    }
}

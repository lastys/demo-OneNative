package com.example.viewattrs

import android.os.Bundle
import android.view.View
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class ViewAttributesActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.view_attributes)
        logFrames("ViewAttributes")
    }

    // ri-48: the onClick handler of "Go", translated to an @objc method of the UIKit controller.
    fun greet(view: View) {
        findViewById<TextView>(R.id.t2).text = "Tapped"
    }
}

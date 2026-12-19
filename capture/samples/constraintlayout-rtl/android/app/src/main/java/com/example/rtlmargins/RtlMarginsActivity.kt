package com.example.rtlmargins

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity

class RtlMarginsActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.rtl_margins)
        logFrames("RtlMargins")
    }
}

package com.example.viewattrs

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity

class ConstraintExample1Activity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.constraint_example_1)
        logFrames("ConstraintExample1")
    }
}

package com.example.ri19

import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.ViewModelProvider

class ActionsActivity : AppCompatActivity() {
    private lateinit var viewModel: ActionsViewModel

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_actions)
        viewModel = ViewModelProvider(this)[ActionsViewModel::class.java]
    }

    fun greet(view: View) {
        val name = binding.name.text.toString()
        var nickname: String? = null
        if (name.isNotEmpty()) {
            nickname = name
        }
        viewModel.record(name)
        binding.status.text = "Hi " + (nickname ?: "stranger")
    }

    fun showTime(view: View) {
        var seconds = 3600L
        seconds += 90L
        if (seconds > 3600L) {
            binding.status.text = "Over an hour: " + seconds
        } else {
            binding.status.text = "An hour or less"
        }
    }

    fun showPrice(view: View) {
        var price = 2.5
        price *= 4
        price += 1.5
        if (price > 10.0) {
            binding.status.text = "Over ten"
        } else {
            binding.status.text = "Ten or less"
        }
    }

    fun threeToasts(view: View) {
        Toast.makeText(this, "First", Toast.LENGTH_SHORT).show()
        Toast.makeText(this, "Second", Toast.LENGTH_SHORT).show()
        Toast.makeText(this, "Third", Toast.LENGTH_SHORT).show()
        binding.status.text = "Three toasts queued"
    }
}

package com.onenative.jetlagged.screens

import androidx.compose.ui.graphics.Color
enum class JetLaggedTheme {
    ;

    companion object {
        val extraColors: JetLaggedExtraColors = JetLaggedExtraColors(
        header = Color.adaptive(light = Yellow, dark = Red),
        cardBackground = Color.adaptive(light = White, dark = Black),
        bed = Color.adaptive(light = Lilac, dark = DarkLilac),
        sleep = Color.adaptive(light = MintGreen, dark = DarkMintGreen),
        wellness = Color.adaptive(light = LightBlue, dark = DarkBlue),
        heart = Color.adaptive(light = Coral, dark = DarkCoral),
        heartWave = listOf(Color.adaptive(light = Pink, dark = DarkPink), Color.adaptive(light = Purple, dark = DarkPurple), Color.adaptive(light = Green, dark = DarkGreen)),
        heartWaveBackground = Color.adaptive(light = Coral.copy(alpha = 0.2f), dark = DarkCoral.copy(alpha = 0.4f)),
        sleepChartPrimary = Color.adaptive(light = Yellow, dark = Red),
        sleepChartSecondary = Color.adaptive(light = YellowVariant, dark = RedVariant),
        sleepAwake = Color.adaptive(light = SleepAwake, dark = SleepAwakeDark),
        sleepRem = Color.adaptive(light = SleepRem, dark = SleepRemDark),
        sleepLight = Color.adaptive(light = SleepLight, dark = SleepLightDark),
        sleepDeep = Color.adaptive(light = SleepDeep, dark = SleepDeepDark)
    )
    }
}


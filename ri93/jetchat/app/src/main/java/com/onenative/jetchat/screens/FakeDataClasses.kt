package com.onenative.jetchat.screens

enum class EMOJIS {
    ;

    companion object {
        val EMOJI_PINK_HEART: String = "\uD83E\uDE77"
        val EMOJI_MELTING: String = "\uD83E\uDEE0"
        val EMOJI_CLOUDS: String = "\uD83D\uDE36\u200D\uD83C\uDF2B️"
        val EMOJI_FLAMINGO: String = "\uD83E\uDDA9"
        val EMOJI_POINTS: String = " \uD83D\uDC49"
    }
}

val colleagueProfile = ProfileScreenState(
    userId = "12345",
    photo = "android_profile_pic",
    name = "Taylor Brooks",
    status = "Away",
    displayName = "taylor",
    position = "Senior Android Dev at Openlane",
    twitter = "twitter.com/taylorbrookscodes",
    timeZone = "12:25 AM local time (Eastern Daylight Time)",
    commonChannels = "2",
)
val exampleUiState by lazy { ConversationUiState(
    channelName = "#composers",
    channelMembers = 42,
    initialMessages = initialMessages,
) }
val initialMessages = listOf(Message(author = "me", content = "Check it out!", timestamp = "8:07 PM"), Message(author = "Taylor Brooks", content = "Here's a demo of the new blur regions feature in action! 🎥", timestamp = "8:06 PM", videoUri = "asset:///delightful_tips.mp4"), Message(author = "me", content = "Thank you!${EMOJIS.EMOJI_PINK_HEART}", timestamp = "8:06 PM", image = "sticker"), Message(author = "Taylor Brooks", content = "You can use all the same stuff", timestamp = "8:05 PM"), Message(author = "Taylor Brooks", content = "@aliconors Take a look at the `Flow.collectAsStateWithLifecycle()` APIs", timestamp = "8:05 PM"), Message(author = "John Glenn", content = "Compose newbie as well ${EMOJIS.EMOJI_FLAMINGO}, have you looked at the JetNews sample? " +
            "Most blog posts end up out of date pretty fast but this sample is always up to " +
            "date and deals with async data loading (it's faked but the same idea " +
            "applies) ${EMOJIS.EMOJI_POINTS} https://goo.gle/jetnews", timestamp = "8:04 PM"), Message(author = "me", content = "Compose newbie: I’ve scourged the internet for tutorials about async data " +
            "loading but haven’t found any good ones ${EMOJIS.EMOJI_MELTING} ${EMOJIS.EMOJI_CLOUDS}. " +
            "What’s the recommended way to load async data and emit composable widgets?", timestamp = "8:03 PM"), Message(author = "Shangeeth Sivan", content = "Does anyone know about Glance Widgets its the new way to build widgets in Android!", timestamp = "8:08 PM"), Message(author = "Taylor Brooks", content = "Wow! I never knew about Glance Widgets when was this added to the android ecosystem", timestamp = "8:10 PM"), Message(author = "John Glenn", content = "Yeah its seems to be pretty new!", timestamp = "8:12 PM"), Message(author = "me", content = "Speaking of sweets, check out the cupcakes from the Android release party! 🧁", timestamp = "8:15 PM", image = "cupcake"), Message(author = "Taylor Brooks", content = "Those look amazing! Reminds me of the classic Donut days 🍩", timestamp = "8:16 PM", image = "donut"), Message(author = "John Glenn", content = "Donut (1.6) was iconic! But Eclair brought live wallpapers and turn-by-turn navigation 🗺️", timestamp = "8:18 PM", image = "eclair"), Message(author = "Shangeeth Sivan", content = "Froyo was a massive leap forward with JIT compilation ⚡", timestamp = "8:20 PM", image = "froyo"), Message(author = "me", content = "And who could forget the gingerbread man statue on the Google lawn? 🍪", timestamp = "8:22 PM", image = "gingerbread"), Message(author = "Taylor Brooks", content = "Honeycomb 3.0 was dedicated entirely to tablets! Check out this statue 🐝", timestamp = "8:25 PM", image = "honeycomb"), Message(author = "John Glenn", content = "Ice Cream Sandwich (4.0) unified phones and tablets with Holo design! 🍦🥪", timestamp = "8:27 PM", image = "ice_cream_sandwich"), Message(author = "Shangeeth Sivan", content = "Jelly Bean introduced Project Butter to guarantee smooth 60fps animations 🧈", timestamp = "8:30 PM", image = "jelly_bean"), Message(author = "me", content = "Have a break, have a KitKat! 🍫 Translucent system bars started right here.", timestamp = "8:32 PM", image = "kitkat"), Message(author = "Taylor Brooks", content = "Lollipop (5.0) brought Material Design 1.0 into the world! Look at this statue 🍭", timestamp = "8:35 PM", image = "lollipop"), Message(author = "John Glenn", content = "Marshmallow (6.0) added runtime permissions and Doze battery mode ☁️", timestamp = "8:38 PM", image = "marshmallow"), Message(author = "Shangeeth Sivan", content = "Nougat (7.0) gave us multi-window split screen and Vulkan graphics support! 📱", timestamp = "8:40 PM", image = "nougat"), Message(author = "me", content = "Oreo was one of the coolest statues at the Googleplex 🍪", timestamp = "8:42 PM", image = "oreo"), Message(author = "Taylor Brooks", content = "And Pie (9.0) with gesture navigation and adaptive battery 🥧", timestamp = "8:45 PM", image = "pie"), Message(author = "John Glenn", content = "Homemade apple pie from the team potluck today! 🍎🥧", timestamp = "8:48 PM", image = "apple_pie"), Message(author = "Shangeeth Sivan", content = "Micro-kitchen is fully restocked for the hackathon! 🥨", timestamp = "8:50 PM", image = "pretzels"), Message(author = "me", content = "Smoothie break before the design review 🍓🥝", timestamp = "8:52 PM", image = "smoothies"), Message(author = "Taylor Brooks", content = "Fresh fruit delivered to building 43! 🍇🍎", timestamp = "8:55 PM", image = "fruit"), Message(author = "John Glenn", content = "Cheese board ready for the I/O watch party 🧀", timestamp = "8:58 PM", image = "cheese"), Message(author = "Shangeeth Sivan", content = "Got chips and salsa too! 🥑", timestamp = "9:00 PM", image = "chips"), Message(author = "me", content = "Popcorn is popping for the amphitheater demo 🍿", timestamp = "9:02 PM", image = "popcorn"), Message(author = "Taylor Brooks", content = "Apple chips for the healthy snackers 🍏", timestamp = "9:05 PM", image = "apple_chips"), Message(author = "John Glenn", content = "Fresh almonds too! 🌰", timestamp = "9:08 PM", image = "almonds"), Message(author = "Shangeeth Sivan", content = "Apple juice is chilled in the fridge 🧃", timestamp = "9:10 PM", image = "apple_juice"), Message(author = "me", content = "Desserts galore! This team definitely loves Android snacks 🎉", timestamp = "9:15 PM", image = "desserts"))
val meProfile = ProfileScreenState(
    userId = "me",
    photo = "android_profile_pic",
    name = "Ali Conors",
    status = "Online",
    displayName = "aliconors",
    position = "Senior Android Dev at Yearin\nGoogle Developer Expert",
    twitter = "twitter.com/aliconors",
    timeZone = "In your timezone",
    commonChannels = null,
)


package com.onenative.jetchat.screens

import androidx.compose.ui.text.AnnotatedString

data class Message(val author: String, val content: String, val timestamp: String, val image: String? = null, val authorImage: String, val videoUri: String? = null, val id: String, val isLiked: Boolean, val annotatedContent: AnnotatedString? = null) {
    constructor(author: String, content: String, timestamp: String, image: String? = null, authorImage: String? = null, videoUri: String? = null, id: String? = null, isLiked: Boolean = false, annotatedContent: AnnotatedString? = null) : this(author = author, content = content, timestamp = timestamp, image = image, authorImage = authorImage ?: (if (author == "me") "ali" else "someone_else"), videoUri = videoUri, id = id ?: ("${author}-${timestamp}-${content}"), isLiked = isLiked, annotatedContent = annotatedContent)
}


import Foundation

struct Message {
    let author: String
    let content: String
    let timestamp: String
    var image: String?
    var authorImage: String
    var videoUri: String?
    var id: String
    var isLiked: Bool
    var annotatedContent: AnnotatedString?

    init(author: String, content: String, timestamp: String, image: String? = nil, authorImage: String? = nil, videoUri: String? = nil, id: String? = nil, isLiked: Bool = false, annotatedContent: AnnotatedString? = nil) {
        self.author = author
        self.content = content
        self.timestamp = timestamp
        self.image = image
        self.authorImage = authorImage ?? (author == "me" ? "ali" : "someone_else")
        self.videoUri = videoUri
        self.id = id ?? ("\(author)-\(timestamp)-\(content)")
        self.isLiked = isLiked
        self.annotatedContent = annotatedContent
    }
}


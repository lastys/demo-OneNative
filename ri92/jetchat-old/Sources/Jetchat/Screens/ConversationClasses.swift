import Foundation

import SwiftUI

struct ChannelNameBar: View {
    @State private var functionalityNotAvailablePopupShown = false
    var channelName: String
    var channelMembers: Int
    var scrollBehavior: TopAppBarScrollBehavior? = nil
    var onNavIconPressed: () -> () = { }

    var body: some View {
        VStack {
            if functionalityNotAvailablePopupShown {
                FunctionalityNotAvailablePopupView {
                    functionalityNotAvailablePopupShown = false
                }
            }
            JetchatAppBarView(scrollBehavior: scrollBehavior, onNavIconPressed: onNavIconPressed, title: {
                    let navDrawerDescription = OneNativeStrings.string("navigation_drawer_open")
                    VStack(alignment: .leading, spacing: 0) {
                        Text(channelName.removePrefix("#"))
                            .font(.headline)
                            .fontWeight(Font.Weight.bold)
                            .foregroundColor(Color.primary)
                        Spacer()
                            .frame(height: 4)
                        HStack(alignment: .center, spacing: (-4)) {
                            Image("ali")
                                .resizable()
                                .scaledToFill()
                                .accessibilityLabel("Ali Conors")
                                .frame(width: 24, height: 24)
                                .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 1))
                                .clipShape(Circle())
                                .clipped()
                            Image("someone_else")
                                .resizable()
                                .scaledToFill()
                                .accessibilityLabel("Taylor Brooks")
                                .frame(width: 24, height: 24)
                                .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 1))
                                .clipShape(Circle())
                                .clipped()
                            Image("placeholder")
                                .resizable()
                                .scaledToFill()
                                .accessibilityLabel("John Glenn")
                                .frame(width: 24, height: 24)
                                .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 1))
                                .clipShape(Circle())
                                .clipped()
                        }
                    }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .accessibilityLabel(navDrawerDescription)
                        .background(Color(.systemBackground).opacity(0.65))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }, actions: {
                    FilledIconButton(onClick: { functionalityNotAvailablePopupShown = true }, colors: IconButtonDefaults.filledIconButtonColors(
                    containerColor: Color.accentColor,
                    contentColor: Color.white,
                )) {
                        Image("ic_search")
                            .renderingMode(.template)
                            .accessibilityLabel(OneNativeStrings.string("search"))
                            .frame(width: 20, height: 20)
                    }
                        .frame(width: 40, height: 40)
                    Spacer()
                        .frame(width: 8)
                    FilledIconButton(onClick: { functionalityNotAvailablePopupShown = true }, colors: IconButtonDefaults.filledIconButtonColors(
                    containerColor: Color.accentColor,
                    contentColor: Color.white,
                )) {
                        Image("ic_info")
                            .renderingMode(.template)
                            .accessibilityLabel(OneNativeStrings.string("info"))
                            .frame(width: 20, height: 20)
                    }
                        .frame(width: 40, height: 40)
                    Spacer()
                        .frame(width: 8)
                }, navigationIcon: {})
                // declined (no iOS form): `.backdropBlur(`
                // .backdropBlur(fallbackColor: Color(.systemBackground).opacity(0.5), elevation: 0, spec: BlurRadiusSpec.verticalGradient(
                // [
                // BlurStop(0.5, 32),
                // BlurStop(1, 0),
                // ],
                // ))
        }
    }
}

import SwiftUI

struct MessageView: View {
    var onAuthorClick: (String) -> ()
    var msg: Message
    var isUserMe: Bool
    var isFirstMessageByAuthor: Bool
    var isLastMessageByAuthor: Bool
    var onVideoClick: (_ videoUri: String, _ messageText: String) -> () = { _, _ in }
    var onLikeToggled: (_ messageId: String) -> () = { _ in }

    var body: some View {
        let borderColor = isUserMe ? Color.accentColor : MaterialTheme.colorScheme.tertiary
        VStack(alignment: .leading, spacing: 0) {
            if !isUserMe && isLastMessageByAuthor {
                AuthorNameTimestamp(msg: msg, onAuthorClick: onAuthorClick)
                    .padding(.leading, 16)
                    .padding(.bottom, 6)
            }
            HStack(alignment: .top, spacing: 0) {
                if !isUserMe {
                    if isLastMessageByAuthor {
                        AuthorAvatar(authorImage: msg.authorImage, authorName: msg.author, borderColor: borderColor, onAuthorClick: onAuthorClick)
                    }
                    else {
                        Spacer()
                            .frame(width: 74)
                    }
                }
                AuthorAndTextMessage(msg: msg, isUserMe: isUserMe, isFirstMessageByAuthor: isFirstMessageByAuthor, isLastMessageByAuthor: isLastMessageByAuthor, authorClicked: onAuthorClick, onVideoClick: onVideoClick, onLikeToggled: onLikeToggled)
                    .frame(maxWidth: .infinity)
                    .padding(.leading, (isUserMe ? 16 : 0))
                    .padding(.trailing, (isUserMe ? 0 : 16))
                if isUserMe {
                    if isLastMessageByAuthor {
                        AuthorAvatar(authorImage: msg.authorImage, authorName: msg.author, borderColor: borderColor, onAuthorClick: onAuthorClick)
                    }
                    else {
                        Spacer()
                            .frame(width: 74)
                    }
                }
            }
                .frame(maxWidth: .infinity, alignment: .leading)
        }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

import SwiftUI

struct Messages: View {
    @State private var jumpToBottomButtonEnabled: Bool = false
    var messages: [Message]
    var navigateToProfile: (String) -> ()
    var scrollState: LazyListState
    var contentPadding: EdgeInsets = EdgeInsets()
    var onVideoClick: (_ videoUri: String, _ messageText: String) -> () = { _, _ in }
    var onMessageLikeToggled: (_ messageId: String) -> () = { _ in }

    var body: some View {
        ZStack(alignment: .topLeading) {
            let authorMe = OneNativeStrings.string("author_me")
            List {
                Group {
                    ForEach(messages.indices, id: \.self) { index in
                        let prevAuthor = messages.getOrNull(index - 1)?.author
                        let nextAuthor = messages.getOrNull(index + 1)?.author
                        let content = messages[index]
                        let isFirstMessageByAuthor = prevAuthor != content.author
                        let isLastMessageByAuthor = nextAuthor != content.author
                        if index == messages.count - 1 {
                            DayHeader(dayString: "20 Aug")
                        }
                        else {
                            if index == 2 {
                                DayHeader(dayString: "Today")
                            }
                        }
                        MessageView(onAuthorClick: { name in navigateToProfile(name) }, msg: content, isUserMe: content.author == authorMe, isFirstMessageByAuthor: isFirstMessageByAuthor, isLastMessageByAuthor: isLastMessageByAuthor, onVideoClick: onVideoClick, onLikeToggled: onMessageLikeToggled)
                    }
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
                .accessibilityIdentifier(ConversationTestTag)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            JumpToBottomView(enabled: jumpToBottomButtonEnabled, onClicked: {
                Task {
                    scrollState.animateScrollToItem(0)
                }
            })
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                .padding(.bottom, contentPadding.bottom)
        }
    }
}

import SwiftUI

struct AuthorAndTextMessage: View {
    var msg: Message
    var isUserMe: Bool
    var isFirstMessageByAuthor: Bool
    var isLastMessageByAuthor: Bool
    var authorClicked: (String) -> ()
    var onVideoClick: (_ videoUri: String, _ messageText: String) -> () = { _, _ in }
    var onLikeToggled: (_ messageId: String) -> () = { _ in }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ChatItemBubble(message: msg, isUserMe: isUserMe, authorClicked: authorClicked, onVideoClick: onVideoClick, onLikeToggled: onLikeToggled)
            if isFirstMessageByAuthor {
                Spacer()
                    .frame(height: 8)
            }
            else {
                Spacer()
                    .frame(height: 4)
            }
        }
    }
}

import SwiftUI

struct AuthorAvatar: View {
    var authorImage: String
    var authorName: String
    var borderColor: Color
    var onAuthorClick: (String) -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Image(authorImage)
                .resizable()
                .scaledToFill()
                .frame(width: 42, height: 42)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 3))
                .overlay(Circle().stroke(borderColor, lineWidth: 2))
                .padding(.horizontal, 16)
                .contentShape(Rectangle())
                .onTapGesture { onAuthorClick(authorName) }
                .clipped()
        }
    }
}

import SwiftUI

struct AuthorNameTimestamp: View {
    var msg: Message
    var onAuthorClick: (String) -> () = { _ in }

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Text(msg.author)
                .font(.callout)
                .foregroundColor(Color.accentColor)
            Spacer()
                .frame(width: 8)
            Text(msg.timestamp)
                .font(.footnote)
                .foregroundColor(MaterialTheme.colorScheme.onSecondaryContainer)
        }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(MaterialTheme.colorScheme.secondaryContainer)
            .onTapGesture { onAuthorClick(msg.author)  }
            .cornerRadius(24)
            .accessibilityElement(children: .combine)
            .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

import SwiftUI

struct DayHeader: View {
    var dayString: String

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            DayHeaderLine()
            Text(dayString)
                .padding(.horizontal, 16)
                .font(MaterialTheme.typography.labelMedium.copy(
                fontWeight: Font.Weight.semibold,
            ))
                .foregroundColor(Color.primary)
            DayHeaderLine()
        }
            .frame(minHeight: 24)
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
    }
}

let ConversationTestTag: String = "ConversationTestTag"

import SwiftUI

struct ChatItemBubble: View {
    var message: Message
    var isUserMe: Bool
    var authorClicked: (String) -> ()
    var onVideoClick: (_ videoUri: String, _ messageText: String) -> () = { _, _ in }
    var onLikeToggled: (_ messageId: String) -> () = { _ in }
    @State private var motionsEnd = Date.distantPast
    @State private var likeProgressMotion = OneNativeMotion(.tween(duration: 0.35, delay: 0, easing: (0.4, 0, 0.2, 1)), threshold: 0.01)

    var body: some View {
        let isLiked = message.isLiked
        let backgroundBubbleColor = isUserMe ? MaterialTheme.colorScheme.inversePrimary : MaterialTheme.colorScheme.primaryContainer
        let likeProgressTarget: CGFloat = isLiked ? 1 : 0
        TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
            let now = Date()
            let likeProgress: CGFloat = CGFloat(likeProgressMotion.current(at: now, target: Double(likeProgressTarget)))
            VStack(alignment: .leading, spacing: 0) {
                let hasText = message.content.isNotBlank() || (message.image == nil && message.videoUri == nil)
                if hasText {
                    ZStack(alignment: .topLeading) {
                        ClickableMessage(message: message, authorClicked: authorClicked)
                    }
                        .background(isLiked ? Color.clear : backgroundBubbleColor)
                        /* declined (no iOS form): .graphicsLayer({ val scale = if (isLiked) 1f + LikeBounceScale * sin(PI.toFloat() * likeProgress) else 1f scaleX = scale scaleY = scale // Grow away from the avatar, anchored at the bubble's pointed corner. transformOrigin = TransformOrigin(pivotFractionX = if (isUserMe) 1f else 0f, pivotFractionY = 0f) }) */
                        .onTapGesture(count: 2, perform: { toggleLiked() })
                }
                // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                // .image?.let { imageRes ->
                //             if (hasText) {
                //                 Spacer(modifier = Modifier.height(4.dp))
                //             }
                //             val painter = painterResource(imageRes)
                //             val intrinsicSize = painter.intrinsicSize
                //             val aspectRatio = if (intrinsicSize.width > 0f && intrinsicSize.height > 0f) {
                //                 intrinsicSize.width / intrinsicSize.height
                //             } else {
                //                 1f
                //             }
                //             Surface(
                //                 color = if (isLiked) Color.Transparent else backgroundBubbleColor,
                //                 shape = bubbleShape,
                //                 border = bubbleBorder,
                //                 modifier = Modifier.pointerInput(Unit) {
                //                     detectTapGestures(onDoubleTap = { toggleLiked() })
                //                 },
                //             ) {
                //                 Box(
                //                     // Animates the 8dp frame that reveals the heart mesh around a liked image.
                //                     modifier = Modifier
                //                         .animateContentSize()
                //                         .then(
                //                             if (heartMeshPainter != null) {
                //                                 Modifier
                //                                     .background(MaterialTheme.colorScheme.surface)
                //                                     .paint(heartMeshPainter, contentScale = ContentScale.FillBounds)
                //                             } else {
                //                                 Modifier
                //                             },
                //                         ),
                //                 ) {
                //                     Image(
                //                         painter = painter,
                //                         contentScale = ContentScale.Crop,
                //                         modifier = Modifier
                //                             .padding(if (isLiked) 8.dp else 0.dp)
                //                             .sizeIn(maxWidth = 240.dp, maxHeight = 260.dp)
                //                             .aspectRatio(aspectRatio, matchHeightConstraintsFirst = aspectRatio < 1f)
                //                             .clip(bubbleShape),
                //                         contentDescription = stringResource(id = R.string.attached_image),
                //                     )
                //                 }
                //             }
                //         }
                // 
                //         message.videoUri?.let { videoUri ->
                //             if (hasText || message.image != null) {
                //                 Spacer(modifier = Modifier.height(4.dp))
                //             }
                //             Surface(
                //                 color = if (isLiked) Color.Transparent else backgroundBubbleColor,
                //                 shape = bubbleShape,
                //                 border = bubbleBorder,
                //                 modifier = Modifier.pointerInput(Unit) {
                //                     detectTapGestures(onDoubleTap = { toggleLiked() })
                //                 },
                //             ) {
                //                 Box(
                //                     // Animates the 8dp frame that reveals the heart mesh around a liked video.
                //                     modifier = Modifier
                //                         .animateContentSize()
                //                         .then(
                //                             if (heartMeshPainter != null) {
                //                                 Modifier
                //                                     .background(MaterialTheme.colorScheme.surface)
                //                                     .paint(heartMeshPainter, contentScale = ContentScale.FillBounds)
                //                             } else {
                //                                 Modifier
                //                             },
                //                         ),
                //                 ) {
                //                     VideoThumbnail(
                //                         videoUri = videoUri,
                //                         onClick = { onVideoClick(videoUri, message.content) },
                //                         shape = bubbleShape,
                //                         modifier = Modifier
                //                             .padding(if (isLiked) 8.dp else 0.dp)
                //                             .widthIn(max = 260.dp)
                //                             .fillMaxWidth()
                //                             .height(200.dp)
                //                             .clip(bubbleShape),
                //                     )
                //                 }
                //             }
                //         }
                // 
                //         // Liked reaction badge attached to bubble corner
                //         this@Column.AnimatedVisibility(
                //             visible = isLiked,
                // 
                //             enter = expandVertically(expandFrom = Alignment.Top, clip = false) +
                //                 scaleIn(spring(dampingRatio = Spring.DampingRatioMediumBouncy)) +
                //                 fadeIn(),
                //             exit = shrinkVertically(shrinkTowards = Alignment.Top, clip = false) + scaleOut() + fadeOut(),
                //             modifier = Modifier
                //                 .align(Alignment.End)
                //                 .offset(y = (-8).dp)
                //                 .padding(end = 4.dp),
                //         ) {
                //             val badgeShape = RoundedCornerShape(12.dp)
                //             Text(
                //                 text = "❤️",
                //                 fontSize = 12.sp,
                //                 modifier = Modifier
                //                     .border(1.dp, MaterialTheme.colorScheme.onSurface.copy(alpha = 0.15f), badgeShape)
                //                     .background(MaterialTheme.colorScheme.surface, badgeShape)
                //                     .padding(horizontal = 6.dp, vertical = 2.dp),
                //             )
                //         }
                EmptyView()
            }
        }
        .onAppear {
            likeProgressMotion.seed(Double(likeProgressTarget))
        }
        .onChange(of: likeProgressTarget) { target in
            likeProgressMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, likeProgressMotion.end)
        }
        .task(id: motionsEnd) {
            // Pauses the timeline once every motion is settled: the body reads motionsEnd.
            let wait = motionsEnd.timeIntervalSinceNow
            guard wait > 0 else { return }
            try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
            if !Task.isCancelled { motionsEnd = .distantPast }
        }
    }

    private func toggleLiked() {
        UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                onLikeToggled(message.id)
    }

    /// remaining-issues 28: one Compose animated number, frame by frame. A change of its target starts the curve again from the current value and, for a spring, the
    /// current velocity, as Compose's Animatable does; `end` is when it is settled (a spring within Compose's visibility threshold).
    private struct OneNativeMotion {
        enum Curve {
            case spring(stiffness: Double, damping: Double)
            case tween(duration: Double, delay: Double, easing: (Double, Double, Double, Double)?)
        }

        let curve: Curve
        let threshold: Double
        private var from = 0.0
        private var to = 0.0
        private var velocity = 0.0
        private var start = Date.distantPast
        private var seeded = false
        private(set) var end = Date.distantPast

        init(_ curve: Curve, threshold: Double) {
            self.curve = curve
            self.threshold = threshold
        }

        /// The value at `date`; before the target first changes, the target itself.
        func current(at date: Date, target: Double) -> Double {
            seeded ? state(at: date).value : target
        }

        mutating func seed(_ value: Double) {
            guard !seeded else { return }
            from = value
            to = value
            seeded = true
        }

        mutating func retarget(to target: Double, at date: Date) {
            let current = seeded ? state(at: date) : (value: target, velocity: 0.0)
            from = current.value
            velocity = current.velocity
            to = target
            start = date
            seeded = true
            end = date.addingTimeInterval(settleTime())
        }

        func state(at date: Date) -> (value: Double, velocity: Double) {
            if date >= end { return (to, 0) }
            let t = max(0, date.timeIntervalSince(start))
            switch curve {
            case let .tween(duration, delay, easing):
                let p = min(1, max(0, (t - delay) / max(duration, 0.000_001)))
                let eased = easing.map { OneNativeMotion.ease(p, $0) } ?? p
                return (from + (to - from) * eased, 0)
            case let .spring(stiffness, damping):
                let s = OneNativeMotion.spring(x0: from - to, v0: velocity, stiffness: stiffness, damping: damping, t: t)
                return (to + s.x, s.v)
            }
        }

        /// Displacement and velocity of a mass-1 spring after `t` seconds: the closed form of each damping case, as Compose's SpringSimulation.
        static func spring(x0: Double, v0: Double, stiffness: Double, damping: Double, t: Double) -> (x: Double, v: Double) {
            let w0 = stiffness.squareRoot()
            let zeta = damping / (2 * w0)
            if zeta < 1 - 1e-9 {
                let wd = w0 * (1 - zeta * zeta).squareRoot()
                let b = (v0 + zeta * w0 * x0) / wd
                let decay = exp(-zeta * w0 * t)
                let c = cos(wd * t)
                let s = sin(wd * t)
                return (decay * (x0 * c + b * s), decay * ((b * wd - zeta * w0 * x0) * c - (x0 * wd + zeta * w0 * b) * s))
            } else if zeta <= 1 + 1e-9 {
                let decay = exp(-w0 * t)
                let b = v0 + w0 * x0
                return ((x0 + b * t) * decay, (b - w0 * (x0 + b * t)) * decay)
            } else {
                let root = (zeta * zeta - 1).squareRoot()
                let r1 = -w0 * (zeta - root)
                let r2 = -w0 * (zeta + root)
                let c2 = (v0 - r1 * x0) / (r2 - r1)
                let c1 = x0 - c2
                return (c1 * exp(r1 * t) + c2 * exp(r2 * t), c1 * r1 * exp(r1 * t) + c2 * r2 * exp(r2 * t))
            }
        }

        /// Compose's CubicBezierEasing: y at x, x solved by bisection.
        static func ease(_ x: Double, _ points: (Double, Double, Double, Double)) -> Double {
            func curve(_ t: Double, _ a: Double, _ b: Double) -> Double {
                let u = 1 - t
                return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t
            }
            var low = 0.0
            var high = 1.0
            for _ in 0..<32 {
                let mid = (low + high) / 2
                if curve(mid, points.0, points.2) < x { low = mid } else { high = mid }
            }
            return curve((low + high) / 2, points.1, points.3)
        }

        /// When a tween is done, or a spring's displacement and velocity are both within the threshold (searched in steps of 1/240 s, up to 30 s).
        private func settleTime() -> TimeInterval {
            switch curve {
            case let .tween(duration, delay, _):
                return duration + delay
            case let .spring(stiffness, damping):
                var t = 0.0
                while t < 30 {
                    let s = OneNativeMotion.spring(x0: from - to, v0: velocity, stiffness: stiffness, damping: damping, t: t)
                    if abs(s.x) < threshold && abs(s.v) < threshold { return t }
                    t += 1.0 / 240
                }
                return 30
            }
        }
    }
}

import SwiftUI

struct DayHeaderLine: View {
    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Divider()
                .frame(maxWidth: .infinity)
                .foregroundColor(Color(.separator).opacity(0.45))
        }
    }
}

import SwiftUI

struct ClickableMessage: View {
    var message: Message
    var authorClicked: (String) -> ()

    var body: some View {
        let styledMessage = message.content
        Text(styledMessage)
            .font(MaterialTheme.typography.bodyLarge.copy(
            color: Color.primary,
        ))
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
    }
}


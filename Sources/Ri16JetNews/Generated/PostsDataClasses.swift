import Foundation

let publication = Publication(name: "Android Developers", logoUrl: "https://cdn-images-1.medium.com/max/258/1*u7oZc2_5mrkcFaxkXEyfYA@2x.png")

let posts: PostsFeed = PostsFeed(
        highlightedPost: post6,
        recommendedPosts: [post1, post2, post3],
        popularPosts: [
            post5,
            { var copy = $0; copy.id = "post6"; return copy }(post1),
            { var copy = $0; copy.id = "post7"; return copy }(post2),
        ],
        recentPosts: [
            post6,
            { var copy = $0; copy.id = "post8"; return copy }(post3),
            { var copy = $0; copy.id = "post9"; return copy }(post4),
            { var copy = $0; copy.id = "post10"; return copy }(post5),
        ],
    )

let post1 = Post(
    id: "dc523f0ed25c",
    title: "A Little Thing about Android Module Paths",
    subtitle: "How to configure your module paths, instead of using Gradle’s default.",
    url: "https://medium.com/androiddevelopers/gradle-path-configuration-dc523f0ed25c",
    publication: publication,
    metadata: Metadata(
        author: pietro,
        date: "August 02",
        readTimeMinutes: 1,
    ),
    paragraphs: paragraphsPost1,
    imageId: "post_1",
    imageThumbId: "post_1_thumb",
)

let post2 = Post(
    id: "7446d8dfd7dc",
    title: "Dagger in Kotlin: Gotchas and Optimizations",
    subtitle: "Use Dagger in Kotlin! This article includes best practices to optimize your build time and gotchas you might encounter.",
    url: "https://medium.com/androiddevelopers/dagger-in-kotlin-gotchas-and-optimizations-7446d8dfd7dc",
    publication: publication,
    metadata: Metadata(
        author: manuel,
        date: "July 30",
        readTimeMinutes: 3,
    ),
    paragraphs: paragraphsPost2,
    imageId: "post_2",
    imageThumbId: "post_2_thumb",
)

let post3 = Post(
    id: "ac552dcc1741",
    title: "From Java Programming Language to Kotlin — the idiomatic way",
    subtitle: "Learn how to get started converting Java Programming Language code to Kotlin, making it more idiomatic and avoid common pitfalls, by…",
    url: "https://medium.com/androiddevelopers/from-java-programming-language-to-kotlin-the-idiomatic-way-ac552dcc1741",
    publication: publication,
    metadata: Metadata(
        author: florina,
        date: "July 09",
        readTimeMinutes: 1,
    ),
    paragraphs: paragraphsPost3,
    imageId: "post_3",
    imageThumbId: "post_3_thumb",
)

let post4 = Post(
    id: "84eb677660d9",
    title: "Locale changes and the AndroidViewModel antipattern",
    subtitle: "TL;DR: Expose resource IDs from ViewModels to avoid showing obsolete data.",
    url: "https://medium.com/androiddevelopers/locale-changes-and-the-androidviewmodel-antipattern-84eb677660d9",
    publication: publication,
    metadata: Metadata(
        author: jose,
        date: "April 02",
        readTimeMinutes: 1,
    ),
    paragraphs: paragraphsPost4,
    imageId: "post_4",
    imageThumbId: "post_4_thumb",
)

let post5 = Post(
    id: "55db18283aca",
    title: "Collections and sequences in Kotlin",
    subtitle: "Working with collections is a common task and the Kotlin Standard Library offers many great utility functions. It also offers two ways of…",
    url: "https://medium.com/androiddevelopers/collections-and-sequences-in-kotlin-55db18283aca",
    publication: publication,
    metadata: Metadata(
        author: florina,
        date: "July 24",
        readTimeMinutes: 4,
    ),
    paragraphs: paragraphsPost5,
    imageId: "post_5",
    imageThumbId: "post_5_thumb",
)

let post6 = Post(
    id: "55db18283ac0",
    title: "Redesigning the Android Studio Logo",
    subtitle: "A case study offering a comprehensive overview of the design journey of the Android Studio product logo.",
    url: "https://android-developers.googleblog.com/2023/05/redesigning-android-studio-logo.html",
    publication: publication,
    metadata: Metadata(
        author: androidstudioteam,
        date: "May 10",
        readTimeMinutes: 5,
    ),
    paragraphs: paragraphsPost6,
    imageId: "post_6",
    imageThumbId: "post_6_thumb",
)

let androidstudioteam = PostAuthor(name: "Android Studio Team", url: "https://twitter.com/androidstudio")

let florina = PostAuthor(name: "Florina Muntenescu", url: "https://medium.com/@florina.muntenescu")

let jose = PostAuthor(name: "Jose Alcérreca", url: "https://medium.com/@JoseAlcerreca")

let manuel = PostAuthor(name: "Manuel Vivo", url: "https://medium.com/@manuelvicnt")

let paragraphsPost1 = [
    Paragraph(type: ParagraphType.text, text: "Working to make our Android application more modular, I ended up with a sample that included a set of on-demand features grouped inside a folder:"),
    Paragraph(type: ParagraphType.text, text: "Pretty standard setup, all the on-demand modules, inside a “features” folder; clean."),
    Paragraph(type: ParagraphType.text, text: "These modules are included in the settings.gradle file as:"),
    Paragraph(type: ParagraphType.codeBlock, text: "include ':app'\n" +
            "include ':features:module1'\n" +
            "include ':features:module2'\n" +
            "include ':features:module3'\n" +
            "include ':features:module4'"),
    Paragraph(type: ParagraphType.text, text: "These setup works nicely with a single “minor” issue: an empty module named features in the Android view in Android Studio:"),
    Paragraph(type: ParagraphType.text, text: "I can live with that, but I would much prefer to remove that empty module from my project!"),
    Paragraph(type: ParagraphType.header, text: "If you cannot remove it, just rename it!"),

    Paragraph(type: ParagraphType.text, text: "At I/O I was lucky enough to attend the “Android Studio: Tips and Tricks” talk where Ivan Gravilovic, from Google, shared some amazing tips. One of these was a possible solution for my problem: setting a custom path for my modules.", markups: [
            Markup(type: MarkupType.italic, start: 41, end: 72),
        ]),

    Paragraph(type: ParagraphType.text, text: "In this particular case our settings.gradle becomes:", markups: [Markup(type: MarkupType.code, start: 28, end: 43)]),
    Paragraph(type: ParagraphType.codeBlock, text: """
        include ':app'
        include ':module1'
        include ':module1'
        include ':module1'
        include ':module1'
        """),
    Paragraph(type: ParagraphType.codeBlock, text: """
        // Set a custom path for the four features modules.
        // This avoid to have an empty "features" module in  Android Studio.
        project(":module1").projectDir=new File(rootDir, "features/module1")
        project(":module2").projectDir=new File(rootDir, "features/module2")
        project(":module3").projectDir=new File(rootDir, "features/module3")
        project(":module4").projectDir=new File(rootDir, "features/module4")
        """),
    Paragraph(type: ParagraphType.text, text: "And the layout in Android Studio is now:"),
    Paragraph(type: ParagraphType.header, text: "Conclusion"),
    Paragraph(type: ParagraphType.text, text: "As the title says, this is really a small thing, but it helps keep my project in order and it shows how a small Gradle configuration can help keep your project tidy."),
    Paragraph(type: ParagraphType.quote, text: "You can find this update in the latest version of the on-demand modules codelab.", markups: [
            Markup(type: MarkupType.link, start: 54, end: 79, href: "https://codelabs.developers.google.com/codelabs/on-demand-dynamic-delivery/index.html"),
        ]),
    Paragraph(type: ParagraphType.header, text: "Resources"),
    Paragraph(type: ParagraphType.bullet, text: "Android Studio: Tips and Tricks (Google I/O’19)", markups: [
            Markup(type: MarkupType.link, start: 0, end: 47, href: "https://www.youtube.com/watch?v=ihF-PwDfRZ4&list=PLWz5rJ2EKKc9FfSQIRXEWyWpHD6TtwxMM&index=32&t=0s"),
        ]),

    Paragraph(type: ParagraphType.bullet, text: "On Demand module codelab", markups: [
            Markup(type: MarkupType.link, start: 0, end: 24, href: "https://codelabs.developers.google.com/codelabs/on-demand-dynamic-delivery/index.html"),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Patchwork Plaid — A modularization story", markups: [
            Markup(type: MarkupType.link, start: 0, end: 40, href: "https://medium.com/androiddevelopers/a-patchwork-plaid-monolith-to-modularized-app-60235d9f212e"),
        ]),
]

let paragraphsPost2 = [
    Paragraph(type: ParagraphType.text, text: "Dagger is a popular Dependency Injection framework commonly used in Android. It provides fully static and compile-time dependencies addressing many of the development and performance issues that have reflection-based solutions.", markups: [
            Markup(type: MarkupType.link, start: 0, end: 6, href: "https://dagger.dev/"),
        ]),
    Paragraph(type: ParagraphType.text, text: "This month, a new tutorial was released to help you better understand how it works. This article focuses on using Dagger with Kotlin, including best practices to optimize your build time and gotchas you might encounter.", markups: [
            Markup(type: MarkupType.link, start: 14, end: 26, href: "https://dagger.dev/tutorial/"),
            Markup(type: MarkupType.bold, start: 114, end: 132),
            Markup(type: MarkupType.bold, start: 144, end: 159),
            Markup(type: MarkupType.bold, start: 191, end: 198),
        ]),
    Paragraph(type: ParagraphType.text, text: "Dagger is implemented using Java’s annotations model and annotations in Kotlin are not always directly parallel with how equivalent Java code would be written. This post will highlight areas where they differ and how you can use Dagger with Kotlin without having a headache."),
    Paragraph(type: ParagraphType.text, text: "This post was inspired by some of the suggestions in this Dagger issue that goes through best practices and pain points of Dagger in Kotlin. Thanks to all of the contributors that commented there!", markups: [
            Markup(type: MarkupType.link, start: 58, end: 70, href: "https://github.com/google/dagger/issues/900"),
        ]),
    Paragraph(type: ParagraphType.header, text: "kapt build improvements"),
    Paragraph(type: ParagraphType.text, text: "To improve your build time, Dagger added support for gradle’s incremental annotation processing in v2.18! This is enabled by default in Dagger v2.24. In case you’re using a lower version, you need to add a few lines of code (as shown below) if you want to benefit from it.", markups: [
            Markup(type: MarkupType.link, start: 99, end: 104, href: "https://github.com/google/dagger/releases/tag/dagger-2.18"),
            Markup(type: MarkupType.link, start: 143, end: 148, href: "https://github.com/google/dagger/releases/tag/dagger-2.24"),
            Markup(type: MarkupType.bold, start: 53, end: 95),
        ]),
    Paragraph(type: ParagraphType.text, text: "Also, you can tell Dagger not to format the generated code. This option was added in Dagger v2.18 and it’s the default behavior (doesn’t generate formatted code) in v2.23. If you’re using a lower version, disable code formatting to improve your build time (see code below).", markups: [
            Markup(type: MarkupType.link, start: 92, end: 97, href: "https://github.com/google/dagger/releases/tag/dagger-2.18"),
            Markup(type: MarkupType.link, start: 165, end: 170, href: "https://github.com/google/dagger/releases/tag/dagger-2.23"),
        ]),
    Paragraph(type: ParagraphType.text, text: "Include these compiler arguments in your build.gradle file to make Dagger more performant at build time:", markups: [Markup(type: MarkupType.code, start: 41, end: 53)]),
    Paragraph(type: ParagraphType.text, text: "Alternatively, if you use Kotlin DSL script files, include them like this in the build.gradle.kts file of the modules that use Dagger:", markups: [Markup(type: MarkupType.code, start: 81, end: 97)]),
    Paragraph(type: ParagraphType.text, text: "Qualifiers for field attributes"),
    Paragraph(type: ParagraphType.text, text: "", markups: [Markup(type: MarkupType.link, start: 0, end: 0)]),
    Paragraph(type: ParagraphType.text, text: "When an annotation is placed on a property in Kotlin, it’s not clear whether Java will see that annotation on the field of the property or the method for that property. Setting the field: prefix on the annotation ensures that the qualifier ends up in the right place (See documentation for more details).", markups: [
            Markup(type: MarkupType.code, start: 181, end: 187),
            Markup(type: MarkupType.link, start: 268, end: 285, href: "http://frogermcs.github.io/dependency-injection-with-dagger-2-custom-scopes/"),
            Markup(type: MarkupType.italic, start: 114, end: 119),
            Markup(type: MarkupType.italic, start: 143, end: 149),
        ]),
    Paragraph(type: ParagraphType.text, text: "✅ The way to apply qualifiers on an injected field is:"),
    Paragraph(type: ParagraphType.codeBlock, text: "@Inject @field:MinimumBalance lateinit var minimumBalance: BigDecimal", markups: [Markup(type: MarkupType.bold, start: 8, end: 29)]),
    Paragraph(type: ParagraphType.text, text: "❌ As opposed to:"),
    Paragraph(type: ParagraphType.codeBlock, text: """
        @Inject @MinimumBalance lateinit var minimumBalance: BigDecimal 
        // @MinimumBalance is ignored!
        """, markups: [Markup(type: MarkupType.bold, start: 65, end: 95)]),
    Paragraph(type: ParagraphType.text, text: "Forgetting to add field: could lead to injecting the wrong object if there’s an unqualified instance of that type available in the Dagger graph.", markups: [Markup(type: MarkupType.code, start: 18, end: 24)]),
    Paragraph(type: ParagraphType.header, text: "Static @Provides functions optimization"),
    Paragraph(type: ParagraphType.text, text: "Dagger’s generated code will be more performant if @Provides methods are static. To achieve this in Kotlin, use a Kotlin object instead of a class and annotate your methods with @JvmStatic. This is a best practice that you should follow as much as possible.", markups: [
            Markup(type: MarkupType.code, start: 51, end: 60),
            Markup(type: MarkupType.code, start: 73, end: 79),
            Markup(type: MarkupType.code, start: 121, end: 127),
            Markup(type: MarkupType.code, start: 141, end: 146),
            Markup(type: MarkupType.code, start: 178, end: 188),
            Markup(type: MarkupType.bold, start: 200, end: 213),
            Markup(type: MarkupType.italic, start: 200, end: 213),
        ]),
    Paragraph(type: ParagraphType.text, text: "In case you need an abstract method, you’ll need to add the @JvmStatic method to a companion object and annotate it with @Module too.", markups: [
            Markup(type: MarkupType.code, start: 60, end: 70),
            Markup(type: MarkupType.code, start: 121, end: 128),
        ]),
    Paragraph(type: ParagraphType.text, text: "Alternatively, you can extract the object module out and include it in the abstract one:"),
    Paragraph(type: ParagraphType.header, text: "Injecting Generics"),
    Paragraph(type: ParagraphType.text, text: "Kotlin compiles generics with wildcards to make Kotlin APIs work with Java. These are generated when a type appears as a parameter (more info here) or as fields. For example, a Kotlin List<Foo> parameter shows up as List<? super Foo> in Java.", markups: [
            Markup(type: MarkupType.code, start: 184, end: 193),
            Markup(type: MarkupType.code, start: 216, end: 233),
            Markup(type: MarkupType.link, start: 132, end: 146, href: "https://kotlinlang.org/docs/reference/java-to-kotlin-interop.html#variant-generics"),
        ]),
    Paragraph(type: ParagraphType.text, text: "This causes problems with Dagger because it expects an exact (aka invariant) type match. Using @JvmSuppressWildcards will ensure that Dagger sees the type without wildcards.", markups: [
            Markup(type: MarkupType.code, start: 95, end: 116),
            Markup(type: MarkupType.link, start: 66, end: 75, href: "https://en.wikipedia.org/wiki/Class_invariant"),
            Markup(type: MarkupType.link, start: 96, end: 116, href: "https://kotlinlang.org/api/latest/jvm/stdlib/kotlin.jvm/-jvm-suppress-wildcards/index.html"),
        ]),
    Paragraph(type: ParagraphType.text, text: "This is a common issue when you inject collections using Dagger’s multibinding feature, for example:", markups: [
            Markup(type: MarkupType.link, start: 57, end: 86, href: "https://dagger.dev/multibindings.html"),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: """
        class MyVMFactory @Inject constructor(
          private val vmMap: Map<String, @JvmSuppressWildcards Provider<ViewModel>>
        ) { 
            ... 
        }
        """, markups: [Markup(type: MarkupType.bold, start: 72, end: 93)]),
    Paragraph(type: ParagraphType.header, text: "Inline method bodies"),
    Paragraph(type: ParagraphType.text, text: "Dagger determines the types that are configured by @Provides methods by inspecting the return type. Specifying the return type in Kotlin functions is optional and even the IDE sometimes encourages you to refactor your code to have inline method bodies that hide the return type declaration.", markups: [Markup(type: MarkupType.code, start: 51, end: 60)]),
    Paragraph(type: ParagraphType.text, text: "This can lead to bugs if the inferred type is different from the one you meant. Let’s see some examples:"),
    Paragraph(type: ParagraphType.text, text: "If you want to add a specific type to the graph, inlining works as expected. See the different ways to do the same in Kotlin:"),
    Paragraph(type: ParagraphType.text, text: "If you want to provide an implementation of an interface, then you must explicitly specify the return type. Not doing it can lead to problems and bugs:"),
    Paragraph(type: ParagraphType.text, text: "Dagger mostly works with Kotlin out of the box. However, you have to watch out for a few things just to make sure you’re doing what you really mean to do: @field: for qualifiers on field attributes, inline method bodies, and @JvmSuppressWildcards when injecting collections.", markups: [
            Markup(type: MarkupType.code, start: 155, end: 162),
            Markup(type: MarkupType.code, start: 225, end: 246),
        ]),
    Paragraph(type: ParagraphType.text, text: "Dagger optimizations come with no cost, add them and follow best practices to improve your build time: enabling incremental annotation processing, disabling formatting and using static @Provides methods in your Dagger modules.", markups: [
            Markup(type: MarkupType.code, start: 185, end: 194),
        ]),
]

let paragraphsPost3 = [
    Paragraph(type: ParagraphType.text, text: "Learn how to get started converting Java Programming Language code to Kotlin, making it more idiomatic and avoid common pitfalls, by following our new Refactoring to Kotlin codelab, available in English \u{1F1EC}\u{1F1E7}, Chinese \u{1F1E8}\u{1F1F3} and Brazilian Portuguese \u{1F1E7}\u{1F1F7}.", markups: [
            Markup(type: MarkupType.link, start: 151, end: 172, href: "https://codelabs.developers.google.com/codelabs/java-to-kotlin/#0"),
            Markup(type: MarkupType.link, start: 209, end: 216, href: "https://clmirror.storage.googleapis.com/codelabs/java-to-kotlin-zh/index.html#0"),
            Markup(type: MarkupType.link, start: 226, end: 246, href: "https://codelabs.developers.google.com/codelabs/java-to-kotlin-pt-br/#0"),
        ]),
    Paragraph(type: ParagraphType.text, text: "When you first get started writing Kotlin code, you tend to follow Java Programming Language idioms. The automatic converter, part of both Android Studio and Intellij IDEA, can do a pretty good job of automatically refactoring your code, but sometimes, it needs a little help. This is where our new Refactoring to Kotlin codelab comes in.", markups: [
            Markup(type: MarkupType.link, start: 105, end: 124, href: "https://www.jetbrains.com/help/idea/converting-a-java-file-to-kotlin-file.html"),
        ]),
    Paragraph(type: ParagraphType.text, text: "We’ll take two classes (a User and a Repository) in Java Programming Language and convert them to Kotlin, check out what the automatic converter did and why. Then we go to the next level — make it idiomatic, teaching best practices and useful tips along the way.", markups: [
            Markup(type: MarkupType.code, start: 26, end: 30),
            Markup(type: MarkupType.code, start: 37, end: 47),
        ]),
    Paragraph(type: ParagraphType.text, text: "The Refactoring to Kotlin codelab starts with basic topics — understand how nullability is declared in Kotlin, what types of equality are defined or how to best handle classes whose role is just to hold data. We then continue with how to handle static fields and functions in Kotlin and how to apply the Singleton pattern, with the help of one handy keyword: object. We’ll see how Kotlin helps us model our classes better, how it differentiates between a property of a class and an action the class can do. Finally, we’ll learn how to execute code only in the context of a specific object with the scope functions.", markups: [
            Markup(type: MarkupType.code, start: 245, end: 251),
            Markup(type: MarkupType.code, start: 359, end: 365),
            Markup(type: MarkupType.link, start: 4, end: 25, href: "https://codelabs.developers.google.com/codelabs/java-to-kotlin/#0"),
        ]),
    Paragraph(type: ParagraphType.text, text: "Thanks to Walmyr Carvalho and Nelson Glauber for translating the codelab in Brazilian Portuguese!", markups: [
            Markup(type: MarkupType.link, start: 21, end: 42, href: "https://codelabs.developers.google.com/codelabs/java-to-kotlin/#0"),
        ]),
    Paragraph(type: ParagraphType.text, text: "", markups: [
            Markup(type: MarkupType.link, start: 76, end: 96, href: "https://codelabs.developers.google.com/codelabs/java-to-kotlin-pt-br/#0"),
        ]),
]

let paragraphsPost4 = [
    Paragraph(type: ParagraphType.text, text: "TL;DR: Expose resource IDs from ViewModels to avoid showing obsolete data."),
    Paragraph(type: ParagraphType.text, text: "In a ViewModel, if you’re exposing data coming from resources (strings, drawables, colors…), you have to take into account that ViewModel objects ignore configuration changes such as locale changes. When the user changes their locale, activities are recreated but the ViewModel objects are not.", markups: [
            Markup(type: MarkupType.bold, start: 183, end: 197),
        ]),
    Paragraph(type: ParagraphType.text, text: "AndroidViewModel is a subclass of ViewModel that is aware of the Application context. However, having access to a context can be dangerous if you’re not observing or reacting to the lifecycle of that context. The recommended practice is to avoid dealing with objects that have a lifecycle in ViewModels.", markups: [
            Markup(type: MarkupType.code, start: 0, end: 16),
            Markup(type: MarkupType.code, start: 34, end: 43),
            Markup(type: MarkupType.bold, start: 209, end: 303),
        ]),
    Paragraph(type: ParagraphType.text, text: "Let’s look at an example based on this issue in the tracker: Updating ViewModel on system locale change.", markups: [
            Markup(type: MarkupType.link, start: 61, end: 103, href: "https://issuetracker.google.com/issues/111961971"),
            Markup(type: MarkupType.italic, start: 61, end: 104),
        ]),
    Paragraph(type: ParagraphType.text, text: "The problem is that the string is resolved in the constructor only once. If there’s a locale change, the ViewModel won’t be recreated. This will result in our app showing obsolete data and therefore being only partially localized.", markups: [Markup(type: MarkupType.bold, start: 73, end: 133)]),
    Paragraph(type: ParagraphType.text, text: "As Sergey points out in the comments to the issue, the recommended approach is to expose the ID of the resource you want to load and do so in the view. As the view (activity, fragment, etc.) is lifecycle-aware it will be recreated after a configuration change so the resource will be reloaded correctly.", markups: [
            Markup(type: MarkupType.link, start: 3, end: 9, href: "https://twitter.com/ZelenetS"),
            Markup(type: MarkupType.link, start: 28, end: 36, href: "https://issuetracker.google.com/issues/111961971#comment2"),
            Markup(type: MarkupType.bold, start: 82, end: 150),
        ]),
    Paragraph(type: ParagraphType.text, text: "Even if you don’t plan to localize your app, it makes testing much easier and cleans up your ViewModel objects so there’s no reason not to future-proof."),
    Paragraph(type: ParagraphType.text, text: "We fixed this issue in the android-architecture repository in the Java and Kotlin branches and we offloaded resource loading to the Data Binding layout.", markups: [
            Markup(type: MarkupType.link, start: 66, end: 70, href: "https://github.com/googlesamples/android-architecture/pull/631"),
            Markup(type: MarkupType.link, start: 75, end: 81, href: "https://github.com/googlesamples/android-architecture/pull/635"),
            Markup(type: MarkupType.link, start: 128, end: 151, href: "https://github.com/googlesamples/android-architecture/pull/635/files#diff-7eb5d85ec3ea4e05ecddb7dc8ae20aa1R62"),
        ]),
]

let paragraphsPost5 = [
    Paragraph(type: ParagraphType.text, text: "Working with collections is a common task and the Kotlin Standard Library offers many great utility functions. It also offers two ways of working with collections based on how they’re evaluated: eagerly — with Collections, and lazily — with Sequences. Continue reading to find out what’s the difference between the two, which one you should use and when, and what the performance implications of each are.", markups: [
            Markup(type: MarkupType.code, start: 210, end: 220),
            Markup(type: MarkupType.code, start: 241, end: 249),
            Markup(type: MarkupType.link, start: 210, end: 221, href: "https://kotlinlang.org/api/latest/jvm/stdlib/kotlin.collections/index.html"),
            Markup(type: MarkupType.link, start: 241, end: 250, href: "https://kotlinlang.org/api/latest/jvm/stdlib/kotlin.sequences/index.html"),
            Markup(type: MarkupType.bold, start: 130, end: 134),
            Markup(type: MarkupType.bold, start: 195, end: 202),
            Markup(type: MarkupType.bold, start: 227, end: 233),
            Markup(type: MarkupType.italic, start: 130, end: 134),
        ]),
    Paragraph(type: ParagraphType.header, text: "Collections vs sequences"),
    Paragraph(type: ParagraphType.text, text: "The difference between eager and lazy evaluation lies in when each transformation on the collection is performed.", markups: [
            Markup(type: MarkupType.italic, start: 57, end: 61),
        ]),
    Paragraph(type: ParagraphType.text, text: "Collections are eagerly evaluated — each operation is performed when it’s called and the result of the operation is stored in a new collection. The transformations on collections are inline functions. For example, looking at how map is implemented, we can see that it’s an inline function, that creates a new ArrayList:", markups: [
            Markup(type: MarkupType.code, start: 229, end: 232),
            Markup(type: MarkupType.code, start: 273, end: 279),
            Markup(type: MarkupType.code, start: 309, end: 318),
            Markup(type: MarkupType.link, start: 183, end: 199, href: "https://kotlinlang.org/docs/reference/inline-functions.html"),
            Markup(type: MarkupType.link, start: 229, end: 232, href: "https://github.com/JetBrains/kotlin/blob/master/libraries/stdlib/common/src/generated/_Collections.kt#L1312"),
            Markup(type: MarkupType.bold, start: 0, end: 12),
            Markup(type: MarkupType.italic, start: 16, end: 23),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: "public inline fun <T, R> Iterable<T>.map(transform: (T) -> R): List<R> {\n" +
            "  return mapTo(ArrayList<R>(collectionSizeOrDefault(10)), transform)\n" +
            "}", markups: [
            Markup(type: MarkupType.bold, start: 7, end: 13),
            Markup(type: MarkupType.bold, start: 88, end: 97),
        ]),
    Paragraph(type: ParagraphType.text, text: "Sequences are lazily evaluated. They have two types of operations: intermediate and terminal. Intermediate operations are not performed on the spot; they’re just stored. Only when a terminal operation is called, the intermediate operations are triggered on each element in a row and finally, the terminal operation is applied. Intermediate operations (like map, distinct, groupBy etc) return another sequence whereas terminal operations (like first, toList, count etc) don’t.", markups: [
            Markup(type: MarkupType.code, start: 357, end: 360),
            Markup(type: MarkupType.code, start: 362, end: 370),
            Markup(type: MarkupType.code, start: 372, end: 379),
            Markup(type: MarkupType.code, start: 443, end: 448),
            Markup(type: MarkupType.code, start: 450, end: 456),
            Markup(type: MarkupType.code, start: 458, end: 463),
            Markup(type: MarkupType.bold, start: 0, end: 9),
            Markup(type: MarkupType.bold, start: 67, end: 79),
            Markup(type: MarkupType.bold, start: 84, end: 92),
            Markup(type: MarkupType.bold, start: 254, end: 269),
            Markup(type: MarkupType.italic, start: 14, end: 20),
        ]),
    Paragraph(type: ParagraphType.text, text: "Sequences don’t hold a reference to the items of the collection. They’re created based on the iterator of the original collection and keep a reference to all the intermediate operations that need to be performed."),
    Paragraph(type: ParagraphType.text, text: "Unlike transformations on collections, intermediate transformations on sequences are not inline functions — inline functions cannot be stored and sequences need to store them. Looking at how an intermediate operation like map is implemented, we can see that the transform function is kept in a new instance of a Sequence:", markups: [
            Markup(type: MarkupType.code, start: 222, end: 225),
            Markup(type: MarkupType.code, start: 312, end: 320),
            Markup(type: MarkupType.link, start: 222, end: 225, href: "https://github.com/JetBrains/kotlin/blob/master/libraries/stdlib/common/src/generated/_Sequences.kt#L860"),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: "public fun <T, R> Sequence<T>.map(transform: (T) -> R): Sequence<R>{      \n" +
            "   return TransformingSequence(this, transform)\n" +
            "}", markups: [Markup(type: MarkupType.bold, start: 85, end: 105)]),
    Paragraph(type: ParagraphType.text, text: "A terminal operation, like first, iterates through the elements of the sequence until the predicate condition is matched.", markups: [
            Markup(type: MarkupType.code, start: 27, end: 32),
            Markup(type: MarkupType.link, start: 27, end: 32, href: "https://github.com/JetBrains/kotlin/blob/master/libraries/stdlib/common/src/generated/_Sequences.kt#L117"),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: "public inline fun <T> Sequence<T>.first(predicate: (T) -> Boolean): T {\n" +
            "   for (element in this) if (predicate(element)) return element\n" +
            "   throw NoSuchElementException(“Sequence contains no element matching the predicate.”)\n" +
            "}"),
    Paragraph(type: ParagraphType.text, text: "If we look at how a sequence like TransformingSequence (used in the map above) is implemented, we’ll see that when next is called on the sequence iterator, the transformation stored is also applied.", markups: [
            Markup(type: MarkupType.code, start: 34, end: 54),
            Markup(type: MarkupType.code, start: 68, end: 71),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: "internal class TransformingIndexedSequence<T, R> \n" +
            "constructor(private val sequence: Sequence<T>, private val transformer: (Int, T) -> R) : Sequence<R> {", markups: [
            Markup(type: MarkupType.bold, start: 109, end: 120),
        ]),
    Paragraph(type: ParagraphType.codeBlock, text: "override fun iterator(): Iterator<R> = object : Iterator<R> {\n" +
            "   …\n" +
            "   override fun next(): R {\n" +
            "     return transformer(checkIndexOverflow(index += 1), iterator.next())\n" +
            "   }\n" +
            "   …\n" +
            "}", markups: [
            Markup(type: MarkupType.bold, start: 83, end: 89),
            Markup(type: MarkupType.bold, start: 107, end: 118),
        ]),
    Paragraph(type: ParagraphType.text, text: "Independent on whether you’re using collections or sequences, the Kotlin Standard Library offers quite a wide range of operations for both, like find, filter, groupBy and others. Make sure you check them out, before implementing your own version of these.", markups: [
            Markup(type: MarkupType.code, start: 145, end: 149),
            Markup(type: MarkupType.code, start: 151, end: 157),
            Markup(type: MarkupType.code, start: 159, end: 166),
            Markup(type: MarkupType.link, start: 193, end: 207, href: "https://kotlinlang.org/api/latest/jvm/stdlib/kotlin.collections/#functions"),
        ]),
    Paragraph(type: ParagraphType.header, text: "Collections and sequences"),
    Paragraph(type: ParagraphType.text, text: "Let’s say that we have a list of objects of different shapes. We want to make the shapes yellow and then take the first square shape."),
    Paragraph(type: ParagraphType.text, text: "Let’s see how and when each operation is applied for collections and when for sequences"),
    Paragraph(type: ParagraphType.subhead, text: "Collections"),
    Paragraph(type: ParagraphType.text, text: "map is called — a new ArrayList is created. We iterate through all items of the initial collection, transform it by copying the original object and changing the color, then add it to the new list.", markups: [Markup(type: MarkupType.code, start: 0, end: 3)]),
    Paragraph(type: ParagraphType.text, text: "first is called — we iterate through each item until the first square is found", markups: [Markup(type: MarkupType.code, start: 0, end: 5)]),
    Paragraph(type: ParagraphType.subhead, text: "Sequences"),
    Paragraph(type: ParagraphType.bullet, text: "asSequence — a sequence is created based on the Iterator of the original collection", markups: [Markup(type: MarkupType.code, start: 0, end: 10)]),
    Paragraph(type: ParagraphType.bullet, text: "map is called — the transformation is added to the list of operations needed to be performed by the sequence but the operation is NOT performed", markups: [
            Markup(type: MarkupType.code, start: 0, end: 3),
            Markup(type: MarkupType.bold, start: 130, end: 133),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "first is called — this is a terminal operation, so, all the intermediate operations are triggered, on each element of the collection. We iterate through the initial collection applying map and then first on each of them. Since the condition from first is satisfied by the 2nd element, then we no longer apply the map on the rest of the collection.", markups: [Markup(type: MarkupType.code, start: 0, end: 5)]),

    Paragraph(type: ParagraphType.text, text: "When working with sequences no intermediate collection is created and since items are evaluated one by one, map is only performed on some of the inputs."),
    Paragraph(type: ParagraphType.header, text: "Performance"),
    Paragraph(type: ParagraphType.subhead, text: "Order of transformations"),
    Paragraph(type: ParagraphType.text, text: "Independent of whether you’re using collections or sequences, the order of transformations matters. In the example above, first doesn’t need to happen after map since it’s not a consequence of the map transformation. If we reverse the order of our business logic and call first on the collection and then transform the result, then we only create one new object — the yellow square. When using sequences — we avoid creating 2 new objects, when using collections, we avoid creating an entire new list.", markups: [
            Markup(type: MarkupType.code, start: 122, end: 127),
            Markup(type: MarkupType.code, start: 157, end: 160),
            Markup(type: MarkupType.code, start: 197, end: 200),
        ]),
    Paragraph(type: ParagraphType.text, text: "Because terminal operations can finish processing early, and intermediate operations are evaluated lazily, sequences can, in some cases, help you avoid doing unnecessary work compared to collections. Make sure you always check the order of the transformations and the dependencies between them!"),
    Paragraph(type: ParagraphType.subhead, text: "Inlining and large data sets consequences"),
    Paragraph(type: ParagraphType.text, text: "Collection operations use inline functions, so the bytecode of the operation, together with the bytecode of the lambda passed to it will be inlined. Sequences don’t use inline functions, therefore, new Function objects are created for each operation.", markups: [
            Markup(type: MarkupType.code, start: 202, end: 210),
        ]),
    Paragraph(type: ParagraphType.text, text: "On the other hand, collections create a new list for every transformation while sequences just keep a reference to the transformation function."),
    Paragraph(type: ParagraphType.text, text: "When working with small collections, with 1–2 operators, these differences don’t have big implications so working with collections should be ok. But, when working with large lists the intermediate collection creation can become expensive; in such cases, use sequences.", markups: [
            Markup(type: MarkupType.bold, start: 18, end: 35),
            Markup(type: MarkupType.bold, start: 119, end: 130),
            Markup(type: MarkupType.bold, start: 168, end: 179),
            Markup(type: MarkupType.bold, start: 258, end: 267),
        ]),
    Paragraph(type: ParagraphType.text, text: "Unfortunately, I’m not aware of any benchmarking study done that would help us get a better understanding on how the performance of collections vs sequences is affected with different sizes of collections or operation chains."),
    Paragraph(type: ParagraphType.text, text: "Collections eagerly evaluate your data while sequences do so lazily. Depending on the size of your data, pick the one that fits best: collections — for small lists or sequences — for larger ones, and pay attention to the order of the transformations."),
]

let paragraphsPost6 = [
    Paragraph(type: ParagraphType.text, text: "The Android Studio logo redesign caught the attention of the developer community since its sneak peek at the Android Developer Summit. We are thrilled to release the new Android Studio logo with the stable release of Flamingo. Now that the new logo is available to most Android Studio users, we can examine the design changes in greater detail and decode their meaning."),
    Paragraph(type: ParagraphType.text, text: "This case study offers a comprehensive overview of the design journey, from identifying the initial problem to the final outcome. It explores the critical brand elements that the team needed to consider and the tools used throughout the redesign process. This case study also delves into the various stages of design exploration, highlighting the efforts to create a modern logo while honoring the Android Studio brand's legacy."),
    Paragraph(type: ParagraphType.header, text: "Identifying the problem"),
    Paragraph(type: ParagraphType.text, text: "You told us the Android Studio logo looked a little weird and complicated. It doesn't shrink down well and it's way too similar to the emulator. We heard you!"),
    Paragraph(type: ParagraphType.text, text: "The Android Studio logo used between 2020 and 2022 was well-suited for print, but it posed challenges when used as an application icon. Its readability suffered when reduced to smaller sizes, and its similarity to the emulator caused confusion."),
    Paragraph(type: ParagraphType.text, text: "Additionally, the use of color alone to differentiate between Canary and Stable versions made it difficult for users with color vision deficiencies."),
    Paragraph(type: ParagraphType.text, text: "The redesign aimed to resolve these concerns by creating a logo that was easy to read, visually distinctive, and followed the OS guidelines when necessary, ensuring accessibility. The new design also maintained a connection with the Android logo family while honoring its legacy."),
    Paragraph(type: ParagraphType.text, text: "In this case study, we will delve into the version history and evolution of the Android Studio logo and how it has changed over the years."),
    Paragraph(type: ParagraphType.header, text: "A brief history of the Android Studio logo"),
    Paragraph(type: ParagraphType.bullet, text: "2013: The original Android Studio logo was a 3D robot that highlighted the gears and interworking of the bugdroid. At this time, the Android Emulator was the bugdroid.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 5),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "2014: The Android Emulator merged to a flat mark but remained otherwise unchanged.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 5),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "2014-2019: An updated Android Studio logo was introduced featuring an \"A\" compass in front of a green circle.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 10),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "2019: In Canary 3.6, the color palette was updated to match Android 10.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 5),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "2020-2022: With the release of Android Studio 4.1 Canary, the \"A\" compass was reduced to an abstract form placed in front of a blueprint. The Android head was also added, peeking over the top.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 10),
        ]),
    Paragraph(type: ParagraphType.header, text: "Understanding the Android brand elements"),
    Paragraph(type: ParagraphType.text, text: "When redesigning a logo, it's important to consider brand elements that unify products within an ecosystem. For the Android Developer ecosystem, the \"robot head\" is a key brand element, alongside the primaryAndroid green color. The secondary colors blue and navy, and tertiary colors like orange, can also be utilized for support."),
    Paragraph(type: ParagraphType.header, text: "Key objectives"),
    Paragraph(type: ParagraphType.bullet, text: "Iconography: use recognizable and appropriate symbols, such as compass \"A\" for Android Studio or a device for Android Emulator, to convey the purpose and functionality clearly and quickly.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 12),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Enhance recognition and scalability: the Android Studio and Android Emulator should prioritize legibility and scalability, ensuring that they can be easily recognized and understood even at smaller sizes.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 36),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Establish distinction: the Android Studio and Android Emulator need to be easily distinguishable, to avoid confusion.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 22),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Maintain brand consistency: the Android Studio and Android Emulator designs should be consistent with the overall branding and visual identity of the Android family, while still being distinctive.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 27),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Ensure accessibility: the logo should be accessible to all users, including those with visual impairments. This means using clear shapes, colors, and contrast.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 21),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Follow OS guidelines: the updated application icon must align with the Android visual language and conform to the guidelines of macOS, Windows, and Linux operating systems, ensuring consistency and coherence across all platforms.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 21),
        ]),
    Paragraph(type: ParagraphType.bullet, text: "Ensure versatility: the Android Studio logo should be versatile enough to work in a variety of sizes and contexts, such as on different devices and platforms.", markups: [
            Markup(type: MarkupType.bold, start: 0, end: 20),
        ]),
    Paragraph(type: ParagraphType.text, text: "Read More", markups: [
            Markup(type: MarkupType.link, start: 0, end: 9, href: "https://android-developers.googleblog.com/2023/05/redesigning-android-studio-logo.html"),
        ]),
]

let pietro = PostAuthor(name: "Pietro Maggi", url: "https://medium.com/@pmaggi")


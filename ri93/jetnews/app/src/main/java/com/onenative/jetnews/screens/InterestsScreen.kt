package com.onenative.jetnews.screens

enum class Sections {
    Topics,
    People,
    Publications;

    val titleResId: String
        get() {
            return when (this) {
                Sections.Topics -> "interests_section_topics"
                Sections.People -> "interests_section_people"
                Sections.Publications -> "interests_section_publications"
            }
        }
}


import Foundation

import SwiftUI

struct ProfileHeader: View {
    var data: ProfileScreenState

    var body: some View {
        if let it = data.photo {
            Image(it)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                // declined (no iOS form): `BlurRadiusSpec`
                // .blur(radius: { blurRadiusSpec = BlurRadiusSpec.verticalGradient(
                // [
                // BlurStop(0.5, 0),
                // BlurStop(1.0, 32),
                // ],
                // )
                // edgeTreatment = BlurredEdgeTreatment.Unbounded
                // })
        }
    }
}

import SwiftUI

struct UserInfoFields: View {
    var userData: ProfileScreenState

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer()
                .frame(height: 40)
            NameAndPosition(userData: userData)
            ProfileProperty(label: OneNativeStrings.string("display_name"), value: userData.displayName)
            ProfileProperty(label: OneNativeStrings.string("status"), value: userData.status)
            ProfileProperty(label: OneNativeStrings.string("twitter"), value: userData.twitter, isLink: true)
            if let it = userData.timeZone {
                ProfileProperty(label: OneNativeStrings.string("timezone"), value: it)
            }
        }
    }
}

import SwiftUI

struct NameAndPosition: View {
    var userData: ProfileScreenState

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Name(userData: userData)
                // declined (no iOS form): `.baselineHeight(`
                // .baselineHeight(32)
            Position(userData: userData)
                .padding(.bottom, 20)
                // declined (no iOS form): `.baselineHeight(`
                // .baselineHeight(24)
        }
            .padding(.horizontal, 16)
    }
}

import SwiftUI

struct ProfileError: View {
    var body: some View {
        Text(OneNativeStrings.string("profile_error"))
    }
}

import SwiftUI

struct ProfileProperty: View {
    var label: String
    var value: String
    var isLink: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Divider()
            Text(label)
                // declined (no iOS form): `.baselineHeight(`
                // .baselineHeight(24)
                // .font(.footnote)
                // .foregroundColor(Color.secondary)
            Text(value)
                // declined (no iOS form): `.baselineHeight(`
                // .baselineHeight(24)
                // .font(style)
        }
            .padding(.leading, 16)
            .padding(.trailing, 16)
            .padding(.bottom, 16)
    }
}

import SwiftUI

struct Name: View {
    var userData: ProfileScreenState

    var body: some View {
        Text(userData.name)
            .font(.largeTitle)
            .foregroundColor(Color.primary)
    }
}

import SwiftUI

struct Position: View {
    var userData: ProfileScreenState

    var body: some View {
        Text(userData.position)
            .font(.body)
            .foregroundColor(Color.secondary)
    }
}


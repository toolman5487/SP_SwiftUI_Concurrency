//
//  UserCardView.swift
//  SP_SwiftUI_Concurrency
//
//  Created by Willy Hsu on 2025/12/4.
//

import SwiftUI
import SDWebImageSwiftUI

struct UserCardView: View {
    let user: RUUser
    
    private enum Layout {
        static let cornerRadius: CGFloat = 20
        static let gradientHeight: CGFloat = 200
        static let contentSpacing: CGFloat = 8
        static let iconSpacing: CGFloat = 4
        static let contentPadding: CGFloat = 24
        static let placeholderOpacity: Double = 0.3
        static let gradientOpacity: Double = 0.8
        static let textOpacity: Double = 0.9
    }
    
    private enum Typography {
        static let nameFontSize: CGFloat = 32
        static let locationIconSize: CGFloat = 14
        static let locationFontSize: CGFloat = 18
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottomLeading) {
                userImage
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
                    .cornerRadius(Layout.cornerRadius)
                
                gradientOverlay
                    .frame(height: Layout.gradientHeight)
                    .cornerRadius(Layout.cornerRadius)
                
                userInfo
                    .padding(Layout.contentPadding)
            }
        }
    }
    
    private var userImage: some View {
        WebImage(url: URL(string: user.picture.large)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(Color(uiColor: .placeholderText))
        }
    }
    
    private var gradientOverlay: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color.clear,
                Color.black.opacity(Layout.gradientOpacity)
            ]),
            startPoint: .center,
            endPoint: .bottom
        )
    }
    
    private var userInfo: some View {
        VStack(alignment: .leading, spacing: Layout.contentSpacing) {
            Text("\(user.name.first) \(user.name.last), \(user.dob.age)")
                .font(.system(size: Typography.nameFontSize, weight: .bold))
                .foregroundStyle(.primary)
            
            HStack(spacing: Layout.iconSpacing) {
                Image(systemName: "location.fill")
                    .font(.system(size: Typography.locationIconSize))
                Text("\(user.location.city), \(user.location.country)")
                    .font(.system(size: Typography.locationFontSize))
            }
            .foregroundStyle(.secondary)
        }
    }
}


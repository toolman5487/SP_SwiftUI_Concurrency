//
//  ContentView.swift
//  SP_SwiftUI_Concurrency
//
//  Created by Willy Hsu on 2025/12/3.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = RUViewModel()
    
    private enum Layout {
        static let horizontalPadding: CGFloat = 20
        static let verticalPadding: CGFloat = 40
        static let buttonSpacing: CGFloat = 40
        static let buttonSize: CGFloat = 60
        static let errorSpacing: CGFloat = 16
    }
    
    var body: some View {
        VStack(spacing: 0) {
            contentView
            Spacer()
            actionButtons
        }
        .onAppear {
            viewModel.loadUser()
        }
    }
    
    @ViewBuilder
    private var contentView: some View {
        switch viewModel.viewState {
        case .loading:
            ProgressView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .loaded(let user):
            UserCardView(user: user)
                .padding(.horizontal, Layout.horizontalPadding)
                .padding(.vertical, Layout.verticalPadding)
        case .error(let error):
            errorView(error: error)
        case .empty:
            Text("No Data")
                .foregroundStyle(.secondary)
        }
    }
    
    private func errorView(error: String) -> some View {
        VStack(spacing: Layout.errorSpacing) {
            Text("Failed to Load")
                .font(.title2)
                .foregroundStyle(.primary)
            
            Text(error)
                .font(.body)
                .foregroundStyle(.secondary)
            
            Button("Retry") {
                viewModel.loadUser()
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    private var actionButtons: some View {
        HStack(spacing: Layout.buttonSpacing) {
            Button(action: {
                viewModel.nextUser()
            }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: Layout.buttonSize))
                    .foregroundStyle(.red)
                    .symbolEffect(.bounce)
            }
            
            Button(action: {
                viewModel.nextUser()
            }) {
                Image(systemName: "heart.circle.fill")
                    .font(.system(size: Layout.buttonSize))
                    .foregroundStyle(.green)
                    .symbolEffect(.bounce)
            }
        }
        .padding(.bottom, Layout.verticalPadding)
    }
}



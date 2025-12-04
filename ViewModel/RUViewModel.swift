//
//  RUViewModel.swift
//  SP_SwiftUI_Concurrency
//
//  Created by Willy Hsu on 2025/12/3.
//

import Foundation
import Combine

@MainActor
final class RUViewModel: ObservableObject {
    enum ViewState {
        case loading
        case loaded(RUUser)
        case error(String)
        case empty
    }
    
    @Published private(set) var viewState: ViewState = .empty
    
    private let service: RandomUserService
    private var cancellables = Set<AnyCancellable>()
    private var loadTask: Task<Void, Never>?
    
    init(service: RandomUserService = RUService()) {
        self.service = service
    }
    
    func loadUser() {
        loadTask?.cancel()
        viewState = .loading
        
        loadTask = Task {
            do {
                let response = try await service.fetchRandomUser()
                guard !Task.isCancelled else { return }
                if let user = response.results.first {
                    viewState = .loaded(user)
                } else {
                    viewState = .empty
                }
            } catch {
                guard !Task.isCancelled else { return }
                viewState = .error(error.localizedDescription)
            }
        }
    }
    
    func nextUser() {
        loadUser()
    }
}

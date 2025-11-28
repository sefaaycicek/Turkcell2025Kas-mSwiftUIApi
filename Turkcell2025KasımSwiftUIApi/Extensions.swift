//
//  Extensions.swift
//  Turkcell2025KasımSwiftUIApi
//
//  Created by Sefa Aycicek on 28.11.2025.
//

import Foundation
import Combine

extension Publisher {
    func async() async throws -> Output {
        try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = self.sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    continuation.resume(throwing: error)
                }
                cancellable?.cancel()
            }, receiveValue: { value in
                continuation.resume(returning: value)
                cancellable?.cancel()
            })
        }
    }
}

//
//  BaseViewModel.swift
//  Turkcell2025KasımSwiftUIApi
//
//  Created by Sefa Aycicek on 28.11.2025.
//

import Foundation
import Combine

class BaseViewModel : ObservableObject {
    @Published var isLoading: Bool = false // RxSwift BehaviourRelay
    var cancellable = Set<AnyCancellable>()
}

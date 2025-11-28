//
//  ApiService.swift
//  ATurkcellApi2
//
//  Created by Sefa Aycicek on 3.10.2024.
//

import UIKit
import Alamofire
import Combine

protocol ApiServiceProtocol {
    func searchMovies(searchTerm: String) -> AnyPublisher<MovieResponse?, Error>
}

// 1. Single'dan Anypublisher'a geçiş
// Callback  → Future → Publisher

class ApiService : ApiServiceProtocol {
    private let manager = HTTPManager.shared
    private let encoding = JSONEncoding.default
    
    func searchMovies(searchTerm: String) -> AnyPublisher<MovieResponse?, Error> {
        let url = Endpoints.searchMovies.with(query: searchTerm)
        return self.request(methodType: .get, url: url)
    }
    
    private func request<T : Codable>(methodType : HTTPMethod, url : URL, parameters : [String : AnyObject]? = nil) -> AnyPublisher<T?, Error> {
        var httpHeader = HTTPHeaders()
        httpHeader.add(name: "Content-Type", value: "application/json")
        httpHeader.add(name: "authorization", value: Constants.token)
        
        let validationRange = Array(200..<400) + Array(402..<501)
        
        return Future<T?, Error> { [manager, encoding] promise in
            manager.request(url,
                            method : methodType,
                            parameters: parameters,
                            encoding: encoding,
                            headers: httpHeader)
            .validate(statusCode: validationRange)
            .responseData { response in
                switch response.result {
                case .success(let data):
                    do {
                        let decoded = try JSONDecoder().decode(T.self, from: data)
                        promise(.success(decoded))//Single.just
                    } catch {
                        promise(.failure(error))
                    }
                    
                case .failure(let error):
                    if let code = error.asAFError?.responseCode, code == 401 {
                        let err = NSError(domain: "Oturumunuz sonlandı", code: code)
                        promise(.failure(err))
                    } else {
                        let code = error.asAFError?.responseCode ?? 0
                        let err = NSError(domain: "Genel bir hata oluştu", code: code)
                        promise(.failure(err))
                    }
                }
            }
        }.eraseToAnyPublisher()
    }
}

final class HTTPManager {
    static let shared: Session = {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 30
        
        return Session(configuration: configuration, interceptor: OauthHandler())
    }()
}

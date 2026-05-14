//
//  NetworkAdapter.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation
import Moya
import Reachability

class NetworkAdapter{
    
    typealias successCallback<T:Codable> = (T) -> ()
    typealias failureCallback = (String?) -> ()
    
    static let provider = MoyaProvider<APIServices>(plugins: [NetworkLoggerPlugin(verbose:true)])
    
    static func request<T:Codable>(controller: UIViewController, target: APIServices, success successCallback: @escaping successCallback<T>, failure failureCallback: @escaping failureCallback ){
        
        provider.request(target) { results in
            switch results {
            case let .success (res):
                print(res)
                do {
                    let result = try JSONDecoder().decode(T.self, from: res.data)
                    successCallback(result)
                }catch{
                    print("Error")
                    failureCallback("Error")
                }
            case let .failure(error):
                print(error)
                failureCallback("Error")
            }
        }
    }
}

//
//  APIServices.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation
import Moya
import Alamofire

enum APIServices{
    case deliveryList (offset: Int, limit: Int)
}

extension APIServices : TargetType {
    var baseURL: URL {
        guard let url = URL(string: "https://mock-api-mobile.dev.lalamove.com/") else {
            fatalError("Base Url could not be configured")
        }
        
        return url
    }
    
    var path: String {
        switch self {
        case .deliveryList(_,_):
            return("deliveries")
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .deliveryList(_,_):
            return .get
        }
    }
    
    var sampleData: Data {
        return Data()
    }
    
    var parameters: Parameters {
        switch self {
        case .deliveryList(let offset, let limit):
            return ["offset" : offset, "limit" : limit]
        }
    }
    
    
    var task: Task {
        return .requestParameters(parameters: parameters, encoding: parameterEncoding)
    }
    
    var headers: [String : String]? {
        switch self {
        case .deliveryList(_,_):
            return["ContentType" : "application/json"]
        }
        
    }
    
    var parameterEncoding : ParameterEncoding {
        switch self {
        case .deliveryList(_, _):
            return URLEncoding.queryString
        }
    }
    
}

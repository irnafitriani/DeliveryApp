//
//  DeliveryDetail.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation

struct DeliveryDetail: Codable {
    var id: Int?
    var deliveryDesc: String?
    var imageURL: String?
    var location: Location?
    
    enum CodingKeys: String, CodingKey{
        case deliveryDesc = "description"
        case imageURL = "imageUrl"
        case id
        case location
    }
}

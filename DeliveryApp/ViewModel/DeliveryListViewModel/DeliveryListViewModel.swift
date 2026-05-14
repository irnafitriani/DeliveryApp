//
//  DeliveryListViewModel.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation


protocol DeliveryListViewModel {
    var isOffline: Dynamic<Bool> { get }
    var noOffDeliveries: Dynamic<Int> { get }
    var isDeliveryDataLoading: Dynamic<Bool> { get }
    var error : Dynamic<String> { get }
    
    
    func getCellDeliveryDetail(atIndex indexPath: IndexPath) -> DeliveryDetailCellSource
    func getSelectedDeliverDetail(atIndex indexpath:IndexPath) -> DeliveryDetail
    func fetchDeliveryList()
    func fetchMoreDeliveries()
    func refreshDeliveryList()
}

struct DeliveryDetailCellSource {
    var imageUrl:String
    var description:String
}
